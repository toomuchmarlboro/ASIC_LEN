#!/usr/bin/env bash
# Full-chip DRC and LVS side by side instead of one after another (owner's
# decision, 2026-11-12). Waits for a chip run to reach UATR.MagicDRC, stops it
# there, and resumes two runs from the state after the XOR check:
#   <tag>_drc  KLayout.DRC .. Checker.KLayoutDRC
#   <tag>_lvs  Magic.SpiceExtraction .. end (LVS, then the timing checkers)
# Magic DRC is not run on the full chip (RUN_MAGIC_DRC false): the three
# decimator macros are Magic-DRC clean in their own run (decim8l30f), and
# KLayout DRC covers the whole chip.
#
# Usage, inside the OpenLane shell (olrun), from the repo root:
#   bash chip24/signoff_parallel.sh <tag>
set -e
TAG="$1"; R="$(pwd)"; RUNS="$R/chip24/runs"
until ls -d "$RUNS/$TAG"/*-uatr-magicdrc >/dev/null 2>&1; do
    grep -qa '^exit' "$RUNS/$TAG.log" 2>/dev/null && { echo "$TAG exited before DRC"; exit 1; }
    sleep 30
done
pkill -f "[c]hip_flow.py chip24/config.json $TAG --from" || true
sleep 5
pkill -f "[r]uns/$TAG/[0-9]*-uatr-magicdrc" || true
STATE="$(ls -d "$RUNS/$TAG"/*-checker-xor)/state_out.json"
echo "$(date) stopped $TAG at UATR.MagicDRC; resuming from $STATE"
python3 chip24/chip_flow.py chip24/config.json "${TAG}_drc" --from KLayout.DRC --to Checker.KLayoutDRC \
    --with-initial-state "$STATE" > "$RUNS/${TAG}_drc.log" 2>&1 &
python3 chip24/chip_flow.py chip24/config.json "${TAG}_lvs" --from Magic.SpiceExtraction \
    --with-initial-state "$STATE" > "$RUNS/${TAG}_lvs.log" 2>&1 &
wait %1 && s=0 || s=$?; echo "exit $s" >> "$RUNS/${TAG}_drc.log"
wait %2 && s=0 || s=$?; echo "exit $s" >> "$RUNS/${TAG}_lvs.log"
