#!/usr/bin/env bash
# Gate-level check of the routed chip24 netlist with tb/tb_top24.v, tests 1-4.
# Needs iverilog on PATH (notes/environment.md, `tbrun`).
#
# Usage: NETLIST=<chip_top.nl.v> bash tb/run_chip24_gate.sh [work_dir]
#   NETLIST defaults to chip24/runs/chip24c/final/nl/chip_top.nl.v.
#
# Hierarchical: the chip netlist (pad ring, flat standard cells, clock tree,
# hold buffers) runs on the sky130 cell models, zero delay; the three
# decimator macros run on src/decimator.v, the RTL they were hardened from.
# Each macro's own netlist is checked separately (tb/run_decim8.sh with
# NETLIST=). Pads use tb/make_pad_sim.py models. The ring oscillator is
# driven as a 40 MHz clock (tb/chip24_sim_wrap.v), since a ring cannot
# oscillate without delays. Tests run in parallel, one log each. Test 1
# must also see the clock monitor flag all three clocks ok.

set -e
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(dirname "$HERE")"
NETLIST="${NETLIST:-$ROOT/chip24/runs/chip24c/final/nl/chip_top.nl.v}"
WORKDIR="${1:-$ROOT/.sim/chip24_gate}"

mkdir -p "$WORKDIR"; cd "$WORKDIR"
set -- "$HOME"/.volare/volare/sky130/versions/*
LIB="${PDK_ROOT:-$1}/sky130A/libs.ref/sky130_fd_sc_hd/verilog"
python3 "$HERE/make_pad_sim.py" "$ROOT/chip24/pad_cells.v" pad_sim.v
iverilog -g2012 -DFUNCTIONAL -DUNIT_DELAY= -o t.vvp -s tb_top24 \
    "$HERE/tb_top24.v" "$HERE/chip24_sim_wrap.v" "$NETLIST" pad_sim.v \
    "$ROOT/src/decimator.v" "$LIB/primitives.v" "$LIB/sky130_fd_sc_hd.v"

for t in 1 2 3 4; do vvp -n t.vvp +test=$t +us=${US:-6000} > test$t.log 2>&1 & done
wait
fail=0
grep clkmon test1.log; grep -q "ok = 111" test1.log || { echo "clock monitor never flagged all three clocks ok"; fail=1; }
for t in 1 2 3 4; do grep -v '\$finish' test$t.log | grep -v clkmon | tail -2; grep -q "TOP24 PASS" test$t.log || fail=1; done
[ $fail -eq 0 ] && echo "ALL CHIP24 GATE CASES PASS" || { echo "SOME CHIP24 GATE CASE FAILED"; exit 1; }
