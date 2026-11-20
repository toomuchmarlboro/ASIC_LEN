#!/usr/bin/env bash
# V4 of rtl_change_review.md. Needs iverilog (`tbrun`).
# Usage: bash tb/run_clk_monitor.sh [rtl|gate] [work_dir]
#   rtl   behavioural ring (CLKMON_BEHAVIOURAL), 40 MHz
#   gate  the real cell ring with the sky130 cell models, unit delay
set -e
MODE="${1:-rtl}"
HERE="$(cd "$(dirname "$0")" && pwd)"; ROOT="$(dirname "$HERE")"
W="${2:-$ROOT/.sim/clkmon_$MODE}"; mkdir -p "$W"; cd "$W"
if [ "$MODE" = gate ]; then
    set -- "$HOME"/.volare/volare/sky130/versions/*
    LIB="${PDK_ROOT:-$1}/sky130A/libs.ref/sky130_fd_sc_hd/verilog"
    iverilog -g2012 -DFUNCTIONAL -DUNIT_DELAY=#1 -o t.vvp -s tb_clk_monitor \
        "$HERE/tb_clk_monitor.v" "$ROOT/src/clk_monitor.v" "$LIB/primitives.v" "$LIB/sky130_fd_sc_hd.v"
else
    iverilog -g2012 -DCLKMON_BEHAVIOURAL -o t.vvp -s tb_clk_monitor \
        "$HERE/tb_clk_monitor.v" "$ROOT/src/clk_monitor.v"
fi
vvp -n t.vvp | grep -v -E '^VCD'
