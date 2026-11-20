#!/usr/bin/env bash
# Second filing (notes/decim24.md): produce a decimator netlist from
# legacy/rtl/decimator.vhd with the two ASIC changes applied to a COPY in a
# work directory. legacy/rtl is never modified.
#
#   1. channel count CH (16 in the source) and the widths and slice offsets
#      that follow from it (data_in, data_out, in_reg, out_reg);
#   2. SH = C_COEF_BITS instead of C_COEF_BITS - 1: the coefficients are scaled
#      so that 0.5 is full scale (about 2^20), so a 19-bit shift gives a gain
#      of 2 per stage, 4 overall, and clips above -12 dBFS. Owner decision
#      2026-11-10, notes/decisions.md.
#
# Usage (inside `tbrun`, needs ghdl):
#   bash synth/make_decimator.sh <CH> <out.v>
#   CH=8  -> the reference tb/run_decim_poly.sh checks src/decimator.v against,
#            cycle for cycle (src/decimator.v itself is hand-written since
#            2026-11-13: polyphase delay lines, notes/decim24.md)
#   CH=16 -> the reference tb/run_decim8.sh compares the 8-channel file with
set -e
CH="$1"; OUT="$(realpath -m "$2")"
HERE="$(cd "$(dirname "$0")" && pwd)"; ROOT="$(dirname "$HERE")"
W="$(mktemp -d)"; trap 'rm -rf "$W"' EXIT
cp "$ROOT/legacy/rtl/decimator.vhd" "$ROOT/legacy/rtl/decim_coef_pkg.vhd" "$W/"
MSB=$((CH*24-1)); TOP=$((CH*24))
sed -i \
  -e "s/std_logic_vector(383 downto 0)/std_logic_vector($MSB downto 0)/g" \
  -e "s/constant CH : integer := 16;/constant CH : integer := $CH;/" \
  -e "s/383 - wr_ch\*DW downto 384 - (wr_ch+1)\*DW/$MSB - wr_ch*DW downto $TOP - (wr_ch+1)*DW/" \
  -e "s/383 - ch2\*DW downto 384 - (ch2+1)\*DW/$MSB - ch2*DW downto $TOP - (ch2+1)*DW/" \
  -e "s/    constant SH : integer := C_COEF_BITS - 1;/    constant SH : integer := C_COEF_BITS;/" \
  "$W/decimator.vhd"
N=$(diff "$ROOT/legacy/rtl/decimator.vhd" "$W/decimator.vhd" | grep -c '^>' || true)
EXP=8; [ "$CH" = 16 ] && EXP=1
[ "$N" = "$EXP" ] || { echo "expected $EXP changed lines, got $N" >&2; exit 1; }
cd "$W"
ghdl -a --std=08 decim_coef_pkg.vhd decimator.vhd
ghdl --synth --std=08 --latches --out=verilog decimator > raw.v
{
cat <<HDR
// Hand-maintained (second filing, 2026-11-10); not produced by synth/convert_vhdl.sh.
// Regenerate with: bash synth/make_decimator.sh $CH <this file>
// GHDL conversion of legacy/rtl/decimator.vhd with, in a scratch copy only:
//   - constant CH 16 -> $CH, and the widths and slice offsets that follow;
//   - SH = C_COEF_BITS (was C_COEF_BITS - 1), which removes a x4 gain
//     (notes/decisions.md, 2026-11-10).
// Filter, schedule, memory addressing and rounding are otherwise as in the
// 16-channel conversion (git 53246a3^:src/decimator.v). See notes/decim24.md.
// by \`ghdl --synth --std=08 --latches --out=verilog decimator\`, $(ghdl --version | head -1 | cut -d' ' -f1-2).
// Source: UATR_TDM commit c1fc108c68fad7cef11b884a3e889c5dd4281cc6, vendored in legacy/rtl.

HDR
sed -E 's#/\*\# [^ ]*/(decimator|decim_coef_pkg)\.vhd#/*\# \1.vhd#' raw.v
} > "$OUT"
echo "wrote $OUT (CH=$CH, $N source lines changed)"
