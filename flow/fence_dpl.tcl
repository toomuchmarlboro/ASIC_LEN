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

# A tie cell whose output drives only pad cells (the static pins of the I/O
# ring), as pad_tie in flow/fences.py. It has no fenced neighbour, so the
# majority vote below would send it into glue by default: in runs chip24e and
# chip24f that put all 441 of them in the west column, 8.5 mm from the east
# pads, and their wires congested the gaps around the macros (342 routing
# violations). fences.py places them by their pads; left out here, they stay.
proc uatr_pad_tie {inst} {
    if { ![string match "*conb*" [[$inst getMaster] getName]] } { return 0 }
    set loads 0
    foreach it [$inst getITerms] {
        if { ![$it isOutputSignal] } { continue }
        set net [$it getNet]
        if { $net eq "NULL" } { continue }
        foreach o [$net getITerms] {
            set oi [$o getInst]
            if { [$oi getName] eq [$inst getName] } { continue }
            if { ![[$oi getMaster] isPad] } { return 0 }
            incr loads
        }
    }
    return [expr { $loads > 0 }]
}

# Internal clock-tree buffers: a CTS buffer on a clock net (clknet_*, or
# a wire buffer that repair_clock_nets put on one) that drives only other
# buffers, not flops. They go to the fence nearest to where CTS put them
# and stay there (clamped inside), instead of following the majority fence
# of their neighbours below. Through that vote whole subtrees followed one
# another into one corner and a branch with a few far sinks dragged its
# parents along: in run chip24r the clk_board tree crossed the die twice
# (west, east, west: 2 x 6 mm at level 1, 1.26 pF each), 4 ns of skew and
# -4.2 ns hold at the typical corner. Buffers that drive flops still take
# their flops' fence (and uatr_pull_leaves).
proc uatr_is_buffer {inst} {
    return [regexp {__(clkbuf|buf|clkinv|inv|clkdlybuf|dlygate|dlymetal)} [[$inst getMaster] getName]]
}

proc uatr_tree_internal {inst} {
    if { [string match "clkbuf_leaf_*" [$inst getName]] } { return 0 }
    if { ![uatr_is_buffer $inst] } { return 0 }
    set on_clk 0
    set outs 0
    foreach it [$inst getITerms] {
        set net [$it getNet]
        if { $net eq "NULL" || [$net getSigType] in {POWER GROUND} } { continue }
        if { [string match "clknet_*" [$net getName]] } { set on_clk 1 }
        if { ![$it isOutputSignal] } { continue }
        foreach o [$net getITerms] {
            if { [$o isOutputSignal] } { continue }
            set oi [$o getInst]
            if { [string match "clkload*" [$oi getName]] } { continue }
            if { ![uatr_is_buffer $oi] } { return 0 }
            incr outs
        }
    }
    return [expr { $on_clk && $outs > 0 }]
}

# The resizer's long-wire buffers (wire*, max_length*) likewise: repair_design
# spaces them along the wire, and the vote pulled each one back to the fence
# at one end of it. In run chip24r a reset wire from the west column to the
# east band (5.4 mm) was left on one buf_1 (wire11010, 1.09 pF, 20 ns slew,
# recovery -7.0 ns at the slow corner); runs chip24p and chip24r had over
# 9000 slew violations at that corner.
proc uatr_by_position {inst} {
    if { [regexp {^(wire|max_length)[0-9]+$} [$inst getName]] } { return 1 }
    return [uatr_tree_internal $inst]
}

