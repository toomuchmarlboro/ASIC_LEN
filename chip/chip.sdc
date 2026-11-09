# Timing constraints of the pad-ring chip (chip/chip_top.v), at the chip's
# pins: the bond pads. The same clocks, clock relations and I/O budgets as
# the core's top_system.sdc, so every path now runs through the pad cells
# (SkyWater's timing models) into and out of the core (its timing model from
# run core16). notes/padring.md.
#
# Differences from top_system.sdc, all from the pins being pads (and the
# electrical limits, below):
# - The I2C and MDIO lines are one bidirectional pin each. Their output side
#   keeps the core's output budget (clk_rmii); their input side, like the
#   core's *_i, is asynchronous and not timed.
# - No driving cell on the inputs: an input pin is the pad, driven from
#   outside the chip, not a standard cell; an input transition is set instead.
# - Outputs get half the core's I/O budget: 10 % of the period, against 20 %
#   (IO_DELAY_CONSTRAINT, used for the inputs as in the core). The core's
#   budget covers everything outside the core, its output pad included; here
#   the pad is inside the analysed path (3.4 ns for lrclk_out's pad at the
#   slow corner), so about half is left for the board. At 20 % lrclk_out
#   failed by 0.36 ns (run chip6); at 10 % for the inputs as well, input hold
#   failed (chip7: the input pads and the clock pad shift both sides).

create_clock -name clk_audio -period 40.690 [get_ports clk_24m576]     ;# 24.576 MHz
create_clock -name clk_rmii  -period 20.000 [get_ports rmii_ref_clk]   ;# 50 MHz, PHY
create_clock -name clk_board -period 20.000 [get_ports clk_50m_board]  ;# 50 MHz, board

set_clock_groups -asynchronous \
    -group [get_clocks clk_audio] \
    -group [get_clocks clk_rmii] \
    -group [get_clocks clk_board]

set clocks [all_clocks]

# Electrical limits: the libraries' own, not top_system.sdc's design-wide
# 0.75 ns / 0.2 pF. Those are the core's rules for its standard-cell nets and
# are checked in the core's run. The nets at this level are pad nets (bond
# pad and off-chip load), the two analogue buses that run round the ring
# (about 4.5 pF, undriven here), and short wires from the core to the pads,
# which SkyWater's pad models and the cells' libraries limit.
set_max_fanout $::env(MAX_FANOUT_CONSTRAINT) [current_design]

proc io_delay {period} { return [expr $period * $::env(IO_DELAY_CONSTRAINT) / 100] }
proc out_delay {period} { return [expr $period * 10 / 100] }

set audio_in  [get_ports {sdata_in_A sdata_in_B sdata_in_C}]
set audio_out [get_ports {lrclk_out}]
set rmii_in   [get_ports {rmii_crs_dv rmii_rxd0 rmii_rxd1}]
set rmii_out  [get_ports {rmii_tx_en rmii_txd0 rmii_txd1 debug_led_rx debug_led_tx
                          i2c_scl i2c_sda i2c2_scl i2c2_sda eth_mdc eth_mdio}]
set board_out [get_ports {adc_rst_n test_led en_15v en_48v phy_rst_n}]

set_input_delay  [io_delay 40.690] -clock clk_audio $audio_in
set_output_delay [out_delay 40.690] -clock clk_audio $audio_out
set_input_delay  [io_delay 20.000] -clock clk_rmii  $rmii_in
set_output_delay [out_delay 20.000] -clock clk_rmii  $rmii_out
set_output_delay [out_delay 20.000] -clock clk_board $board_out

# Asynchronous inputs, synchronised inside the core; outputs that are
# static or divided clocks (as in top_system.sdc).
set_false_path -from [get_ports {rst_n}]
set_false_path -to   [get_ports {buffer_state bclk_out}]

set_input_transition $::env(CLOCK_TRANSITION_CONSTRAINT) [all_inputs]
set_load [expr $::env(OUTPUT_CAP_LOAD) / 1000.0] [all_outputs]

set_clock_uncertainty $::env(CLOCK_UNCERTAINTY_CONSTRAINT) $clocks
set_clock_transition  $::env(CLOCK_TRANSITION_CONSTRAINT)  $clocks

set_timing_derate -early [expr 1 - [expr $::env(TIME_DERATING_CONSTRAINT) / 100]]
set_timing_derate -late  [expr 1 + [expr $::env(TIME_DERATING_CONSTRAINT) / 100]]

if { [info exists ::env(OPENLANE_SDC_IDEAL_CLOCKS)] && $::env(OPENLANE_SDC_IDEAL_CLOCKS) } {
    unset_propagated_clock [all_clocks]
} else {
    set_propagated_clock [all_clocks]
}
