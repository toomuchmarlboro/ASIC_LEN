#!/usr/bin/env bash
# Full-chip signoff one step at a time, resumed from a finished GDS.
#
# Why serial: on one decimator macro alone KLayout DRC peaked at 17 GB and
# Magic extraction at 11 GB (run decim8l30f), and on chip24g Magic.WriteLEF
# reached 32 GB. Run side by side (signoff_parallel.sh) the two would exceed
# the server's 46 GB. Order: XOR, then LVS (extraction, Netgen, the checkers),
# then KLayout DRC.
#
# Usage, inside the OpenLane shell (olrun), from the repo root:
#   bash chip24/signoff_serial.sh <tag> <state_out.json after the GDS>
# Writes chip24/runs/<tag>_{xor,lvs,drc}.log, each ending in "exit N".
TAG="$1"; STATE="$2"; RUNS="$(pwd)/chip24/runs"
run() {  # name, then chip_flow.py arguments
    local name="$1"; shift
    python3 chip24/chip_flow.py chip24/config.json "${TAG}_$name" "$@" > "$RUNS/${TAG}_$name.log" 2>&1
    echo "exit $?" >> "$RUNS/${TAG}_$name.log"
}
run xor --from KLayout.XOR --to Checker.XOR --with-initial-state "$STATE"
XSTATE="$(ls -d "$RUNS/${TAG}_xor"/*-checker-xor)/state_out.json"
[ -f "$XSTATE" ] || { echo "no XOR state"; exit 1; }
run lvs --from Magic.SpiceExtraction --with-initial-state "$XSTATE"
run drc --from KLayout.DRC --to Checker.KLayoutDRC --with-initial-state "$XSTATE"
