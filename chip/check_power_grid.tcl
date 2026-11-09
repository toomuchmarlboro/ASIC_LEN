# OpenROAD's power-grid connectivity check, again, once the pad straps are in
# (UATR.PowerGridCheck in chip/chip_flow.py). OpenLane runs this check inside
# OpenROAD.GeneratePDN, before UATR.PadPowerStraps has tied the power pads'
# core-supply tabs to the core ring, so its count describes an unfinished
# grid. Same check, same report files, as scripts/openroad/pdn.tcl.

source $::env(SCRIPTS_DIR)/openroad/common/io.tcl
read_current_odb

foreach net "$::env(VDD_NETS) $::env(GND_NETS)" {
    set report_file $::env(STEP_DIR)/$net-grid-errors.rpt
    # As pdn.tcl: check_power_grid writes nothing if it finds no nodes at
    # all, so start from a report that counts as a failure.
    set f [open $report_file "w"]
    puts $f "violation type: no nodes"
    puts $f "  srcs: "
    puts $f "  - N/A"
    close $f
    if { [catch {check_power_grid -net $net -error_file $report_file} err] } {
        puts stderr "\[WARNING\] Grid check for $net failed: $err"
    }
}
