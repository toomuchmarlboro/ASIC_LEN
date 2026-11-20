// V4 of rtl_change_review.md: src/clk_monitor.v. Starts all three clocks,
// stops and restarts each in turn, and checks the three verdicts after each
// step; measures the rosc_div period. RTL with CLKMON_BEHAVIOURAL, or gate
// level with the sky130 cell models (unit delay). See notes/clkmon.md.
`timescale 1ns/1ps
module tb_clk_monitor;
    reg rst_n = 1'b1;          // falls at 10 ns: an edge for the async resets
    reg ca = 1'b0, cr = 1'b0, cb = 1'b0;
    reg run_a = 1'b1, run_r = 1'b1, run_b = 1'b1;
    always #20.345 if (run_a) ca = ~ca;   // 24.576 MHz
    always #10     if (run_r) cr = ~cr;   // 50 MHz
    always #10.1   if (run_b) cb = ~cb;   // 50 MHz board, not phase-locked to rmii

    wire a_ok, r_ok, b_ok, rdiv;
    clk_monitor dut (.rst_n(rst_n), .clk_audio(ca), .clk_rmii(cr), .clk_board(cb),
                     .audio_ok(a_ok), .rmii_ok(r_ok), .board_ok(b_ok), .rosc_div(rdiv));

    integer errors = 0;
    task check_ok(input [2:0] want, input [8*24-1:0] what);
        begin
            if ({a_ok, r_ok, b_ok} !== want) begin
                errors = errors + 1;
                $display("FAIL %0s: audio/rmii/board ok = %b%b%b, want %b at %0t",
                         what, a_ok, r_ok, b_ok, want, $time);
            end else
                $display("ok   %0s: %b%b%b at %0t", what, a_ok, r_ok, b_ok, $time);
        end
    endtask

    // Ring frequency from rosc_div (ring / 256).
    realtime t0, t1;
    initial begin
        @(posedge rst_n);
        @(posedge rdiv); t0 = $realtime;
        @(posedge rdiv); t1 = $realtime;
        $display("rosc_div period %0.1f ns: ring %0.2f MHz", t1 - t0, 256.0e3 / (t1 - t0));
    end

    localparam real SETTLE = 40000;   // ns; two windows at 12.8 MHz ring
    initial begin
        #10 rst_n = 1'b0;
        #190 check_ok(3'b000, "in reset");
        rst_n = 1'b1;
        #SETTLE check_ok(3'b111, "all running");
        run_a = 0; #SETTLE check_ok(3'b011, "audio stopped");
        run_a = 1; #SETTLE check_ok(3'b111, "audio restarted");
        run_r = 0; #SETTLE check_ok(3'b101, "rmii stopped");
        run_r = 1; #SETTLE check_ok(3'b111, "rmii restarted");
        run_b = 0; #SETTLE check_ok(3'b110, "board stopped");
        run_b = 1; #SETTLE check_ok(3'b111, "board restarted");
        run_a = 0; run_r = 0; run_b = 0; #SETTLE check_ok(3'b000, "all stopped");
        run_a = 1; run_r = 1; run_b = 1; #SETTLE check_ok(3'b111, "all restarted");
        rst_n = 1'b0; #100 check_ok(3'b000, "reset again");
        if (errors == 0) $display("PASS"); else $display("FAIL (%0d)", errors);
        $finish;
    end
endmodule
