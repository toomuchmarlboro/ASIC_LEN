// Gate-level simulation of the routed chip24 netlist with tb/tb_top24.v.
//
// tb_top24 drives a `top_system` with split I2C/MDIO ports. The routed chip
// is `chip_top`: the pad ring around the flattened core. This module has
// top_system's port list and puts chip_top inside it, so tb_top24 runs on the
// chip unchanged. Run by tb/run_chip24_gate.sh.
//
// Pads: tb/pad_sim.v models each gpiov2 pad as PAD = OE_N ? z : OUT and
// IN = PAD. A bidirectional pad (I2C, MDIO) is driven from the testbench's
// *_i value whenever the chip is not driving it, and the pad's own OUT/OE_N
// are reported back as *_o/*_oe, as top_system reports them.
`timescale 1ns/1ps
module top_system (
    input  clk_24m576, input rst_n, input clk_50m_board,
    output adc_rst_n, output test_led, output debug_led_rx, output debug_led_tx,
    output en_15v, output en_48v,
    input  i2c_scl_i,  output i2c_scl_o,  output i2c_scl_oe,
    input  i2c_sda_i,  output i2c_sda_o,  output i2c_sda_oe,
    input  i2c2_scl_i, output i2c2_scl_o, output i2c2_scl_oe,
    input  i2c2_sda_i, output i2c2_sda_o, output i2c2_sda_oe,
    output bclk_out, output lrclk_out,
    input  sdata_in_A, input sdata_in_B, input sdata_in_C,
    output phy_rst_n,
    input  rmii_ref_clk, output rmii_tx_en, output [1:0] rmii_txd,
    input  rmii_crs_dv, input [1:0] rmii_rxd,
    output eth_mdc, input eth_mdio_i, output eth_mdio_o, output eth_mdio_oe,
    output buffer_state,
    output clkmon_audio_ok, output clkmon_rmii_ok, output clkmon_board_ok,
    output clkmon_rosc_div);

    wire p_clk24 = clk_24m576, p_rst = rst_n, p_clkb = clk_50m_board, p_clk50 = rmii_ref_clk;
    wire p_sa = sdata_in_A, p_sb = sdata_in_B, p_sc = sdata_in_C;
    wire p_crs = rmii_crs_dv, p_rxd0 = rmii_rxd[0], p_rxd1 = rmii_rxd[1];
    wire p_scl, p_sda, p_scl2, p_sda2, p_mdio;
    wire p_txd0, p_txd1;

    chip_top u (
        .sdata_in_A(p_sa), .sdata_in_B(p_sb), .sdata_in_C(p_sc),
        .clk_24m576(p_clk24), .clk_50m_board(p_clkb), .rmii_ref_clk(p_clk50),
        .rmii_rxd0(p_rxd0), .rmii_rxd1(p_rxd1), .rmii_crs_dv(p_crs), .rst_n(p_rst),
        .bclk_out(bclk_out), .lrclk_out(lrclk_out), .adc_rst_n(adc_rst_n),
        .rmii_txd0(p_txd0), .rmii_txd1(p_txd1), .rmii_tx_en(rmii_tx_en),
        .eth_mdc(eth_mdc), .phy_rst_n(phy_rst_n), .en_15v(en_15v), .en_48v(en_48v),
        .buffer_state(buffer_state), .debug_led_rx(debug_led_rx),
        .debug_led_tx(debug_led_tx), .test_led(test_led),
        .eth_mdio(p_mdio), .i2c_scl(p_scl), .i2c_sda(p_sda),
        .i2c2_scl(p_scl2), .i2c2_sda(p_sda2),
        .clkmon_audio_ok(clkmon_audio_ok), .clkmon_rmii_ok(clkmon_rmii_ok),
        .clkmon_board_ok(clkmon_board_ok), .clkmon_rosc_div(clkmon_rosc_div));

    assign rmii_txd = {p_txd1, p_txd0};

    // bidirectional pads: the testbench drives the pad while the chip does not
    assign p_scl  = u.pad_i2c_scl.OE_N  ? i2c_scl_i  : 1'bz;
    assign p_sda  = u.pad_i2c_sda.OE_N  ? i2c_sda_i  : 1'bz;
    assign p_scl2 = u.pad_i2c2_scl.OE_N ? i2c2_scl_i : 1'bz;
    assign p_sda2 = u.pad_i2c2_sda.OE_N ? i2c2_sda_i : 1'bz;
    assign p_mdio = u.pad_eth_mdio.OE_N ? eth_mdio_i : 1'bz;
    assign i2c_scl_o  = u.pad_i2c_scl.OUT;   assign i2c_scl_oe  = ~u.pad_i2c_scl.OE_N;
    assign i2c_sda_o  = u.pad_i2c_sda.OUT;   assign i2c_sda_oe  = ~u.pad_i2c_sda.OE_N;
    assign i2c2_scl_o = u.pad_i2c2_scl.OUT;  assign i2c2_scl_oe = ~u.pad_i2c2_scl.OE_N;
    assign i2c2_sda_o = u.pad_i2c2_sda.OUT;  assign i2c2_sda_oe = ~u.pad_i2c2_sda.OE_N;
    assign eth_mdio_o = u.pad_eth_mdio.OUT;  assign eth_mdio_oe = ~u.pad_eth_mdio.OE_N;

    // The clock monitor's ring (one NAND2 and 24 delay cells) cannot oscillate
    // in a zero-delay simulation. Its output net is driven here as a 40 MHz
    // clock, the static-timing estimate at the typical corner, held low while
    // rst_n is low as the real ring is.
    reg rosc_sim = 1'b0;
    always #12.5 rosc_sim = rst_n ? ~rosc_sim : 1'b0;
    initial force u.\u_core.u_clkmon.ring[24]  = rosc_sim;

    // tb_top24 does not look at the clock monitor; report its pins as they change
    always @(clkmon_audio_ok or clkmon_rmii_ok or clkmon_board_ok)
        $display("%0d ns clkmon audio/rmii/board ok = %b%b%b", $time,
                 clkmon_audio_ok, clkmon_rmii_ok, clkmon_board_ok);
    integer rosc_edges = 0;
    always @(posedge clkmon_rosc_div) rosc_edges = rosc_edges + 1;
    always @(rosc_edges) if (rosc_edges == 10)
        $display("%0d ns clkmon_rosc_div: 10 rising edges", $time);
endmodule
