# Stand-in for OpenLane's openroad/common/dpl.tcl when fences are on
# (UATR_FENCES, flow/uatr_flow.py). Every OpenLane step that legalises cells
# sources that file; this one first puts each cell that is in no fence into
# the fence of the cells it connects to, then runs the original.
#
# Why: the resizer and CTS insert buffers without a group, and the detailed
# placer keeps ungrouped cells out of every fence, so a buffer inside a block
# would be pushed to the block's edge. See notes/fences.md.

# A new cell that lies outside its fence goes to the centre of the cells it
# connects to in that fence (clamped inside), not to the fence's nearest edge:
# left to the legaliser, buffers created next to a pin in a neighbouring
# block all pile up in the same corner, which congested routing (full9).
proc uatr_pull_inside {inst group cx cy} {
    set ib [$inst getBBox]
    set w [expr { [$ib xMax] - [$ib xMin] }]
    set h [expr { [$ib yMax] - [$ib yMin] }]
    set inside 0
    set fb ""
    foreach box [[$group getRegion] getBoundaries] {
        set fb $box
        if { [$ib xMin] >= [$box xMin] && [$ib xMax] <= [$box xMax] &&
             [$ib yMin] >= [$box yMin] && [$ib yMax] <= [$box yMax] } {
            set inside 1
        }
    }
    if { $inside || $fb eq "" } { return }
    set x [expr { int($cx - $w / 2) }]
    set y [expr { int($cy - $h / 2) }]
    set x [expr { max([$fb xMin], min($x, [$fb xMax] - $w)) }]
    set y [expr { max([$fb yMin], min($y, [$fb yMax] - $h)) }]
    $inst setLocation $x $y
}

proc uatr_assign_ungrouped {} {
    set block [ord::get_db_block]
    set glue "NULL"
    set any 0
    foreach g [$block getGroups] {
        set name [$g getName]
        if { [string match "uatr_*" $name] } {
            set any 1
            if { $name eq "uatr_glue" } { set glue $g }
        }
    }
    if { !$any } { return }

    # Cells on a net with a top-level pin (the resizer's input and output
    # port buffers) stay out of every fence, next to their pin where the
    # resizer put them. Fenced, an output buffer was pulled into its
    # driver's fence, over 1 mm from the pin it drives (bclk_out, run
    # chip5: 3 ns slew at the pin).
    set todo {}
    set ports 0
    foreach inst [$block getInsts] {
        if { [$inst getGroup] ne "NULL" } { continue }
        if { [[$inst getMaster] getType] ne "CORE" } { continue }
        if { [$inst getPlacementStatus] in {FIXED COVER LOCKED} } { continue }
        set on_port 0
        foreach it [$inst getITerms] {
            set net [$it getNet]
            if { $net eq "NULL" || [$net getSigType] in {POWER GROUND} } { continue }
            if { [llength [$net getBTerms]] > 0 } { set on_port 1 }
        }
        if { $on_port } { incr ports; continue }
        lappend todo $inst
    }
    set total [llength $todo]

    # Majority fence of the connected cells; repeat so chains of new buffers
    # take the fence of the cells at their ends.
    set changed 1
    while { $changed && [llength $todo] } {
        set changed 0
        set left {}
        foreach inst $todo {
            array unset votes
            array unset sx
            array unset sy
            foreach it [$inst getITerms] {
                set net [$it getNet]
                if { $net eq "NULL" } { continue }
                if { [$net getSigType] in {POWER GROUND} } { continue }
                foreach o [$net getITerms] {
                    set oi [$o getInst]
                    if { $oi eq $inst } { continue }
                    set g [$oi getGroup]
                    if { $g ne "NULL" } {
                        incr votes($g)
                        set b [$oi getBBox]
                        set sx($g) [expr { [info exists sx($g)] ? $sx($g) : 0 } + ([$b xMin] + [$b xMax]) / 2]
                        set sy($g) [expr { [info exists sy($g)] ? $sy($g) : 0 } + ([$b yMin] + [$b yMax]) / 2]
                    }
                }
            }
            set best ""
            set n 0
            foreach {g c} [array get votes] {
                if { $c > $n } { set best $g; set n $c }
            }
            if { $best eq "" } {
                lappend left $inst
            } else {
                $best addInst $inst
                uatr_pull_inside $inst $best [expr { $sx($best) / $n }] [expr { $sy($best) / $n }]
                set changed 1
            }
        }
        set todo $left
    }
    foreach inst $todo {
        if { $glue ne "NULL" } { $glue addInst $inst }
    }
    puts "\[INFO UATR\] fenced $total new cells, [llength $todo] of them by default into glue; $ports port cells left unfenced"
}

uatr_assign_ungrouped
source $::env(_UATR_OPENLANE_SCRIPTS)/openroad/common/dpl.tcl
