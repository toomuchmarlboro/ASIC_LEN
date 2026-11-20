#!/bin/bash
# Are all Magic DRC errors of a pad-ring chip run SkyWater's own? The flow
# does this itself in UATR.MagicDRC (chip/chip_flow.py); this script repeats
# it by hand for any run.
#
#   olrun "cd <repo> && bash chip/check_pad_drc.sh runs/<tag>"     (from chip/)
#
# 1. The run's GDSII with everything but the I/O ring removed
#    (chip/ring_only.py): the SkyWater cells exactly as placed and abutted.
# 2. Magic DRC of that, the same way the run checked the chip
#    (chip/magic_drc.tcl: I/O cells as the PDK's abstract views by default,
#    PAD_VIEW=mag for the full views).
# 3. chip/pad_drc_check.py: every error in the run's report must also be in
#    the ring-only report, same rule, same place. Exit status 0 only then.
# Output in <run>/pad_drc_check/. notes/padring.md.
set -euo pipefail

run=$(cd "$1" && pwd)
here=$(cd "$(dirname "$0")" && pwd)
out=$run/pad_drc_check
mkdir -p "$out/reports"

pdk_root=$(python3 -c "import json,sys; c=json.load(open(sys.argv[1])); print(c['PDK_ROOT'])" "$run/resolved.json")
pdk=$(python3 -c "import json,sys; c=json.load(open(sys.argv[1])); print(c['PDK'])" "$run/resolved.json")
chip_rpt=$(ls "$run"/*-uatr-magicdrc/reports/drc_violations.magic.rpt)

# The run's GDSII: its stream-out step, or final/ for a run resumed after it.
gds=$(ls "$run"/*-magic-streamout/chip_top.gds 2>/dev/null | tail -1 || true)
[ -n "$gds" ] || gds=$run/final/gds/chip_top.gds
python3 "$here/ring_only.py" "$gds" "$out/ring_only.gds"

CURRENT_GDS=$out/ring_only.gds DESIGN_NAME=chip_top STEP_DIR=$out MAGIC_DRC_USE_GDS=1 \
SCRIPTS_DIR=$(python3 -c "from openlane.common import get_script_dir; print(get_script_dir())") \
PDK_ROOT=$pdk_root PDK=$pdk \
    magic -dnull -noconsole -rcfile "$pdk_root/$pdk/libs.tech/magic/$pdk.magicrc" \
    "$here/magic_drc.tcl" > "$out/magic-drc.log" 2>&1

python3 "$here/pad_drc_check.py" "$chip_rpt" "$out/reports/drc_violations.magic.rpt" | tee "$out/result.txt"
