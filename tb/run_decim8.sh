#!/usr/bin/env bash
# V1/V2 of rtl_change_review.md: 8-channel src/decimator.v against a
# 16-channel conversion with the same gain fix, an integer model, and the
# Python reference vectors. Needs ghdl, iverilog and python3 (`tbrun`). Usage: bash tb/run_decim8.sh [vec|rand] [frames] [work_dir]
# NETLIST=<file.nl.v> simulates a post-route decimator netlist instead of src/decimator.v.
set -e
MODE="${1:-vec}"; NFR="${2:-400}"
HERE="$(cd "$(dirname "$0")" && pwd)"; ROOT="$(dirname "$HERE")"
W="${3:-$ROOT/.sim/decim8_$MODE}"
VEC="${DECIM_VECTORS:-$HOME/UATR_TDM/sim/decim_ref_vectors.txt}"
mkdir -p "$W"; cd "$W"
bash "$ROOT/synth/make_decimator.sh" 16 ref16.v >/dev/null 2>&1
sed 's/^module decimator$/module decimator16/' ref16.v > decimator16.v
python3 "$HERE/decim8_check.py" gen "$VEC" "$MODE" "$NFR" stim.hex
if [ -n "$NETLIST" ]; then
    # NETLIST=<decimator.nl.v>: the hardened macro's gate-level netlist with the
    # sky130 cell models, zero delay, in place of src/decimator.v
    set -- "$HOME"/.volare/volare/sky130/versions/*
    LIB="${PDK_ROOT:-$1}/sky130A/libs.ref/sky130_fd_sc_hd/verilog"
    PRIM="$LIB/primitives.v"
    if [ "${ZERO_INIT:-0}" = 1 ]; then
        # ZERO_INIT=1: every plain flop (udp_dff$P) starts at 0, as the RTL's
        # initial values do, so the netlist is compared from the first output.
        # Without it, the delay lines (no reset) give X until flushed.
        awk '/^primitive sky130_fd_sc_hd__udp_dff\$P \(/{p=1} p && /reg Q;/{print; print "    initial Q = 1'"'"'b0;"; p=0; next} {print}' \
            "$LIB/primitives.v" > primitives_zero.v
        PRIM=primitives_zero.v
    fi
    DUT="$NETLIST $PRIM $LIB/sky130_fd_sc_hd.v"; DEFS="-DFUNCTIONAL -DUNIT_DELAY="
else
    DUT="$ROOT/src/decimator.v"; DEFS=""
fi
iverilog -g2012 $DEFS -P tb_decim8.NFR="$NFR" -o t.vvp -s tb_decim8 "$HERE/tb_decim8.v" $DUT decimator16.v
vvp -n t.vvp | grep -v -E '^VCD|^\$finish'
python3 "$HERE/decim8_check.py" check "$VEC" "$MODE" out.log
