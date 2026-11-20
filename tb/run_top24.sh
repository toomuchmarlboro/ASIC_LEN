#!/usr/bin/env bash
# Full-chip check of the 24-channel build on src/*.v. See tb/tb_top24.v and
# notes/channels24.md. Needs iverilog on PATH (notes/environment.md, `tbrun`).
#
# Usage: bash tb/run_top24.sh [--i2c] [work_dir]
#   default  tests 1-4, 3 ms each: Ethernet framing and the channel map
#   --i2c    also test 5, 400 ms of chip time (about 40 minutes): boot of
#            parts 1-4 on the first I2C bus and 5-6 on the second
#   NETLIST=<file.nl.v>  run on a post-route netlist (e.g.
#            runs/<tag>/final/nl/top_system.nl.v) with the sky130 cell models,
#            zero delay, instead of src/*.v

set -e
I2C=0
if [ "$1" = "--i2c" ]; then I2C=1; shift; fi
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(dirname "$HERE")"
WORKDIR="${1:-$ROOT/.sim/top24}"

mkdir -p "$WORKDIR"; cd "$WORKDIR"
if [ -n "$NETLIST" ]; then
    set -- "$HOME"/.volare/volare/sky130/versions/*
    LIB="${PDK_ROOT:-$1}/sky130A/libs.ref/sky130_fd_sc_hd/verilog"
    iverilog -g2012 -DFUNCTIONAL -DUNIT_DELAY= -o t.vvp -s tb_top24 "$HERE/tb_top24.v" \
        "$NETLIST" "$LIB/primitives.v" "$LIB/sky130_fd_sc_hd.v"
else
    # CLKMON_BEHAVIOURAL: delay-based ring in src/clk_monitor.v (no cell models)
    iverilog -g2005 -DCLKMON_BEHAVIOURAL -o t.vvp -s tb_top24 "$HERE/tb_top24.v" "$ROOT"/src/*.v
fi

fail=0
run() { out="$(vvp -n t.vvp "$@")"; echo "$out" | grep -v '\$finish'; echo "$out" | grep -q "TOP24 PASS" || fail=1; }
# 6 ms: decimated packets come at 3000/s (8 audio frames each at 24 kHz)
for t in 1 2 3 4; do run +test=$t +us=${US:-6000}; done
[ $I2C -eq 1 ] && run +test=5 +us=400000

[ $fail -eq 0 ] && echo "ALL TOP24 CASES PASS" || { echo "SOME TOP24 CASE FAILED"; exit 1; }
