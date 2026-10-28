// Full-chip check of the 24-channel build, src/*.v as converted. See
// notes/channels24.md.
//
// Audio and Ethernet (+test=1..4, a few ms):
//   Three SDATA lines are driven from free-running LFSRs, or held at zero, or
//   wired to another line. Every Ethernet frame the chip sends is captured off
//   RMII and decoded: preamble, FCS (CRC-32), EtherType, IPv4 total length and
//   header checksum, UDP length, then the 602-byte payload: magic, sequence
//   number, eight 74-byte frames with their frame index. Then the channel map:
//     test 1  C = A          channels 17-24 equal 1-8 in every frame
//     test 2  A = B = 0      channels 1-16 all zero, 17-24 carry data
//     test 3  C = 0          channels 17-24 all zero, 1-16 carry data
//     test 4  C = B          channels 17-24 equal 9-16 in every frame
//   Copying a line is the strongest check that needs no ADC model: whatever
//   tdm8_rx makes of line A, it must make of line C, in the same frame, in
//   channels 17-24.
//
// I2C (+test=5, about 250 ms of chip time): two register-file slaves at 0x11
// and 0x31 on the second bus, four on the first (0x11..0x71, with the first
// bus's SCL/SDA swap). After boot, each bus-2 part must hold the values the
// sequencer writes, including the slot map of its position (part 5 like part
// 1, part 6 like part 2), and no data byte may have gone to 0x51 or 0x71 on
// bus 2.
//
// Plusargs: +test=<n>  +us=<run time, microseconds>

