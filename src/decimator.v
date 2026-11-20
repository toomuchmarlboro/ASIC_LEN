// 96 kHz -> 24 kHz decimation, 8 channels: two cascaded halfband FIR stages.
//
// Hand-maintained (second filing). Same function, ports and cycle timing as
// the GHDL conversion of legacy/rtl/decimator.vhd with CH = 8 and
// SH = C_COEF_BITS (synth/make_decimator.sh 8, notes/decim24.md): every
// data_out word, valid_out and saturated is identical, cycle for cycle
// (tb/run_decim_poly.sh). Only the sample storage is different.
//
// Why. The conversion keeps each delay line as a register array read at any
// address: ram1_a and ram1_b (two identical copies, 8 x 32 words each) and
// ram2 (8 x 171 words), 45 kbit per instance, each read through a 24-bit
// 256:1 or 1368:1 multiplexer. Those multiplexers made the macro need 30 %
// utilisation (2760 x 4150 um) to route, and the chip 9464 x 5254 um.
//
// How. A halfband filter decimating by 2 reads, for each output, the samples
// of one parity at the even taps and a single sample of the other parity at
// the centre tap. So each channel keeps two lines:
//
//   E  the samples of the output's parity, x[n], x[n-2], ... (stage 1: 14,
//      stage 2: 86), as two halves h1 (newest) and h2 (oldest);
//   O  the other parity, x[n-1], x[n-3], ... (stage 1: 7, stage 2: 43),
//      read only at its far end, which is the centre-tap sample.
//
// The folded tap j needs x[n-2j] and x[n-(N-1)+2j], that is E element j and
// E element (N-1)/2 - j. During a channel's burst, h1 rotates toward its read
// end and h2 the other way, one step per tap: tap j finds both of its samples
// at the two fixed read points, and after the last pair both halves are back
// where they started. Nothing is ever read at a variable address except the
// 8:1 channel select. Storage: 8 x (14 + 7 + 86 + 43) x 24 = 28.8 kbit.
//
// Every line is cleared by rst, as the FPGA's block RAM starts at zero; the
// conversion's arrays had no reset and powered up unknown.
//
// Coefficients: legacy/rtl/decim_coef_pkg.vhd (python/design_decimator.py),
// the first half of each symmetric response, centre tap last.
`timescale 1ns/1ps
module decimator
  (input  clk,
   input  rst,
   input  [191:0] data_in,   // ch 1 in [191:168] ... ch 8 in [23:0], 96 kHz
   input  valid_in,          // 1 clk pulse per frame
   output [191:0] data_out,  // same layout, 24 kHz
   output valid_out,         // 1 clk pulse per output frame
   output saturated);        // sticky

    localparam CH = 8;
    localparam F1 = 8;       // folded taps, stage 1: 7 pairs + centre
    localparam F2 = 44;      // folded taps, stage 2: 43 pairs + centre
    localparam H1 = 7;       // stage 1 half line (E = 2 x 7, O = 7)
    localparam H2 = 43;      // stage 2 half line (E = 2 x 43, O = 43)

    localparam [1:0] S_IDLE = 2'd0, S_RUN = 2'd1, S_DONE = 2'd2;

    function signed [19:0] coef1(input [3:0] t);
        case (t)
            0: coef1 = 20'sd4;
            1: coef1 = -20'sd247;
            2: coef1 = 20'sd2052;
            3: coef1 = -20'sd9223;
            4: coef1 = 20'sd29843;
            5: coef1 = -20'sd83845;
            6: coef1 = 20'sd323560;
            7: coef1 = 20'sd524287;
            default: coef1 = 20'sd0;
        endcase
    endfunction

    function signed [19:0] coef2(input [5:0] t);
        case (t)
            0: coef2 = 20'sd1;
            1: coef2 = -20'sd2;
            2: coef2 = 20'sd4;
            3: coef2 = -20'sd7;
            4: coef2 = 20'sd12;
            5: coef2 = -20'sd19;
            6: coef2 = 20'sd30;
            7: coef2 = -20'sd45;
            8: coef2 = 20'sd66;
            9: coef2 = -20'sd93;
            10: coef2 = 20'sd129;
            11: coef2 = -20'sd175;
            12: coef2 = 20'sd234;
            13: coef2 = -20'sd308;
            14: coef2 = 20'sd399;
            15: coef2 = -20'sd511;
            16: coef2 = 20'sd648;
            17: coef2 = -20'sd813;
            18: coef2 = 20'sd1011;
            19: coef2 = -20'sd1245;
            20: coef2 = 20'sd1522;
            21: coef2 = -20'sd1847;
            22: coef2 = 20'sd2227;
            23: coef2 = -20'sd2668;
            24: coef2 = 20'sd3179;
            25: coef2 = -20'sd3770;
            26: coef2 = 20'sd4451;
            27: coef2 = -20'sd5235;
            28: coef2 = 20'sd6140;
            29: coef2 = -20'sd7186;
            30: coef2 = 20'sd8400;
            31: coef2 = -20'sd9817;
            32: coef2 = 20'sd11486;
            33: coef2 = -20'sd13475;
            34: coef2 = 20'sd15886;
            35: coef2 = -20'sd18876;
            36: coef2 = 20'sd22695;
            37: coef2 = -20'sd27782;
            38: coef2 = 20'sd34963;
            39: coef2 = -20'sd46013;
            40: coef2 = 20'sd65553;
            41: coef2 = -20'sd110533;
            42: coef2 = 20'sd333529;
            43: coef2 = 20'sd524287;
            default: coef2 = 20'sd0;
        endcase
    endfunction

    // Round to nearest and shift by 20 (C_COEF_BITS), clip to +-(2^23 - 1).
    function [24:0] round_sat;       // {saturated, value}
        input signed [44:0] a;
        reg signed [44:0] r;
        begin
            r = (a + 45'sd524288) >>> 20;
            if (r > 45'sd8388607)       round_sat = {1'b1, 24'h7fffff};
            else if (r < -45'sd8388607) round_sat = {1'b1, 24'h800001};
            else                        round_sat = {1'b0, r[23:0]};
        end
    endfunction

    // ---- input capture: one channel per cycle into the stage-1 lines ----
    reg [191:0] in_reg;
    reg wr_busy;
    reg [2:0] wr_ch;
    reg wr1_en, wr1_par;
    reg [2:0] wr1_ch;
    reg [23:0] wr1_data;
    reg ph1, e1_go;

    always @(posedge clk)
        if (valid_in) in_reg <= data_in;

    always @(posedge clk or posedge rst)
        if (rst) begin
            ph1 <= 1'b0; e1_go <= 1'b0; wr_busy <= 1'b0; wr_ch <= 3'd0;
            wr1_en <= 1'b0; wr1_par <= 1'b0; wr1_ch <= 3'd0; wr1_data <= 24'd0;
        end else begin
            e1_go <= 1'b0;
            wr1_en <= 1'b0;
            if (valid_in) begin
                wr_ch <= 3'd0;
                wr_busy <= 1'b1;
            end else if (wr_busy) begin
                wr1_en <= 1'b1;
                wr1_ch <= wr_ch;
                wr1_par <= ph1;          // 1: this frame is the one engine 1 reads as newest
                wr1_data <= in_reg[191 - wr_ch*24 -: 24];
                if (wr_ch == CH-1) begin
                    wr_busy <= 1'b0;
                    if (ph1) e1_go <= 1'b1;
                    ph1 <= ~ph1;
                end else
                    wr_ch <= wr_ch + 3'd1;
            end
        end

    // ---- engine 1: 96 kHz -> 48 kHz ----
    reg [1:0] st1;
    reg v1_a, mid1, vld1, sat1_r;
    reg [2:0] ch1;
    reg [3:0] tap1, cnt1;
    reg signed [44:0] acc1;
    reg signed [23:0] a1_a, a1_b;
    reg signed [19:0] cf1;
    reg wr2_en, wr2_par;
    reg [2:0] wr2_ch;
    reg [23:0] wr2_data;
    reg ph2;

    wire [CH*24-1:0] l1_ra, l1_rb, l1_rc;
    wire [23:0] r1a = l1_ra[ch1*24 +: 24];
    wire [23:0] r1b = l1_rb[ch1*24 +: 24];
    wire [23:0] r1c = l1_rc[ch1*24 +: 24];
    wire rot1 = (st1 == S_RUN) && (tap1 < F1-1);

    wire signed [24:0] pre1 = mid1 ? {a1_a[23], a1_a} : {a1_a[23], a1_a} + {a1_b[23], a1_b};
    wire signed [44:0] prod1 = pre1 * cf1;
    wire [24:0] rs1 = round_sat(acc1);

    always @(posedge clk or posedge rst)
        if (rst) begin
            st1 <= S_IDLE; ch1 <= 3'd0; tap1 <= 4'd0; acc1 <= 45'sd0; vld1 <= 1'b0;
            sat1_r <= 1'b0; wr2_en <= 1'b0; wr2_par <= 1'b0; wr2_ch <= 3'd0;
            wr2_data <= 24'd0; v1_a <= 1'b0; cnt1 <= 4'd0;
        end else begin
            vld1 <= 1'b0;
            wr2_en <= 1'b0;
            case (st1)
                S_IDLE:
                    if (e1_go) begin
                        ch1 <= 3'd0; tap1 <= 4'd0; acc1 <= 45'sd0; v1_a <= 1'b0;
                        st1 <= S_RUN;
                    end
                S_RUN: begin
                    if (tap1 < F1) begin            // issue
                        v1_a <= 1'b1;
                        tap1 <= tap1 + 4'd1;
                    end else
                        v1_a <= 1'b0;
                    if (v1_a) begin                 // accumulate last cycle's tap
                        acc1 <= acc1 + prod1;
                        cnt1 <= cnt1 + 4'd1;
                        if (cnt1 == F1-1) begin
                            st1 <= S_DONE;
                            cnt1 <= 4'd0;
                        end
                    end
                end
                S_DONE: begin
                    if (rs1[24]) sat1_r <= 1'b1;
                    wr2_en <= 1'b1;
                    wr2_ch <= ch1;
                    wr2_par <= ph2;                 // 1: engine 2 reads this frame as newest
                    wr2_data <= rs1[23:0];
                    acc1 <= 45'sd0; tap1 <= 4'd0; v1_a <= 1'b0;
                    if (ch1 == CH-1) begin
                        vld1 <= 1'b1;
                        st1 <= S_IDLE;
                    end else begin
                        ch1 <= ch1 + 3'd1;
                        st1 <= S_RUN;
                    end
                end
                default: st1 <= S_IDLE;
            endcase
        end

    // operand registers (no reset in the conversion either)
    always @(posedge clk)
        if (st1 == S_RUN && tap1 < F1) begin
            if (tap1 == F1-1) begin                 // centre tap: x[n-13]
                a1_a <= r1c; a1_b <= r1c; mid1 <= 1'b1;
            end else begin                          // pair x[n-2j], x[n-26+2j]
                a1_a <= r1a; a1_b <= r1b; mid1 <= 1'b0;
            end
            cf1 <= coef1(tap1);
        end

    // stage 2 fires on every second stage-1 output
    reg e2_go;
    always @(posedge clk or posedge rst)
        if (rst) begin
            e2_go <= 1'b0; ph2 <= 1'b0;
        end else begin
            e2_go <= 1'b0;
            if (vld1) begin
                if (ph2) e2_go <= 1'b1;
                ph2 <= ~ph2;
            end
        end

    // ---- engine 2: 48 kHz -> 24 kHz ----
    reg [1:0] st2;
    reg v2_a, mid2, vout_r, sat2_r;
    reg [2:0] ch2;
    reg [5:0] tap2, cnt2;
    reg signed [44:0] acc2;
    reg signed [23:0] a2_a, a2_b;
    reg signed [19:0] cf2;
    reg [191:0] out_reg;

    wire [CH*24-1:0] l2_ra, l2_rb, l2_rc;
    wire [23:0] r2a = l2_ra[ch2*24 +: 24];
    wire [23:0] r2b = l2_rb[ch2*24 +: 24];
    wire [23:0] r2c = l2_rc[ch2*24 +: 24];
    wire rot2 = (st2 == S_RUN) && (tap2 < F2-1);

    wire signed [24:0] pre2 = mid2 ? {a2_a[23], a2_a} : {a2_a[23], a2_a} + {a2_b[23], a2_b};
    wire signed [44:0] prod2 = pre2 * cf2;
    wire [24:0] rs2 = round_sat(acc2);

    always @(posedge clk or posedge rst)
        if (rst) begin
            st2 <= S_IDLE; ch2 <= 3'd0; tap2 <= 6'd0; acc2 <= 45'sd0; vout_r <= 1'b0;
            sat2_r <= 1'b0; v2_a <= 1'b0; cnt2 <= 6'd0;
        end else begin
            vout_r <= 1'b0;
            case (st2)
                S_IDLE:
                    if (e2_go) begin
                        ch2 <= 3'd0; tap2 <= 6'd0; acc2 <= 45'sd0; v2_a <= 1'b0;
                        st2 <= S_RUN;
                    end
                S_RUN: begin
                    if (tap2 < F2) begin
                        v2_a <= 1'b1;
                        tap2 <= tap2 + 6'd1;
                    end else
                        v2_a <= 1'b0;
                    if (v2_a) begin
                        acc2 <= acc2 + prod2;
                        cnt2 <= cnt2 + 6'd1;
                        if (cnt2 == F2-1) begin
                            st2 <= S_DONE;
                            cnt2 <= 6'd0;
                        end
                    end
                end
                S_DONE: begin
                    if (rs2[24]) sat2_r <= 1'b1;
                    acc2 <= 45'sd0; tap2 <= 6'd0; v2_a <= 1'b0;
                    if (ch2 == CH-1) begin
                        vout_r <= 1'b1;
                        st2 <= S_IDLE;
                    end else begin
                        ch2 <= ch2 + 3'd1;
                        st2 <= S_RUN;
                    end
                end
                default: st2 <= S_IDLE;
            endcase
        end

    always @(posedge clk) begin
        if (st2 == S_RUN && tap2 < F2) begin
            if (tap2 == F2-1) begin                 // centre tap: x[n-85]
                a2_a <= r2c; a2_b <= r2c; mid2 <= 1'b1;
            end else begin                          // pair x[n-2j], x[n-170+2j]
                a2_a <= r2a; a2_b <= r2b; mid2 <= 1'b0;
            end
            cf2 <= coef2(tap2);
        end
        if (st2 == S_DONE)
            out_reg[191 - ch2*24 -: 24] <= rs2[23:0];
    end

    // ---- delay lines, one pair per channel and stage ----
    // Active-low reset into the lines: sky130's resettable flop takes RESET_B,
    // so one inverter here instead of one per flop.
    wire rst_n = ~rst;
    genvar c;
    generate
        for (c = 0; c < CH; c = c + 1) begin : ln
            decim_line #(.H(H1)) s1 (
                .clk(clk), .rst_n(rst_n),
                .shift_e(wr1_en && wr1_ch == c && wr1_par),
                .shift_o(wr1_en && wr1_ch == c && !wr1_par),
                .rot(rot1 && ch1 == c), .din(wr1_data),
                .ra(l1_ra[c*24 +: 24]), .rb(l1_rb[c*24 +: 24]), .rc(l1_rc[c*24 +: 24]));
            decim_line #(.H(H2)) s2 (
                .clk(clk), .rst_n(rst_n),
                .shift_e(wr2_en && wr2_ch == c && wr2_par),
                .shift_o(wr2_en && wr2_ch == c && !wr2_par),
                .rot(rot2 && ch2 == c), .din(wr2_data),
                .ra(l2_ra[c*24 +: 24]), .rb(l2_rb[c*24 +: 24]), .rc(l2_rc[c*24 +: 24]));
        end
    endgenerate

    assign data_out = out_reg;
    assign valid_out = vout_r;
    assign saturated = sat1_r | sat2_r;
endmodule

// One channel's delay line for one halfband stage (see decimator above).
//   E = h1 (elements 0..H-1, newest first) then h2 (elements H..2H-1);
//   O = o (H elements, newest first).
// shift_e / shift_o push din in as element 0; rot turns h1 toward ra and h2
// toward rb by one place. ra = E[j] and rb = E[2H-1-j] after j turns; rc is
// the oldest O sample. A write and a turn never come in the same cycle: the
// engines read a line only between the bursts that write it.
module decim_line #(parameter H = 7)
  (input clk, input rst_n, input shift_e, input shift_o, input rot,
   input [23:0] din,
   output [23:0] ra, output [23:0] rb, output [23:0] rc);

    reg [24*H-1:0] h1, h2, o;   // element i at [24*i +: 24]

    always @(posedge clk or negedge rst_n)
        if (!rst_n) begin
            h1 <= {24*H{1'b0}}; h2 <= {24*H{1'b0}};
        end else if (shift_e) begin
            h1 <= {h1[24*(H-1)-1:0], din};
            h2 <= {h2[24*(H-1)-1:0], h1[24*H-1 -: 24]};
        end else if (rot) begin
            h1 <= {h1[23:0], h1[24*H-1:24]};
            h2 <= {h2[24*(H-1)-1:0], h2[24*H-1 -: 24]};
        end

    always @(posedge clk or negedge rst_n)
        if (!rst_n)       o <= {24*H{1'b0}};
        else if (shift_o) o <= {o[24*(H-1)-1:0], din};

    assign ra = h1[23:0];
    assign rb = h2[24*H-1 -: 24];
    assign rc = o[24*H-1 -: 24];
endmodule
