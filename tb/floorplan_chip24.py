#!/usr/bin/env python3
"""Floorplan and power plan figures of the second-filing chip (chip24).

    floorplan_chip24.py <chip.def> <floorplan.json> <io.lef> <decim.lef> <out_prefix> [tag]

<chip.def>        a chip24 run's DEF from pad placement on (pads, macros, power grid)
<floorplan.json>  chip24/floorplan.py's output: regions and block fences
[tag]             drawing-number suffix, default "chip24"
Writes <out_prefix>_floorplan.png and <out_prefix>_power.png.

Drawn in the data-sheet style of the filing's figures 3-5 (tb/ds_style.py):
black line art at printed size, 165 mm wide, upper-case labels on the blocks
themselves, a NOTES block, no title and no colour (the document's caption is
the title). Needs matplotlib (~/tools/wave-venv). See notes/floorplan24.md and
notes/power.md.
"""
import json
import os
import re
import sys

from matplotlib.patches import Rectangle

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import ds_style as S  # noqa: E402
from ds_style import dashed, drawing_no, line, notes, text  # noqa: E402

CHIP_DEF, PLAN, IO_LEF, DEC_LEF, OUT = sys.argv[1:6]
TAG = sys.argv[6] if len(sys.argv) > 6 else "chip24"

# Short block names as printed on the floorplan
LABEL = {
    "u_rx_a": "TDM8\nRX A", "u_rx_b": "TDM8\nRX B", "u_rx_c": "TDM8\nRX C",
    "u_merge": "TDM16\nMERGE", "u_merge_c": "TDM16\nMERGE\nC",
    "u_master": "TDM8\nMASTER", "u_fmt": "PACKET\nFORMATTER",
    "u_i2c_master": "I²C\nMASTER 1", "u_i2c_master_2": "I²C\nMASTER\n2",
    "u_adau_sequencer": "ADAU\nSEQ. 1", "u_adau_sequencer_2": "ADAU\nSEQ. 2",
    "u_clkmon": "CLOCK\nMONITOR",
    "u_fifo": "ASYNC FIFO 1024 × 8",
    "u_rmii_rx": "RMII RX", "u_rmii": "RMII TX", "u_udp_rx": "UDP RX",
    "u_arp": "ARP", "u_udp": "UDP/IP TX", "glue": "RESET, STATUS",
}


def lef_sizes(path):
    t = open(path).read()
    return {m[1]: (float(m[2]), float(m[3]))
            for m in re.finditer(r"^MACRO (\S+).*?SIZE\s+(\S+)\s+BY\s+(\S+)", t, re.S | re.M)}


def read_def(path):
    t = open(path).read()
    dbu = int(re.search(r"UNITS DISTANCE MICRONS (\d+)", t)[1])
    die = [int(v) / dbu for v in re.search(r"DIEAREA \( (\S+) (\S+) \) \( (\S+) (\S+) \)", t).groups()]
    sec = re.search(r"^COMPONENTS.*?^END COMPONENTS", t, re.S | re.M)[0]
    comps = [(m[1].replace("\\", ""), m[2], int(m[3]) / dbu, int(m[4]) / dbu, m[5])
             for m in re.finditer(r"- (\S+) (\S+) [^;]*?\+ (?:PLACED|FIXED|FIRM) \( (\S+) (\S+) \) (\S+)", sec)]
    shapes = []   # (net, layer, width, kind, x0, y0, x1, y1)
    sec = re.search(r"^SPECIALNETS.*?^END SPECIALNETS", t, re.S | re.M)
    if sec:
        for net in re.finditer(r"^\s*- (\S+)(.*?)(?=^\s*- |^END SPECIALNETS)", sec[0], re.S | re.M):
            for s in re.finditer(r"(met\d)\s+(\d+)\s+\+\s+SHAPE\s+(STRIPE|RING|PADRING|COREWIRE)"
                                 r"\s+\(\s*(\S+)\s+(\S+)\s*\)\s+\(\s*(\S+)\s+(\S+)\s*\)", net[2]):
                x0, y0 = int(s[4]), int(s[5])
                x1 = x0 if s[6] == "*" else int(s[6])
                y1 = y0 if s[7] == "*" else int(s[7])
                shapes.append((net[1], s[1], int(s[2]) / dbu, s[3], x0 / dbu, y0 / dbu, x1 / dbu, y1 / dbu))
    return die, comps, shapes


def rot_size(w, h, orient):
    return (h, w) if orient in ("R90", "R270", "MXR90", "MYR90") else (w, h)


