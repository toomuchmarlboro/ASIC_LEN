# Timing constraints for the full chip, top_system. See notes/integration.md
# (port list, clock domains, CDC inventory) and notes/decisions.md.
#
# OpenLane's fallback SDC constrains only the first entry of CLOCK_PORT, so a
# three-clock design needs this file. It follows that file's conventions (IO
# delay as a fraction of the period, driving cell, load, uncertainty,
# transition, derate) and differs in three ways: one clock per domain at its
# real period, the three declared asynchronous, and each port timed against
# the domain it belongs to.

# ---- clocks -----------------------------------------------------------------
# Three unrelated sources. rmii_ref_clk and clk_50m_board are both nominally
# 50 MHz but come from separate oscillators, so they are not one domain.
create_clock -name clk_audio -period 40.690 [get_ports clk_24m576]     ;# 24.576 MHz
create_clock -name clk_rmii  -period 20.000 [get_ports rmii_ref_clk]   ;# 50 MHz, PHY
create_clock -name clk_board -period 20.000 [get_ports clk_50m_board]  ;# 50 MHz, board

# Every crossing between them is synchronised in the RTL (the Gray-pointer FIFO,
# the packet_ready toggle, two-flop status and reset synchronisers), so no path
# between domains is a timing path. notes/integration.md, CDC inventory.
# Second filing (2026-11-10): the ring oscillator in u_clkmon (src/clk_monitor.v,
# notes/clkmon.md) is a fourth, on-chip clock. It is declared at the last delay
# cell's output with its nominal tt period (about 40 MHz). The ring is a
# combinational loop; its NAND's B -> Y arc is disabled so STA breaks the loop
# in one known place. Its only crossings are the monitor's two-flop
# synchronisers, so it is asynchronous to the other three.
set rosc_pin [get_pins -quiet {*ring_dly?23?.u_dly/X}]
if { [llength $rosc_pin] == 0 } {
    puts "\[WARNING UATR\] ring oscillator output pin not found; clk_rosc not created"
    set_clock_groups -asynchronous \
        -group [get_clocks clk_audio] \
        -group [get_clocks clk_rmii] \
        -group [get_clocks clk_board]
} else {
    create_clock -name clk_rosc -period 25.000 $rosc_pin
    set_disable_timing -from B -to Y [get_cells -quiet {*ring_nand}]
    set_clock_groups -asynchronous \
        -group [get_clocks clk_audio] \
        -group [get_clocks clk_rmii] \
        -group [get_clocks clk_board] \
        -group [get_clocks clk_rosc]
}

set clocks [all_clocks]

# ---- design rules, as OpenLane's base SDC -------------------------------------
set_max_fanout $::env(MAX_FANOUT_CONSTRAINT) [current_design]
if { [info exists ::env(MAX_TRANSITION_CONSTRAINT)] } {
    set_max_transition $::env(MAX_TRANSITION_CONSTRAINT) [current_design]
}
if { [info exists ::env(MAX_CAPACITANCE_CONSTRAINT)] } {
    set_max_capacitance $::env(MAX_CAPACITANCE_CONSTRAINT) [current_design]
}

# ---- IO, per domain ---------------------------------------------------------
# Delay is IO_DELAY_CONSTRAINT percent of the owning clock's period, as in the
# base SDC.
proc io_delay {period} { return [expr $period * $::env(IO_DELAY_CONSTRAINT) / 100] }

set audio_in  [get_ports {sdata_in_A sdata_in_B sdata_in_C}]
set audio_out [get_ports {lrclk_out}]
set rmii_in   [get_ports {rmii_crs_dv rmii_rxd[*]}]
set rmii_out  [get_ports {rmii_tx_en rmii_txd[*] debug_led_rx debug_led_tx
                          i2c_scl_o i2c_scl_oe i2c_sda_o i2c_sda_oe
                          i2c2_scl_o i2c2_scl_oe i2c2_sda_o i2c2_sda_oe
                          eth_mdc eth_mdio_o eth_mdio_oe}]
set board_out [get_ports {adc_rst_n test_led en_15v en_48v phy_rst_n}]

set_input_delay  [io_delay 40.690] -clock clk_audio $audio_in
set_output_delay [io_delay 40.690] -clock clk_audio $audio_out
set_input_delay  [io_delay 20.000] -clock clk_rmii  $rmii_in
set_output_delay [io_delay 20.000] -clock clk_rmii  $rmii_out
set_output_delay [io_delay 20.000] -clock clk_board $board_out

# Asynchronous inputs. rst_n asserts asynchronously and is released through a
# two-flop synchroniser per domain (patch 0004), so recovery and removal are
# checked at those flops, not from the pin. The I2C pads are synchronised in the
# rmii domain (patch 0005), the second bus's the same way (patch 0010).
# eth_mdio_i is never read.
set async_in [get_ports {rst_n i2c_scl_i i2c_sda_i i2c2_scl_i i2c2_sda_i eth_mdio_i}]
set_false_path -from $async_in

# buffer_state is rst_n through combinational logic, pin to pin, with no clock.
# bclk_out is clk_24m576 passed to the ADCs: a clock leaving the chip, not data.
set_false_path -to [get_ports {buffer_state bclk_out}]

# The clock monitor's outputs are static status levels, and clkmon_rosc_div is
# the ring divided by 256 for measurement: none is timed against a board clock.
set_false_path -to [get_ports {clkmon_audio_ok clkmon_rmii_ok clkmon_board_ok clkmon_rosc_div}]

# ---- electrical, as OpenLane's base SDC ---------------------------------------
set clk_ports [get_ports {clk_24m576 rmii_ref_clk clk_50m_board}]
set data_in   [concat $audio_in $rmii_in $async_in]

if { ![info exists ::env(SYNTH_CLK_DRIVING_CELL)] } {
    set ::env(SYNTH_CLK_DRIVING_CELL) $::env(SYNTH_DRIVING_CELL)
}
set_driving_cell \
    -lib_cell [lindex [split $::env(SYNTH_DRIVING_CELL) "/"] 0] \
    -pin [lindex [split $::env(SYNTH_DRIVING_CELL) "/"] 1] \
    $data_in
set_driving_cell \
    -lib_cell [lindex [split $::env(SYNTH_CLK_DRIVING_CELL) "/"] 0] \
    -pin [lindex [split $::env(SYNTH_CLK_DRIVING_CELL) "/"] 1] \
    $clk_ports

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
