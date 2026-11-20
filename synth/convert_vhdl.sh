#!/usr/bin/env bash
# Phase 2 conversion: VHDL -> Verilog for the whole design, into src/.
# See notes/conversion.md. Run inside a shell with ghdl (`tbrun`).
#
# The whole hierarchy is converted in ONE ghdl pass from the patched top, so the
# generic values the top applies (BOOT_DELAY_CYCLES, QUARTER_BIT_CYCLES,
# G_ENFORCE_FCS) are baked into the modules that use them. Converting each file
# separately would silently use the entity defaults instead.
#
# Usage: tbrun "cd <repo> && bash synth/convert_vhdl.sh"
set -e
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(dirname "$HERE")"
L="$ROOT/legacy/rtl"
W="${WORK:-$ROOT/.sim/convert}"
COMMIT="$(git -C "${TDM_UATR:-$HOME/UATR_TDM}" rev-parse HEAD 2>/dev/null || echo unknown)"

# Second filing (2026-11-10): src/top_system.v and src/decimator.v are now
# hand-maintained (rtl_change_review.md). Regenerating would silently drop the
# decimators and the clock monitor, so refuse unless explicitly forced.
if ! head -1 "$ROOT/src/top_system.v" | grep -q '^// DO NOT EDIT' && [ "${FORCE_REGEN:-0}" != 1 ]; then
    echo "src/top_system.v is hand-maintained; not overwriting it." >&2
    echo "Set FORCE_REGEN=1 only to rebuild the first-filing (96 kHz) design." >&2
    exit 1
fi

mkdir -p "$W"; cd "$W"; rm -f *.vhd *.v *.cf

patch -s -o t1.vhd "$L/top_system.vhd" "$ROOT/patches/0001-top-system-remove-pll.patch"
patch -s -o t2.vhd t1.vhd "$ROOT/patches/0002-top-system-split-tristates.patch"
patch -s -o t3.vhd t2.vhd "$ROOT/patches/0003-top-system-bind-async-fifo.patch"
patch -s -o t4.vhd t3.vhd "$ROOT/patches/0004-top-system-reset-release-sync.patch"
patch -s -o t5.vhd t4.vhd "$ROOT/patches/0005-top-system-sync-i2c-pads.patch"
patch -s -o t6.vhd t5.vhd "$ROOT/patches/0006-top-system-remove-decimator.patch"
patch -s -o top_asic.vhd t6.vhd "$ROOT/patches/0010-top-system-24-channels.patch"

# 24 channels: three modules take a generic whose default is the FPGA build
# (same netlist, notes/decisions.md); the top sets the 24-channel value.
patch -s -o packet_formatter.vhd "$L/packet_formatter.vhd" "$ROOT/patches/0007-packet-formatter-audio-bytes-generic.patch"
patch -s -o udp_tx_core.vhd "$L/udp_tx_core.vhd" "$ROOT/patches/0008-udp-tx-core-payload-generic.patch"
patch -s -o adau_sequencer.vhd "$L/adau_sequencer.vhd" "$ROOT/patches/0009-adau-sequencer-last-adc-generic.patch"

# decimator.vhd and decim_coef_pkg.vhd are not analysed: patch 0006 removes the block.
ghdl -a --std=08 "$L/net_pkg.vhd" "$L/crc32.vhd" \
    "$L/tdm8_master.vhd" "$L/tdm8_rx.vhd" "$L/tdm16_merge.vhd" \
    packet_formatter.vhd "$L/rmii_rx.vhd" "$L/rmii_tx.vhd" udp_tx_core.vhd \
    "$L/udp_rx_core.vhd" "$L/arp_responder.vhd" "$L/i2c_master.vhd" \
    adau_sequencer.vhd top_asic.vhd

# --latches: adau_sequencer's dead poll_ot signal infers one. See notes/conversion.md.
ghdl --synth --std=08 --latches --out=verilog top_system > all.v

COMMIT="$COMMIT" python3 - "$W/all.v" "$ROOT/src" <<'PY'
import os, re, sys
src = open(sys.argv[1]).read()
out = sys.argv[2]
commit = os.environ.get("COMMIT", "unknown")
names = re.findall(r'^module ([A-Za-z0-9_]+)', src, re.M)
# ghdl mangles the architecture and generic values into the module name
clean = {n: (re.match(r'^(.*?)_Brtl(_.*)?$', n).group(1) if '_Brtl' in n else n) for n in names}
# Two sequencer instances with different G_LAST_ADC are two modules. The bus 1
# one (four parts, the FPGA default) keeps the plain name.
for n in names:
    if n.startswith('adau1978_sequencer_Brtl_') and n.endswith('_1'):
        clean[n] = 'adau1978_sequencer_bus2'

assert len(set(clean.values())) == len(clean), "name collision after stripping suffixes"
for old, new in clean.items():
    if old != new:
        src = re.sub(r'\b%s\b' % re.escape(old), new, src)
vhd_of = {'adau1978_sequencer': 'adau_sequencer.vhd', 'adau1978_sequencer_bus2': 'adau_sequencer.vhd', 'top_system': 'top_system.vhd'}
n = 0
for part in re.split(r'(?m)^(?=module [A-Za-z0-9_]+\s*$)', src)[1:]:
    mod = re.match(r'module ([A-Za-z0-9_]+)', part).group(1)
    vhd = vhd_of.get(mod, mod + '.vhd')
    patched = {'top_system': '0001..0006 and 0010', 'packet_formatter': '0007',
               'udp_tx_core': '0008', 'adau1978_sequencer': '0009',
               'adau1978_sequencer_bus2': '0009'}
    extra = (" with patches/%s applied," % patched[mod]) if mod in patched else ","
    hdr = ("// DO NOT EDIT. Regenerate with synth/convert_vhdl.sh; see notes/conversion.md.\n"
           f"// Generated from legacy/rtl/{vhd}{extra}\n"
           "// by `ghdl --synth --std=08 --latches --out=verilog top_system`, which converts\n"
           "// the whole hierarchy in one pass so the top's generic values are applied.\n"
           f"// Source: UATR_TDM commit {commit}, vendored in legacy/rtl.\n"
           "// GHDL 6.0.0 (mcode). Module names are the VHDL entity names; GHDL's\n"
           "// architecture/generic suffixes are stripped.\n\n")
    open(os.path.join(out, mod + '.v'), 'w').write(hdr + part.rstrip() + "\n")
    n += 1
print("wrote", n, "modules to", out)
PY
echo "src/ now holds the converted design plus the hand-written async_fifo.v"