def pad_kind(cell):
    if "corner" in cell:
        return "corner"
    if "com_bus_slice" in cell or "connect" in cell:
        return "fill"
    if "vccd_lvc_clamped3" in cell or "vssd_lvc_clamped3" in cell:
        return "core"
    if "clamped" in cell:
        return "io"
    return "signal"


io = lef_sizes(IO_LEF)
die, comps, shapes = read_def(CHIP_DEF)
plan = json.load(open(PLAN))
W, H = die[2], die[3]
macros = sorted([c for c in comps if c[1] == "decimator"], key=lambda c: c[2])

# Page: millimetres; the die is scaled to leave room for the pad names
K = 124.0 / W                       # mm per µm
OX, OY = 19.0, 31.0                 # die origin on the page
PAGE_H = OY + H * K + 17.0
S.plt.rcParams["hatch.linewidth"] = 0.3


def P(x, y):
    return OX + x * K, OY + y * K


def rect(ax, x0, y0, x1, y1, fc="white", ec=S.INK, lw=S.LW, hatch=None, z=3):
    a, b = P(x0, y0)
    c, d = P(x1, y1)
    ax.add_patch(Rectangle((a, b), c - a, d - b, fc=fc, ec=ec, lw=lw, hatch=hatch, zorder=z))


PAD_FC = {"signal": "white", "core": S.INK, "io": "#8c8c8c", "corner": S.LIGHT, "fill": S.LIGHT}


def draw_ring(ax):
    """Die outline, the I/O ring and every pad with its name."""
    for name, cell, x, y, o in comps:
        if cell not in io:
            continue
        w, h = rot_size(*io[cell], o)
        k = pad_kind(cell)
        if k == "fill":
            rect(ax, x, y, x + w, y + h, fc=S.LIGHT, ec="none", lw=0, z=2)
            continue
        rect(ax, x, y, x + w, y + h, fc=PAD_FC[k], lw=0.35, z=3)
        if k == "corner":
            continue
        label = re.sub(r"^pad_", "", name)
        if k != "signal":
            label = re.sub(r"_[nsew]\d?$", "", label)
        label = label.upper()
        cx, cy = P(x + w / 2, y + h / 2)
        if y + h / 2 > H - 300:
            text(ax, cx, OY + H * K + 1.2, label, size=4.3, ha="center", va="bottom", rotation=90)
        elif y + h / 2 < 300:
            text(ax, cx, OY - 1.2, label, size=4.3, ha="center", va="top", rotation=90)
        elif x + w / 2 < 300:
            text(ax, OX - 1.2, cy, label, size=4.3, ha="right")
        else:
            text(ax, OX + W * K + 1.2, cy, label, size=4.3, ha="left")
    rect(ax, 0, 0, W, H, fc="none", lw=S.LW_CHIP, z=6)
    x0, y0, x1, y1 = plan["core_area"]
    a, b = P(x0, y0)
    c, d = P(x1, y1)
    dashed(ax, [(a, b), (c, b), (c, d), (a, d), (a, b)])


def draw_macros(ax, labels=True):
    for (name, cell, x, y, o), lane in zip(macros, "ABC"):
        pm = [m for m in plan["macros"] if m["inst"] == name][0]
        w, h = pm["w"], pm["h"]
        rect(ax, x, y, x + w, y + h, fc="white", lw=S.LW_BOX, hatch="//" if labels else None, z=3)
        a, b = P(x + 14, y + 14)
        c, d = P(x + w - 14, y + h - 14)
        ax.add_patch(Rectangle((a, b), c - a, d - b, fc="none", ec=S.INK, lw=S.LW, zorder=4))
        if labels:
            ch = {"A": "CH 1-8", "B": "CH 9-16", "C": "CH 17-24"}[lane]
            cx, cy = P(x + w / 2, y + h / 2)
            text(ax, cx, cy + 2.2, "DECIMATOR " + lane, size=6.5, ha="center",
                 bbox=dict(fc="white", ec="none", pad=1.2))
            text(ax, cx, cy - 1.6, "%s, %.0f × %.0f" % (ch, w, h), size=5, ha="center", weight="normal",
                 bbox=dict(fc="white", ec="none", pad=1.0))


