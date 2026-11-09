#!/usr/bin/env python3
"""Floorplan of the pad-ring chip: every I/O cell where it is placed,
coloured by kind and named by the chip pin it carries, and the core in the
middle with its block fences.

    python3 tb/padring_plot.py <out.png> <core fences.json> [title]

Reads chip/placement.json and the pad plan in chip/pads.py, so the figure is
the plan the chip run placed (UATR.PlacePads places exactly placement.json).
notes/padring.md.
"""

import json
import os
import sys

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402
from matplotlib.patches import Rectangle  # noqa: E402

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(REPO, "chip"))
import pads  # noqa: E402

out, fences = sys.argv[1], sys.argv[2]
title = sys.argv[3] if len(sys.argv) > 3 else "UATR_TDM with I/O ring, SKY130"

# Cell sizes (um) of the I/O cells used, from chip/pads.py's plan.
SIZE = {
    pads.GPIO: (80.0, 210.965), pads.CORNER: (200.0, 204.0), pads.CONNECT: (20.0, 197.965),
}
for w, cell in pads.FILL:
    SIZE[cell] = (float(w), 197.965)
for net, cell in pads.POWER.items():
    SIZE[cell] = (75.0, 197.965)

KIND_COLOUR = {
    "in": "#3b82f6", "out": "#f59e0b", "bidir": "#a855f7",
    "power": "#dc2626", "ground": "#334155", "corner": "#6b7280", "fill": "#d1d5db",
    "connect": "#9ca3af",
}
KIND_LABEL = {
    "in": "input pad", "out": "output pad", "bidir": "bidirectional pad (I2C, MDIO)",
    "power": "supply pad", "ground": "ground pad", "corner": "corner",
    "fill": "ring filler", "connect": "VCCHIB/VSWITCH tie slice",
}

placement = json.load(open(os.path.join(REPO, "chip", "placement.json")))
W, H = pads.DIE_W, pads.DIE_H

fig, ax = plt.subplots(figsize=(13, 13.6))
ax.add_patch(Rectangle((0, 0), W, H, facecolor="#111111", edgecolor="black", lw=1.5))

core = [p for p in placement if p["cell"] == "top_system"][0]
cx, cy = core["x"], core["y"]

seen = set()
for p in placement:
    cell, x, y, o = p["cell"], p["x"], p["y"], p["orient"]
    if cell == "top_system":
        continue
    w, h = SIZE[cell]
    pw, ph = (h, w) if o in ("R90", "R270") else (w, h)
    inst = p["inst"]
    if cell == pads.GPIO:
        name = inst[len("pad_"):]
        kind = pads.SIGNALS[name][0]
    elif cell in pads.POWER.values():
        name = inst[len("pad_"):]
        kind = "ground" if name.startswith("vss") else "power"
    elif cell == pads.CORNER:
        name, kind = None, "corner"
    elif cell == pads.CONNECT:
        name, kind = None, "connect"
    else:
        name, kind = None, "fill"
    seen.add(kind)
    ax.add_patch(Rectangle((x, y), pw, ph, facecolor=KIND_COLOUR[kind], edgecolor="black",
                           lw=0.3 if kind == "fill" else 0.6))
    if name:
        rot = 90 if o in ("R0", "R180") else 0
        ax.text(x + pw / 2, y + ph / 2, name, rotation=rot, ha="center", va="center",
                fontsize=6.3, color="white" if kind in ("ground", "power", "bidir", "in") else "black",
                weight="bold")

# Core: outline, and its block fences.
core_w, core_h = 1243.245, 1253.965
ax.add_patch(Rectangle((cx, cy), core_w, core_h, facecolor="#1f2937", edgecolor="white", lw=1.2))
palette = plt.get_cmap("tab20")
for k, f in enumerate(json.load(open(fences))):
    ax.add_patch(Rectangle((cx + f["x0"], cy + f["y0"]), f["x1"] - f["x0"], f["y1"] - f["y0"],
                           facecolor=palette(k % 20), alpha=0.55, edgecolor="white", lw=0.5))
    label = f["block"][2:] if f["block"].startswith("u_") else f["block"]
    # Fit the label inside its fence (1 um is about 0.5 pt at this figure
    # size); turn it upright in tall, narrow fences.
    fw, fh = f["x1"] - f["x0"], f["y1"] - f["y0"]
    fs_h, fs_v = 0.6 * fw / (len(label) + 1), 0.6 * fh / (len(label) + 1)
    rot = 90 if fs_h < 6 and fs_v > fs_h else 0
    fs = max(4.5, min(10, fs_v if rot else fs_h))
    ax.text(cx + (f["x0"] + f["x1"]) / 2, cy + (f["y0"] + f["y1"]) / 2, label, ha="center",
            va="center", fontsize=fs, color="white", weight="bold", rotation=rot)
ax.text(cx + core_w / 2, cy - 14, "core: top_system (run core17), %.0f x %.0f um" % (core_w, core_h),
        ha="center", va="top", fontsize=8, color="white")

bar = 200.0
ax.plot([230, 230 + bar], [228, 228], color="white", lw=2.5)
ax.text(230 + bar / 2, 234, "%d um" % bar, color="white", fontsize=8, ha="center", va="bottom")
ax.text(W, -18, "die %d x %d um (%.2f mm2)" % (W, H, W * H / 1e6), ha="right", va="top", fontsize=9)

handles = [Rectangle((0, 0), 1, 1, facecolor=KIND_COLOUR[k], edgecolor="black")
           for k in KIND_COLOUR if k in seen]
ax.legend(handles, [KIND_LABEL[k] for k in KIND_COLOUR if k in seen], loc="upper center",
          bbox_to_anchor=(0.5, -0.02), ncol=4, frameon=False, fontsize=9)
ax.set_xlim(-10, W + 10)
ax.set_ylim(-10, H + 10)
ax.set_aspect("equal")
ax.set_xticks([])
ax.set_yticks([])
ax.set_title(title, loc="left", fontsize=12, weight="bold", pad=20)
ax.text(0, 1.005, "I/O cells: SkyWater sky130_ef_io / sky130_fd_io from the PDK (Apache-2.0), placed by "
        "chip/pads.py; core block fences: flow/fences.py.", transform=ax.transAxes, fontsize=8,
        color="#444444", va="bottom")
fig.savefig(out, dpi=170, bbox_inches="tight")
print("wrote", out)
