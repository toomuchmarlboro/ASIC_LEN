// src/decimator.v (polyphase delay lines) against the GHDL conversion of
// legacy/rtl/decimator.vhd with CH = 8 (module decimator_conv, made by
// synth/make_decimator.sh 8 in tb/run_decim_poly.sh). Same frames into both;
// valid_out and saturated are compared on every cycle and data_out on every
// valid_out. Input: full-scale random, then held near-full-scale values
// (to reach saturation), then small random, per channel. Run by
// tb/run_decim_poly.sh. Exit status: "POLY PASS" or "POLY FAIL" on stdout.
`timescale 1ns/1ps
module tb_decim_poly;
    parameter NFR = 3000;              // input frames (96 kHz samples)
    reg clk = 1'b0;
    reg rst = 1'b1;
    always #20 clk = ~clk;

    reg [191:0] din;
    reg valid = 1'b0;
    wire [191:0] d_new, d_old;
    wire v_new, v_old, s_new, s_old;

    decimator      dut  (.clk(clk), .rst(rst), .data_in(din), .valid_in(valid),
                         .data_out(d_new), .valid_out(v_new), .saturated(s_new));
    decimator_conv refm (.clk(clk), .rst(rst), .data_in(din), .valid_in(valid),
                         .data_out(d_old), .valid_out(v_old), .saturated(s_old));

    integer f, c, nout, nerr, seed, nsat_cyc;
    reg [23:0] v;
    initial begin
        seed = 20261113; nout = 0; nerr = 0; nsat_cyc = 0; din = 192'd0;
        repeat (5) @(posedge clk);
        rst <= 1'b0;
        repeat (20) @(posedge clk);
        for (f = 0; f < NFR; f = f + 1) begin
            for (c = 0; c < 8; c = c + 1) begin
                if (f < NFR/3)          v = $random(seed);                       // full scale
                else if (f < 2*NFR/3)   v = ((f / 40 + c) % 2) ? 24'h7ffff0 - c : 24'h800010 + c;  // held extremes
                else                    v = $random(seed) % 4096;                // small
                din[191 - c*24 -: 24] = v;
            end
            @(posedge clk) valid <= 1'b1;
            @(posedge clk) valid <= 1'b0;
            repeat (254) @(posedge clk);
        end
        repeat (2048) @(posedge clk);
        $display("frames %0d, outputs %0d, mismatches %0d, saturated new %b old %b (%0d cycles)",
                 NFR, nout, nerr, s_new, s_old, nsat_cyc);
        if (nerr == 0 && nout >= NFR/4 - 2 && s_new === s_old) $display("POLY PASS");
        else $display("POLY FAIL");
        $finish;
    end

    always @(posedge clk) if (!rst) begin
        if (s_new) nsat_cyc = nsat_cyc + 1;
        if (v_new !== v_old || s_new !== s_old) begin
            nerr = nerr + 1;
            if (nerr < 10) $display("%0t: valid %b/%b saturated %b/%b", $time, v_new, v_old, s_new, s_old);
        end
        if (v_old) begin
            nout = nout + 1;
            if (d_new !== d_old) begin
                nerr = nerr + 1;
                if (nerr < 10) $display("%0t: output %0d differs\n new %h\n old %h", $time, nout, d_new, d_old);
            end
        end
    end
endmodule