`timescale 1ns/1ps

module tb_top24;

    integer TEST, US;
    reg clk24 = 1'b0, clk50 = 1'b0, clkb = 1'b0, rst_n = 1'b0;
    always #20.345 clk24 = ~clk24;      // 24.576 MHz
    always #10     clk50 = ~clk50;      // RMII reference
    always #10.01  clkb  = ~clkb;       // board clock, deliberately not locked to RMII

    // ------------------------------------------------------------ SDATA
    reg [22:0] la = 23'h1ACE01, lb = 23'h05EED5, lc = 23'h3C0FFE;
    always @(negedge clk24) begin
        la <= {la[21:0], la[22] ^ la[17]};
        lb <= {lb[21:0], lb[22] ^ lb[17]};
        lc <= {lc[21:0], lc[22] ^ lc[17]};
    end
    reg sda_a, sda_b, sda_c;
    always @* begin
        sda_a = la[0]; sda_b = lb[0]; sda_c = lc[0];
        case (TEST)
            1: sda_c = sda_a;
            2: begin sda_a = 1'b0; sda_b = 1'b0; end
            3: sda_c = 1'b0;
            4: sda_c = sda_b;
            default: ;
        endcase
    end

    // ------------------------------------------------------------ I2C
    wire scl1_oe, sda1_oe, scl2_oe, sda2_oe;
    wire [5:0] s_low;                    // slave pull-downs
    // Bus 1: C_I2C_SWAP, the chip's i2c_scl pad is wired to the SDA net
    wire bus1_scl = ~sda1_oe;
    wire bus1_sda = ~(scl1_oe | s_low[0] | s_low[1] | s_low[2] | s_low[3]);
    wire bus2_scl = ~scl2_oe;
    wire bus2_sda = ~(sda2_oe | s_low[4] | s_low[5]);

    i2c_reg_slave #(7'h11) p1 (bus1_scl, bus1_sda, s_low[0]);
    i2c_reg_slave #(7'h31) p2 (bus1_scl, bus1_sda, s_low[1]);
    i2c_reg_slave #(7'h51) p3 (bus1_scl, bus1_sda, s_low[2]);
    i2c_reg_slave #(7'h71) p4 (bus1_scl, bus1_sda, s_low[3]);
    i2c_reg_slave #(7'h11) p5 (bus2_scl, bus2_sda, s_low[4]);
    i2c_reg_slave #(7'h31) p6 (bus2_scl, bus2_sda, s_low[5]);
    // a non-acknowledging spy on bus 2 that counts data writes to 0x51/0x71
    i2c_reg_slave #(7'h51, 0) spy51 (bus2_scl, bus2_sda, );
    i2c_reg_slave #(7'h71, 0) spy71 (bus2_scl, bus2_sda, );

    // ------------------------------------------------------------ DUT
    wire tx_en; wire [1:0] txd; wire bclk, lrclk;
    top_system dut (
        .clk_24m576(clk24), .rst_n(rst_n), .clk_50m_board(clkb),
        .adc_rst_n(), .test_led(), .debug_led_rx(), .debug_led_tx(),
        .en_15v(), .en_48v(),
        .i2c_scl_i(bus1_sda), .i2c_scl_o(), .i2c_scl_oe(scl1_oe),
        .i2c_sda_i(bus1_scl), .i2c_sda_o(), .i2c_sda_oe(sda1_oe),
        .i2c2_scl_i(bus2_scl), .i2c2_scl_o(), .i2c2_scl_oe(scl2_oe),
        .i2c2_sda_i(bus2_sda), .i2c2_sda_o(), .i2c2_sda_oe(sda2_oe),
        .bclk_out(bclk), .lrclk_out(lrclk),
        .sdata_in_A(sda_a), .sdata_in_B(sda_b), .sdata_in_C(sda_c),
        .phy_rst_n(), .rmii_ref_clk(clk50), .rmii_tx_en(tx_en), .rmii_txd(txd),
        .rmii_crs_dv(1'b0), .rmii_rxd(2'b00),
        .eth_mdc(), .eth_mdio_i(1'b1), .eth_mdio_o(), .eth_mdio_oe(),
        .buffer_state());

    // ------------------------------------------------------------ RMII capture
    reg [7:0] fr [0:2047];
    integer nb, nd; reg [7:0] cur;
    integer errors = 0, frames = 0, last_seq = -1;
    integer nz_lo = 0, nz_mid = 0, nz_hi = 0, eq_ac = 0, eq_bc = 0, ne_ab = 0, nslots = 0;
    reg was_en = 1'b0;

    always @(posedge clk50) begin
        if (tx_en && !was_en) begin nb = 0; nd = 0; end
        if (tx_en) begin
            cur = {txd, cur[7:2]};
            nd = nd + 1;
            if (nd == 4) begin fr[nb] = cur; nb = nb + 1; nd = 0; end
        end else if (was_en) begin
            check_frame;
        end
        was_en <= tx_en;
    end

    function [31:0] crc_byte(input [31:0] c, input [7:0] d);
        integer k; reg [31:0] r;
        begin
            r = c ^ {24'd0, d};
            for (k = 0; k < 8; k = k + 1) r = r[0] ? (r >> 1) ^ 32'hEDB88320 : r >> 1;
            crc_byte = r;
        end
    endfunction

    task err(input [8*64-1:0] msg);
        begin errors = errors + 1; if (errors < 20) $display("ERROR frame %0d: %0s", frames, msg); end
    endtask

    task check_frame;
        integer s, i, n, f, c, k, seq, sum, a, b2;
        reg [31:0] crc;
        reg all_lo, all_mid, all_hi, same_ac, same_bc, same_ab;
        begin
            frames = frames + 1;
            if (TEST > 100) begin $write("frame %0d len %0d:", frames, nb); for (i = 0; i < 60 && i < nb; i = i + 1) $write(" %h", fr[i]); $write("\n"); end
            // preamble 7 x 55, SFD D5
            for (i = 0; i < 7; i = i + 1) if (fr[i] != 8'h55) err("preamble");
            if (fr[7] != 8'hD5) err("SFD");
            s = 8; n = nb - s;                       // frame incl. FCS
            if (n != 644 + 4) begin err("length"); $display("  got %0d bytes, expected 648", n); end
            crc = 32'hFFFFFFFF;
            for (i = 0; i < n - 4; i = i + 1) crc = crc_byte(crc, fr[s + i]);
            crc = ~crc;
            if ({fr[s+n-1], fr[s+n-2], fr[s+n-3], fr[s+n-4]} != crc) err("FCS");
            if (fr[s+12] != 8'h08 || fr[s+13] != 8'h00) err("EtherType");
            if ({fr[s+16], fr[s+17]} != 16'd630) err("IP total length != 630");
            sum = 0;
            for (i = 0; i < 20; i = i + 2) sum = sum + {fr[s+14+i], fr[s+15+i]};
            while (sum > 16'hFFFF) sum = (sum & 16'hFFFF) + (sum >> 16);
            if (sum != 16'hFFFF) err("IP header checksum");
            if ({fr[s+38], fr[s+39]} != 16'd610) err("UDP length != 610");
            s = s + 42;                               // payload
            if ({fr[s], fr[s+1], fr[s+2], fr[s+3]} != 32'hADA19778) err("magic");
            seq = {fr[s+4], fr[s+5], fr[s+6], fr[s+7]};
            if (last_seq >= 0 && seq != last_seq + 1) err("sequence number");
            last_seq = seq;
            for (f = 0; f < 8; f = f + 1) begin
                b2 = s + 10 + 74 * f;
                if (fr[b2 + 1] != f) err("frame index");
                a = b2 + 2;                               // channel c at a + 3c
                all_lo = 1; all_mid = 1; all_hi = 1; same_ac = 1; same_bc = 1; same_ab = 1;
                for (c = 0; c < 8; c = c + 1)
                    for (k = 0; k < 3; k = k + 1) begin
                        if (fr[a + 3*c + k] != 0)      all_lo  = 0;
                        if (fr[a + 3*(c+8) + k] != 0)  all_mid = 0;
                        if (fr[a + 3*(c+16) + k] != 0) all_hi  = 0;
                        if (fr[a + 3*(c+16) + k] != fr[a + 3*c + k])     same_ac = 0;
                        if (fr[a + 3*(c+16) + k] != fr[a + 3*(c+8) + k]) same_bc = 0;
                        if (fr[a + 3*(c+8) + k]  != fr[a + 3*c + k])     same_ab = 0;
                    end
                nslots = nslots + 1;
                nz_lo = nz_lo + !all_lo; nz_mid = nz_mid + !all_mid; nz_hi = nz_hi + !all_hi;
                eq_ac = eq_ac + same_ac; eq_bc = eq_bc + same_bc; ne_ab = ne_ab + !same_ab;
            end
        end
    endtask

    // ------------------------------------------------------------ run
    initial begin
        if (!$value$plusargs("test=%d", TEST)) TEST = 1;
        if (!$value$plusargs("us=%d", US)) US = 3000;
        nb = 0; nd = 0; cur = 0;
        #1000 rst_n = 1'b1;
        #(US * 1000.0);
        report;
        $finish;
    end

    task report;
        integer ok;
        begin
            $display("test %0d: %0d frames, %0d audio frames; nonzero A/B/C %0d/%0d/%0d; C=A %0d, C=B %0d, A!=B %0d",
                     TEST, frames, nslots, nz_lo, nz_mid, nz_hi, eq_ac, eq_bc, ne_ab);
            ok = (errors == 0);
            if (TEST <= 4 && frames < 10) begin ok = 0; $display("ERROR: too few frames"); end
            case (TEST)
                1: ok = ok && eq_ac == nslots && nz_lo > 0 && ne_ab > 0;
                2: ok = ok && nz_lo == 0 && nz_mid == 0 && nz_hi > 0;
                3: ok = ok && nz_hi == 0 && nz_lo > 0 && nz_mid > 0;
                4: ok = ok && eq_bc == nslots && nz_mid > 0 && ne_ab > 0;
                5: begin
                    $display("bus 1: writes 0x11 %0d 0x31 %0d 0x51 %0d 0x71 %0d; bus 2: 0x11 %0d 0x31 %0d, to 0x51 %0d 0x71 %0d",
                             p1.nwr, p2.nwr, p3.nwr, p4.nwr, p5.nwr, p6.nwr, spy51.nwr, spy71.nwr);
                    $display("part 5 regs 00=%h 05=%h 06=%h 07=%h 08=%h; part 6 07=%h 08=%h; part 1 07=%h part 2 07=%h",
                             p5.mem[0], p5.mem[5], p5.mem[6], p5.mem[7], p5.mem[8], p6.mem[7], p6.mem[8], p1.mem[7], p2.mem[7]);
                    ok = ok && p5.nwr > 0 && p6.nwr > 0 && spy51.nwr == 0 && spy71.nwr == 0
                            && p5.mem[0] == 8'h01 && p5.mem[5] == 8'h5B && p5.mem[6] == 8'h08
                            && p5.mem[7] == p1.mem[7] && p5.mem[8] == p1.mem[8]
                            && p6.mem[7] == p2.mem[7] && p6.mem[8] == p2.mem[8]
                            && p6.mem[0] == 8'h01 && p1.nwr > 0 && p4.nwr > 0;
                end
            endcase
            if (ok) $display("TOP24 PASS"); else $display("TOP24 FAIL");
        end
    endtask
endmodule

// I2C slave with a 256-byte register file and auto-increment, enough to stand
// in for an ADAU1978 on the bus: write <reg> <data...>, or write <reg> then
// repeated-start read. ACK=0 makes a listener that never acknowledges and only
// counts the data bytes addressed to it (there should be none).
module i2c_reg_slave #(parameter [6:0] ADDR = 7'h11, parameter ACK = 1)
    (input scl, input sda, output reg low);
    reg [7:0] mem [0:255];
    reg [7:0] sr, ptr, rd;
    integer cnt, byteidx, nwr, k;
    reg active, sel, rw;
    initial begin
        low = 0; active = 0; cnt = 0; byteidx = 0; nwr = 0; ptr = 0; sel = 0; rw = 0;
        for (k = 0; k < 256; k = k + 1) mem[k] = 8'h00;
    end
    always @(negedge sda) if (scl === 1'b1) begin active = 1; cnt = 0; byteidx = 0; sel = 0; end
    always @(posedge sda) if (scl === 1'b1) begin active = 0; low = 0; end
    always @(posedge scl) if (active) begin
        cnt = cnt + 1;
        if (cnt <= 8) sr = {sr[6:0], sda === 1'b1};
    end
    always @(negedge scl) if (active) begin
        if (cnt == 8) begin
            if (byteidx == 0) begin
                rw = sr[0];
                sel = (sr[7:1] == ADDR);
                low = sel && ACK;
            end else if (!rw) begin
                if (sel && byteidx == 1) ptr = sr;
                else if (sel) begin mem[ptr] = sr; ptr = ptr + 1; nwr = nwr + 1; end
                low = sel && ACK;
            end else low = 0;                     // read: release for the master's ACK
        end else if (cnt == 9) begin
            cnt = 0; byteidx = byteidx + 1;
            if (rw && sel && ACK) begin rd = mem[ptr]; ptr = ptr + 1; low = ~rd[7]; end
            else low = 0;
        end else if (rw && sel && ACK && cnt >= 1 && cnt <= 7) begin
            low = ~rd[7 - cnt];
        end
    end
endmodule