# ---- floorplan ----------------------------------------------------------------
fig, ax = S.page(PAGE_H)
draw_ring(ax)
draw_macros(ax)
for f in plan["fences"]:
    x0, y0, x1, y1 = f["x0"], f["y0"], f["x1"], f["y1"]
    rect(ax, x0, y0, x1, y1, fc="white", lw=S.LW_BOX * 0.8, z=4)
    cx, cy = P((x0 + x1) / 2, (y0 + y1) / 2)
    lab = LABEL[f["block"]]
    if f["block"] == "u_fifo":
        text(ax, cx, cy, lab, size=6, ha="center", rotation=90)
    elif y1 - y0 < 200:
        text(ax, cx, cy, lab, size=3.8, ha="center")
    else:
        text(ax, cx, cy, lab, size=4.3 if x1 - x0 > 420 else (4.0 if x1 - x0 > 320 else 3.8), ha="center", linespacing=1.05)
nsig = sum(1 for c in comps if c[1] in io and pad_kind(c[1]) == "signal")
nsup = sum(1 for c in comps if c[1] in io and pad_kind(c[1]) in ("core", "io"))
y = notes(ax, 4, 15.5, [
    "DIMENSIONS IN µm. DIE %.0f × %.0f; DASHED: CORE AREA." % (W, H),
    "HATCHED, DOUBLE OUTLINE: HARD MACRO, ONE DECIMATOR LAYOUT PLACED THREE TIMES; ITS PINS ARE ON "
    "THE TOP EDGE, FACING THE FRONT-END ROW. EVERY OTHER BLOCK IS FLAT STANDARD CELLS PLACED INSIDE "
    "ITS OWN FENCE.",
    "PADS: %d SIGNAL (WHITE), %d SUPPLY: CORE VCCD1/VSSD1 WITH CORE-SIDE TABS (BLACK), RING SUPPLIES VCCD/VSSD, VDDIO/VSSIO, VDDA/VSSA (GREY); "
    "4 CORNER CELLS. RING FILL LIGHT GREY." % (nsig, nsup)],
    width_chars=150, size=4.8)
drawing_no(ax, 163.6, 0.5, "UATR24-F2")
S.save(fig, OUT + "_floorplan.png")

# ---- power plan ---------------------------------------------------------------
fig, ax = S.page(PAGE_H)
draw_ring(ax)
draw_macros(ax, labels=False)
VDD = ("vccd1", "VPWR")
GREY = "#8c8c8c"
for net, layer, w, kind, x0, y0, x1, y1 in shapes:
    if net not in VDD + ("vssd1", "VGND") or layer not in ("met4", "met5"):
        continue
    if kind == "STRIPE" and w < 1.0:
        continue                              # via-stack fragments
    col = S.INK if net in VDD else GREY
    lw = 1.1 if kind == "RING" else 0.3
    (a, b), (c, d) = P(x0, y0), P(x1, y1)
    ax.plot([a, c], [b, d], color=col, lw=lw, solid_capstyle="butt", zorder=5)
# the pad tabs tied to the ring (met3)
for net, layer, w, kind, x0, y0, x1, y1 in shapes:
    if layer == "met3" and w >= 18 and net in VDD + ("vssd1", "VGND"):
        (a, b), (c, d) = P(x0, y0), P(x1, y1)
        ax.plot([a, c], [b, d], color=S.INK if net in VDD else GREY, lw=1.6,
                solid_capstyle="butt", zorder=5)
n4 = sum(1 for s in shapes if s[1] == "met4" and s[3] == "STRIPE" and s[2] >= 1.0) // 2
n5 = sum(1 for s in shapes if s[1] == "met5" and s[3] == "STRIPE" and s[2] >= 1.0) // 2
notes(ax, 4, 15.5, [
    "ONE 1.8 V CORE SUPPLY: VCCD1 (BLACK LINES), VSSD1 (GREY LINES); VPWR AND VGND INSIDE THE CORE. "
    "FOUR VCCD1/VSSD1 PAD PAIRS: ONE UNDER EACH DECIMATOR ON THE SOUTH EDGE, ONE ON THE NORTH EDGE.",
    "CORE RING 10 µm PER NET ON MET4/MET5, TIED TO EACH SUPPLY PAD'S MET3 TAB. STRAPS: %d MET4 "
    "VERTICAL AND %d MET5 HORIZONTAL PAIRS, 1.6 µm WIDE; MET1 RAILS UNDER THE LOGIC ROWS (NOT DRAWN)." % (n4, n5),
    "DOUBLE OUTLINE: DECIMATOR MACRO, WITH ITS OWN MET1 RAILS AND MET4 STRAPS; THE CHIP'S MET5 STRAPS "
    "CROSS IT AND CONNECT TO THEM."],
    width_chars=150, size=4.8)
drawing_no(ax, 163.6, 0.5, "UATR24-PWR")
S.save(fig, OUT + "_power.png")
print("wrote", OUT + "_floorplan.png", OUT + "_power.png")