proc uatr_nearest_fence {inst groups} {
    set ib [$inst getBBox]
    set w [expr { [$ib xMax] - [$ib xMin] }]
    set h [expr { [$ib yMax] - [$ib yMin] }]
    set cx [expr { ([$ib xMin] + [$ib xMax]) / 2 }]
    set cy [expr { ([$ib yMin] + [$ib yMax]) / 2 }]
    set best ""
    set bd -1
    foreach g $groups {
        foreach box [[$g getRegion] getBoundaries] {
            set dx [expr { max(0, max([$box xMin] - $cx, $cx - [$box xMax])) }]
            set dy [expr { max(0, max([$box yMin] - $cy, $cy - [$box yMax])) }]
            set d [expr { $dx + $dy }]
            if { $bd < 0 || $d < $bd } { set bd $d; set best $g; set bb $box }
        }
    }
    if { $best eq "" } { return }
    $best addInst $inst
    if { $bd > 0 } {
        set x [expr { max([$bb xMin], min([$ib xMin], [$bb xMax] - $w)) }]
        set y [expr { max([$bb yMin], min([$ib yMin], [$bb yMax] - $h)) }]
        $inst setLocation $x $y
    }
}

proc uatr_assign_ungrouped {} {
    set block [ord::get_db_block]
    set glue "NULL"
    set any 0
    set fences {}
    foreach g [$block getGroups] {
        set name [$g getName]
        if { [string match "uatr_*" $name] } {
            set any 1
            if { [$g getRegion] ne "NULL" } { lappend fences $g }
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
    set ties 0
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
        if { [uatr_pad_tie $inst] } { incr ties; continue }
        lappend todo $inst
    }
    set total [llength $todo]

    set left {}
    set trunk 0
    foreach inst $todo {
        if { [uatr_by_position $inst] } {
            uatr_nearest_fence $inst $fences
            incr trunk
        } else {
            lappend left $inst
        }
    }
    set todo $left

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
    puts "\[INFO UATR\] fenced $total new cells, $trunk of them (clock-tree and long-wire buffers) by position, [llength $todo] by default into glue; $ports port cells and $ties pad tie cells left unfenced"
}

# A clock-tree leaf buffer goes to the centre of the flops it clocks. CTS
# left some of them far from their sinks: in runs chip24p and chip24q, 25
# leaf nets were over 0.6 mm long and one 2.2 mm, mostly leaves of u_fifo's
# flops parked at the fence's south-west corner. Such a net carries 0.7 pF,
# the flops see a 3.9 ns clock slew, and the capture clock is late by up to
# 2 ns: hold failed by 2.5 ns (chip24q, after global routing). Moved here,
# before legalisation, in every step that legalises: the leaf's wire is short
# and the one wire from its parent gets the resizer's buffering instead.
proc uatr_pull_leaves {} {
    set block [ord::get_db_block]
    set moved 0
    foreach inst [$block getInsts] {
        if { ![string match "clkbuf_leaf_*" [$inst getName]] } { continue }
        if { [$inst getPlacementStatus] in {FIXED COVER LOCKED} } { continue }
        set n 0
        set sx 0
        set sy 0
        set loads {}
        foreach it [$inst getITerms] {
            if { ![$it isOutputSignal] } { continue }
            set net [$it getNet]
            if { $net eq "NULL" } { continue }
            foreach o [$net getITerms] {
                if { [$o isOutputSignal] } { continue }
                # CTS's dummy loads follow the leaf rather than steer it
                if { [string match "clkload*" [[$o getInst] getName]] } {
                    lappend loads [$o getInst]
                    continue
                }
                set b [[$o getInst] getBBox]
                set sx [expr { $sx + ([$b xMin] + [$b xMax]) / 2 }]
                set sy [expr { $sy + ([$b yMin] + [$b yMax]) / 2 }]
                incr n
            }
        }
        if { $n == 0 } { continue }
        set cx [expr { $sx / $n }]
        set cy [expr { $sy / $n }]
        set ib [$inst getBBox]
        set w [expr { [$ib xMax] - [$ib xMin] }]
        set h [expr { [$ib yMax] - [$ib yMin] }]
        set dx [expr { abs(([$ib xMin] + $w / 2) - $cx) + abs(([$ib yMin] + $h / 2) - $cy) }]
        # 50 um in database units (1000 per um)
        if { $dx < 50000 } { continue }
        set x [expr { int($cx - $w / 2) }]
        set y [expr { int($cy - $h / 2) }]
        set g [$inst getGroup]
        if { $g ne "NULL" && [$g getRegion] ne "NULL" } {
            foreach box [[$g getRegion] getBoundaries] {
                set x [expr { max([$box xMin], min($x, [$box xMax] - $w)) }]
                set y [expr { max([$box yMin], min($y, [$box yMax] - $h)) }]
            }
        }
        $inst setLocation $x $y
        foreach l $loads { $l setLocation $x $y }
        incr moved
    }
    puts "\[INFO UATR\] moved $moved clock leaf buffers to their flops"
}

# A clock-tree or long-wire buffer whose wire is now long gets a stronger
# cell: at least x8 above 400 um (CTS_CLK_MAX_WIRE_LENGTH), x16 above 1 mm.
# CTS and repair_design size each repeater for its own segment of a wire,
# laid straight between its ends; where that line crosses a decimator macro,
# uatr_nearest_fence puts the repeaters at the macro's edges, and the one
# left before the gap drives the whole crossing. In run chip24s clk_rmii's
# trunk to the west column crossed u_decim_a on one clkbuf_2 (wire1146,
# 2.0 mm, 0.52 pF, 4.2 ns slew at the slow corner) and came back on one
# clkbuf_4 (wire1165, 1.9 mm): that branch's clock came 2.8 ns late at the
# typical corner after routing, and hold failed by 0.79 ns (51 paths).
# Hold-fixing delay cells keep their size.
proc uatr_upsize_long {} {
    set db [ord::get_db]
    set block [ord::get_db_block]
    set n8 0
    set n16 0
    foreach inst [$block getInsts] {
        if { ![regexp {^(clkbuf_|wire|max_length|fanout)} [$inst getName]] } { continue }
        if { ![regexp {^sky130_fd_sc_hd__(clkbuf|buf)_([0-9]+)$} [[$inst getMaster] getName] -> fam size] } { continue }
        if { [$inst getPlacementStatus] in {FIXED COVER LOCKED} } { continue }
        set ib [$inst getBBox]
        set x0 [expr { ([$ib xMin] + [$ib xMax]) / 2 }]
        set y0 [expr { ([$ib yMin] + [$ib yMax]) / 2 }]
        set x1 $x0
        set y1 $y0
        foreach it [$inst getITerms] {
            if { ![$it isOutputSignal] } { continue }
            set net [$it getNet]
            if { $net eq "NULL" } { continue }
            foreach o [$net getITerms] {
                set b [[$o getInst] getBBox]
                set cx [expr { ([$b xMin] + [$b xMax]) / 2 }]
                set cy [expr { ([$b yMin] + [$b yMax]) / 2 }]
                set x0 [expr { min($x0, $cx) }]
                set x1 [expr { max($x1, $cx) }]
                set y0 [expr { min($y0, $cy) }]
                set y1 [expr { max($y1, $cy) }]
            }
        }
        # half-perimeter, database units (1000 per um)
        set hpwl [expr { ($x1 - $x0) + ($y1 - $y0) }]
        if { $hpwl > 1000000 } {
            set want 16
        } elseif { $hpwl > 400000 } {
            set want 8
        } else {
            continue
        }
        if { $size >= $want } { continue }
        set m [$db findMaster sky130_fd_sc_hd__${fam}_${want}]
        if { $m eq "NULL" } { continue }
        $inst swapMaster $m
        if { $want == 16 } { incr n16 } else { incr n8 }
    }
    puts "\[INFO UATR\] upsized $n8 long-wire buffers to x8 and $n16 to x16"
}

uatr_assign_ungrouped
uatr_pull_leaves
uatr_upsize_long
source $::env(_UATR_OPENLANE_SCRIPTS)/openroad/common/dpl.tcl
