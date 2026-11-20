#!/usr/bin/env bash
# src/decimator.v (polyphase delay lines) against the GHDL conversion it
# replaces, cycle for cycle (tb/tb_decim_poly.v). Needs ghdl and iverilog
# (`tbrun`). Usage: bash tb/run_decim_poly.sh [frames] [work_dir]
# NETLIST=<file.nl.v> simulates a gate-level decimator netlist instead.
set -e
NFR="${1:-3000}"
HERE="$(cd "$(dirname "$0")" && pwd)"; ROOT="$(dirname "$HERE")"
W="${2:-$ROOT/.sim/decim_poly}"
mkdir -p "$W"; cd "$W"
bash "$ROOT/synth/make_decimator.sh" 8 conv8.v >/dev/null 2>&1
sed 's/^module decimator$/module decimator_conv/' conv8.v > decimator_conv.v
if [ -n "$NETLIST" ]; then
    set -- "$HOME"/.volare/volare/sky130/versions/*
    LIB="${PDK_ROOT:-$1}/sky130A/libs.ref/sky130_fd_sc_hd/verilog"
    DUT="$NETLIST $LIB/primitives.v $LIB/sky130_fd_sc_hd.v"; DEFS="-DFUNCTIONAL -DUNIT_DELAY="
else
    DUT="$ROOT/src/decimator.v"; DEFS=""
fi
iverilog -g2005 $DEFS -P tb_decim_poly.NFR="$NFR" -o t.vvp -s tb_decim_poly \
    "$HERE/tb_decim_poly.v" $DUT decimator_conv.v
vvp -n t.vvp | grep -v -E '^VCD|^\$finish'
