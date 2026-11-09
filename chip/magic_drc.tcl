# Magic DRC of the pad-ring chip: OpenLane's own Magic DRC script
# (scripts/magic/drc.tcl), with the I/O cells taken from the PDK's Magic
# views instead of re-read from SkyWater's GDS.
#
# Why not the GDS: SkyWater's I/O GDS keeps parts of each transistor in
# separate sub-cells. Read from that GDS, Magic checks the pieces out of
# context and reports errors that are not in the cells: 50 571 for one
# gpiov2_pad_wrapped against 3 910 for the PDK's Magic view of the same cell,
# 30 904 against 34 for vddio_hvc_clamped_pad (notes/padring.md).
#
# Which view, PAD_VIEW:
#   maglef (default)  the PDK's abstract views: outline, pins, blockages. This
#                     checks everything we drew, also against the cells' pins
#                     and blockages, and not the cells' insides, which are
#                     SkyWater's and checked on the full GDSII by KLayout's
#                     manufacturing deck (KLayout.DRC).
#   mag               the PDK's full Magic views, to measure what Magic
#                     reports inside SkyWater's cells as shipped.
#
# With "gds noduplicates", Magic keeps a cell already in memory and ignores
# the GDS copy, so the I/O cells come from the PDK views and everything else
# (core, routing, power grid, pad straps) from our GDSII.
#
# Used by UATR.MagicDRC (chip/chip_flow.py). Needs the environment OpenLane's
# Magic.DRC step sets (CURRENT_GDS, DESIGN_NAME, STEP_DIR, MAGIC_DRC_USE_GDS,
# SCRIPTS_DIR, PDK_ROOT, PDK).

set placement [file join [file dirname [info script]] placement.json]
set f [open $placement]
set cells [lsort -unique [regexp -all -inline {sky130_ef_io__[A-Za-z0-9_]+} [read $f]]]
close $f
set view [expr {[info exists ::env(PAD_VIEW)] ? $::env(PAD_VIEW) : "maglef"}]
set viewdir $::env(PDK_ROOT)/$::env(PDK)/libs.ref/sky130_fd_io/$view
foreach cell $cells {
    load $viewdir/$cell
    select top cell
    # Load the whole hierarchy from the PDK views now: a sub-cell left as an
    # unloaded placeholder would be skipped as a duplicate by the GDS read
    # below and end up undefined (run dev10).
    expand
    # A cell whose view is missing is created empty, and would pass DRC by
    # being empty; stop instead.
    set b [box values]
    if { [lindex $b 2] <= [lindex $b 0] || [lindex $b 3] <= [lindex $b 1] } {
        puts stderr "\[ERROR UATR\] no Magic view found for $cell"
        exit 1
    }
}
puts stdout "\[INFO UATR\] [llength $cells] I/O cell types loaded from $viewdir"
gds noduplicates true

source $::env(SCRIPTS_DIR)/magic/drc.tcl
