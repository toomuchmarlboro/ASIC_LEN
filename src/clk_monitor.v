// clk_monitor - on-chip ring oscillator and loss-of-clock monitor.
// Hand-written (second filing, 2026-11-10). See notes/clkmon.md.
//
// A ring oscillator built from explicitly instantiated sky130 standard cells
// clocks a monitor that watches the three external clocks. The monitor only
// reports: it does not reset or gate anything, so no other block depends on
// the ring's frequency, which varies with process, voltage and temperature.
//
// Ring: one NAND2 (the enable, and the ring's one inversion) followed by
// RING_STAGES non-inverting delay cells. With dlygate4sd3_1 at about 0.51 ns
// per stage (tt, light load) and 24 stages the period is about 25 ns, so
// about 40 MHz. The real figure per corner comes from STA (notes/clkmon.md).
// The ring stops while rst_n is low: the NAND output is held high.
//
// Monitor, per external clock:
//   - a 5-bit counter in that clock's own domain; its MSB toggles at f/32;
//   - two flops bring the MSB into the ring domain, a third finds its edges;
//   - edges are counted over a window of 256 ring cycles; at the end of each
//     window, *_ok <= (two or more edges seen).
// At 24.576 MHz the MSB gives 1.536 M edges/s, about 9 per window at 40 MHz;
// 50 MHz gives about 19. A stopped clock gives none, and *_ok falls at the
// end of the next full window.
//
// rosc_div is the ring divided by 256 (the window counter's MSB), for
// measuring the ring frequency from outside.
//
// Simulation: define CLKMON_BEHAVIOURAL for a delay-based ring (RTL sim).
// Gate-level simulation uses the cell models with a unit delay.
module clk_monitor (
    input  wire rst_n,        // asynchronous, active low; also the ring enable
    input  wire clk_audio,    // clk_24m576
    input  wire clk_rmii,     // rmii_ref_clk
    input  wire clk_board,    // clk_50m_board
    output wire audio_ok,
    output wire rmii_ok,
    output wire board_ok,
    output wire rosc_div
);

    localparam RING_STAGES = 24;   // even: the NAND is the only inversion

    // ------------------------------------------------------------------
    // Ring oscillator
    // ------------------------------------------------------------------
    wire rosc;

`ifdef CLKMON_BEHAVIOURAL
    reg rosc_r;
    initial rosc_r = 1'b1;
    always begin
        #12.5;
        if (rst_n) rosc_r = ~rosc_r; else rosc_r = 1'b1;
    end
    assign rosc = rosc_r;
`else
    wire [RING_STAGES:0] ring;
    sky130_fd_sc_hd__nand2_1 ring_nand (
        .A(rst_n), .B(ring[RING_STAGES]), .Y(ring[0])
    );
    genvar i;
    generate
        for (i = 0; i < RING_STAGES; i = i + 1) begin : ring_dly
            sky130_fd_sc_hd__dlygate4sd3_1 u_dly (
                .A(ring[i]), .X(ring[i+1])
            );
        end
    endgenerate
    assign rosc = ring[RING_STAGES];
`endif

    // ------------------------------------------------------------------
    // Ring-domain reset: asserted asynchronously, released after two ring
    // cycles.
    // ------------------------------------------------------------------
    reg [1:0] rst_sync;
    always @(posedge rosc or negedge rst_n) begin
        if (!rst_n) rst_sync <= 2'b00;
        else        rst_sync <= {rst_sync[0], 1'b1};
    end
    wire rrst_n = rst_sync[1];

    // ------------------------------------------------------------------
    // Dividers in the monitored domains. Free-running; a release of rst_n
    // close to an edge only shifts their phase, which the monitor ignores.
    // ------------------------------------------------------------------
    reg [4:0] div_audio, div_rmii, div_board;
    always @(posedge clk_audio or negedge rst_n)
        if (!rst_n) div_audio <= 5'd0; else div_audio <= div_audio + 5'd1;
    always @(posedge clk_rmii or negedge rst_n)
        if (!rst_n) div_rmii <= 5'd0; else div_rmii <= div_rmii + 5'd1;
    always @(posedge clk_board or negedge rst_n)
        if (!rst_n) div_board <= 5'd0; else div_board <= div_board + 5'd1;

    // ------------------------------------------------------------------
    // Synchronisers and edge detection in the ring domain
    // ------------------------------------------------------------------
    reg [2:0] s_audio, s_rmii, s_board;
    always @(posedge rosc or negedge rrst_n) begin
        if (!rrst_n) begin
            s_audio <= 3'b000;
            s_rmii  <= 3'b000;
            s_board <= 3'b000;
        end else begin
            s_audio <= {s_audio[1:0], div_audio[4]};
            s_rmii  <= {s_rmii[1:0],  div_rmii[4]};
            s_board <= {s_board[1:0], div_board[4]};
        end
    end
    wire e_audio = s_audio[2] ^ s_audio[1];
    wire e_rmii  = s_rmii[2]  ^ s_rmii[1];
    wire e_board = s_board[2] ^ s_board[1];

    // ------------------------------------------------------------------
    // Window and verdicts
    // ------------------------------------------------------------------
    reg [7:0] win;
    reg [1:0] n_audio, n_rmii, n_board;   // saturating edge counts
    reg ok_audio, ok_rmii, ok_board;
    wire win_end = (win == 8'hFF);

    always @(posedge rosc or negedge rrst_n) begin
        if (!rrst_n) begin
            win      <= 8'd0;
            n_audio  <= 2'd0;
            n_rmii   <= 2'd0;
            n_board  <= 2'd0;
            ok_audio <= 1'b0;
            ok_rmii  <= 1'b0;
            ok_board <= 1'b0;
        end else begin
            win <= win + 8'd1;
            if (win_end) begin
                ok_audio <= n_audio[1];
                ok_rmii  <= n_rmii[1];
                ok_board <= n_board[1];
                n_audio  <= {1'b0, e_audio};
                n_rmii   <= {1'b0, e_rmii};
                n_board  <= {1'b0, e_board};
            end else begin
                if (e_audio && !n_audio[1]) n_audio <= n_audio + 2'd1;
                if (e_rmii  && !n_rmii[1])  n_rmii  <= n_rmii  + 2'd1;
                if (e_board && !n_board[1]) n_board <= n_board + 2'd1;
            end
        end
    end

    assign audio_ok = ok_audio;
    assign rmii_ok  = ok_rmii;
    assign board_ok = ok_board;
    assign rosc_div = win[7];

endmodule
