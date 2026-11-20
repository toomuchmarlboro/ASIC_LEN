// Decimator check for the second filing: the 8-channel src/decimator.v (DUT)
// against a 16-channel conversion with the same gain fix (REF, module
// decimator16, made by synth/make_decimator.sh 16 in tb/run_decim8.sh).
// Both get the same frames; channels 1-8 of REF get what the DUT gets.
// Every valid_out is logged; tb/decim8_check.py compares the logs with each
// other and with UATR_TDM/sim/decim_ref_vectors.txt. See notes/decim24.md.
`timescale 1ns/1ps
module tb_decim8;
    parameter NFR = 400;                 // input frames (96 kHz samples)
    reg clk = 1'b0;
    reg rst = 1'b1;
    always #20 clk = ~clk;               // 25 MHz, close to 24.576 MHz

    reg [23:0] stim [0:NFR*16-1];        // frame f, channel c at f*16+c
    reg [383:0] din16;
    reg valid = 1'b0;
    wire [191:0] dout8;
    wire [383:0] dout16;
    wire v8, v16, sat8, sat16;

    decimator   dut (.clk(clk), .rst(rst), .data_in(din16[383:192]), .valid_in(valid),
                     .data_out(dout8), .valid_out(v8), .saturated(sat8));
    decimator16 refm (.clk(clk), .rst(rst), .data_in(din16), .valid_in(valid),
                     .data_out(dout16), .valid_out(v16), .saturated(sat16));

    integer f, c, k, fd, n8, n16;
    initial begin
        $readmemh("stim.hex", stim);
        fd = $fopen("out.log", "w");
        n8 = 0; n16 = 0; din16 = 384'd0;
        repeat (5) @(posedge clk);
        rst <= 1'b0;
        repeat (20) @(posedge clk);
        for (f = 0; f < NFR; f = f + 1) begin
            for (c = 0; c < 16; c = c + 1)
                din16[383 - c*24 -: 24] = stim[f*16 + c];
            @(posedge clk) valid <= 1'b1;
            @(posedge clk) valid <= 1'b0;
            repeat (254) @(posedge clk);
        end
        repeat (2048) @(posedge clk);
        $display("frames %0d, outputs dut %0d ref %0d, saturated dut %b ref %b",
                 NFR, n8, n16, sat8, sat16);
        $fclose(fd);
        $finish;
    end

    always @(posedge clk) begin
        if (v8) begin
            $fwrite(fd, "D %0d", n8);
            for (k = 0; k < 8; k = k + 1) $fwrite(fd, " %0d", $signed(dout8[191 - k*24 -: 24]));
            $fwrite(fd, "\n"); n8 = n8 + 1;
        end
        if (v16) begin
            $fwrite(fd, "R %0d", n16);
            for (k = 0; k < 16; k = k + 1) $fwrite(fd, " %0d", $signed(dout16[383 - k*24 -: 24]));
            $fwrite(fd, "\n"); n16 = n16 + 1;
        end
    end
endmodule
