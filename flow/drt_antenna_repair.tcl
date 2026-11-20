# Antenna repair AFTER detailed routing. Run by the UATR.PostDRTAntennaRepair
# step in flow/uatr_flow.py; see notes/runs.md, full5.
#
# OpenLane 2.3.10 repairs antennas only on the global route. The violations
# that fail signoff are measured on the detailed route, which comes out longer
# (full3: 2 nets after the global repair, 20 after detailed routing). This is
# the loop OpenROAD-flow-scripts runs at the end of its detail_route stage:
# check on the routed wires, insert diodes where they fail, reroute
# incrementally, repeat.

source $::env(SCRIPTS_DIR)/openroad/common/io.tcl
read_current_odb

set_thread_count $::env(DRT_THREADS)

set min_layer $::env(RT_MIN_LAYER)
if { [info exists ::env(DRT_MIN_LAYER)] } { set min_layer $::env(DRT_MIN_LAYER) }
set max_layer $::env(RT_MAX_LAYER)
if { [info exists ::env(DRT_MAX_LAYER)] } { set max_layer $::env(DRT_MAX_LAYER) }

# The incremental global reroute inside repair_antennas tries to clear any
# remaining global-routing overflow before it returns. On a design routed with
# GRT_ALLOW_CONGESTION (decim8l30b) that loop ran single-threaded for 5 h
# without progress (gdb: GlobalRouter::updateDirtyRoutes -> getCongestionNets).
# Detailed routing, not the global route, decides the real wires here, so let
# the incremental reroute keep its overflow. No effect on a design without it.
grt::set_allow_congestion 1

set diode [lindex [split $::env(DIODE_CELL) "/"] 0]
set max_passes $::env(UATR_DRT_ANTENNA_PASSES)

for { set pass 1 } { $pass <= $max_passes } { incr pass } {
    set bad [check_antennas]
    puts "\[INFO UATR\] post-DRT antenna check before pass $pass: $bad violating nets"
    if { $bad == 0 } { break }
    repair_antennas $diode -iterations 1 -ratio_margin $::env(UATR_DRT_ANTENNA_MARGIN)
    detailed_route \
        -bottom_routing_layer $min_layer \
        -top_routing_layer $max_layer \
        -output_drc $::env(STEP_DIR)/$::env(DESIGN_NAME).pass$pass.drc \
        -droute_end_iter $::env(DRT_OPT_ITERS) \
        -or_seed 42 \
        -verbose 1
}
puts "\[INFO UATR\] post-DRT antenna check after repair: [check_antennas] violating nets"

write_views
