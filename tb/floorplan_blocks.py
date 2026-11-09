#!/usr/bin/env python3
"""Annotated floorplan: every placed cell, coloured by the RTL block it belongs to.

For the DTLST filing, WORKFLOW.md plot 4. See notes/filing.md.

Which block a cell belongs to comes from flow/blocks.py, the same code the
flow uses to fence the blocks (notes/fences.md): the hierarchical names of the
nets a block's registers drive, propagated through the logic between them.
Physical-only cells (tap, fill, decap, antenna diodes) are not logic and are
left out. Clock-tree and timing-repair buffers are assigned like any other
cell, which places them with the block they serve.

Also drawn: every signal pin, at its position on the die edge, with its port
name (labels spread apart where pins are close, with a leader line to the
pin), and, given the fences.json written by UATR.CreateFences, each block's
fence as a dashed outline. Given also the members.json written by
UATR.RemoveFences, a cell is coloured by the fence it was placed in.

Usage: python3 tb/floorplan_blocks.py <final.def> <out.png> [title] [fences.json] [members.json]
Needs matplotlib (notes/environment.md: ~/tools/wave-venv).
"""

import collections
import json
import os
import re
import sys

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402

DEF, OUT = sys.argv[1], sys.argv[2]
TITLE = sys.argv[3] if len(sys.argv) > 3 else ""
FENCES = sys.argv[4] if len(sys.argv) > 4 else ""   # fences.json from UATR.CreateFences
MEMBERS = sys.argv[5] if len(sys.argv) > 5 else ""  # members.json from UATR.RemoveFences

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "flow"))
from blocks import BLOCKS, GLUE, GLUE_DESC, attribute  # noqa: E402

# One distinguishable hue per block plus a neutral for glue
COLOURS = ["#e6194b", "#3cb44b", "#ffe119", "#f58231", "#911eb4", "#46f0f0",
           "#f032e6", "#bcf60c", "#4363d8", "#fabebe", "#008080", "#e6beff",
           "#9a6324", "#fffac8", "#800000", "#aaffc3", "#000075"]
GLUE_COLOUR = "#808080"

PHYSICAL = re.compile(r"__(tapvpwrvgnd|fill|decap|diode)")
OUTPINS = {"X", "Y", "Q", "Q_N", "HI", "LO"}

# ---------------------------------------------------------------- parse DEF
text = open(DEF).read()
units = int(re.search(r"UNITS DISTANCE MICRONS (\d+)", text).group(1))
die = [int(v) for v in re.search(r"DIEAREA \( (-?\d+) (-?\d+) \) \( (-?\d+) (-?\d+) \)", text).groups()]

comps = {}
sec = text[text.index("\nCOMPONENTS"):text.index("END COMPONENTS")]
for m in re.finditer(r"^\s*- (\S+) (\S+)\s.*?\+ (?:PLACED|FIXED) \( (-?\d+) (-?\d+) \)", sec, re.M):
    name, master, x, y = m.group(1), m.group(2), int(m.group(3)), int(m.group(4))
    if not PHYSICAL.search(master):
        comps[name] = (x / units, y / units)

nets = []
sec = text[text.index("\nNETS"):text.index("END NETS")]
for m in re.finditer(r"^\s*- (\S+)((?:\s*\( \S+ \S+ \))*)", sec, re.M):
    pins = re.findall(r"\( (\S+) (\S+) \)", m.group(2))
    nets.append((m.group(1),
                 [c for c, p in pins if c in comps and p in OUTPINS],
                 [c for c, p in pins if c in comps and p not in OUTPINS]))

# Signal pins: name, position, which die edge
pins = []
sec = text[text.index("\nPINS"):text.index("END PINS")]
for m in re.finditer(r"- (\S+) \+ NET \S+ \+ DIRECTION (\w+) \+ USE SIGNAL.*?\+ PLACED \( (-?\d+) (-?\d+) \)", sec, re.S):
    pins.append((m.group(1).replace("\\", ""), m.group(2), int(m.group(3)) / units, int(m.group(4)) / units))

# ---------------------------------------------------------------- attribute
block = attribute(comps, nets)
if MEMBERS:
    # The fence each cell was actually placed in. Cells added after the fences
    # were lifted (antenna diodes are not drawn; a few late timing buffers)
    # keep the attribution above.
    fenced = json.load(open(MEMBERS))
    block.update({c: fenced[c] for c in comps if c in fenced})
fence_box = {}
if FENCES:
    fence_box = {f["block"]: f for f in json.load(open(FENCES))}

# ---------------------------------------------------------------- plot
counts = collections.Counter(block[c] for c in comps)
print("cells: %d logic, %d top-level glue, %d signal pins" % (len(comps), counts[GLUE], len(pins)))
for p, desc in BLOCKS:
    print("  %-18s %6d  %s" % (p, counts[p], desc))

W = (die[2] - die[0]) / units
H = (die[3] - die[1]) / units
fig, ax = plt.subplots(figsize=(12, 12 * H / W + 1.6))
fig.patch.set_facecolor("white")
ax.set_facecolor("#111111")
ax.add_patch(plt.Rectangle((0, 0), W, H, fill=False, ec="black", lw=1.5))

placed_labels = []        # (x, y, half width) of labels so far, so none covers another
UM_PER_CHAR = W / 125.0   # bold 11 pt at this figure width, measured on full8


def free_spot(x, y, text):
    # step down until this label's box clears every earlier one
    hw = UM_PER_CHAR * (len(text) + 1) / 2
    hh = UM_PER_CHAR * 1.4
    while any(abs(x - px) < hw + phw and abs(y - py) < 2 * hh for px, py, phw in placed_labels):
        y -= hh
    placed_labels.append((x, y, hw))
    return x, y


order = [(GLUE, GLUE_COLOUR, GLUE_DESC)] + [(p, COLOURS[k], d) for k, (p, d) in enumerate(BLOCKS)]
for p, col, desc in order:
    pts = [comps[c] for c in comps if block[c] == p]
    if not pts:
        continue
    xs, ys = zip(*pts)
    ax.scatter(xs, ys, s=1.2 if p != GLUE else 0.8, c=col, lw=0,
               label="%s  %s  (%d cells)" % (p if p != GLUE else "top", desc, len(pts)))
    if (p != GLUE or p in fence_box) and len(pts) > 30:
        # label at the fence centre, or the median position, where an
        # unfenced block's cells are densest
        tag = "glue" if p == GLUE else p[len("u_"):]
        if p in fence_box:
            f = fence_box[p]
            mx, my = (f["x0"] + f["x1"]) / 2, (f["y0"] + f["y1"]) / 2
        else:
            mx = sorted(xs)[len(xs) // 2]
            my = sorted(ys)[len(ys) // 2]
        size = 11
        if p in fence_box:   # shrink the label to fit inside its fence
            width = fence_box[p]["x1"] - fence_box[p]["x0"]
            size = max(6, min(11, 11 * 0.75 * width / (UM_PER_CHAR * (len(tag) + 1))))
        ax.annotate(tag, (mx, my) if p in fence_box else free_spot(mx, my, tag), color="white",
                    fontsize=size, weight="bold",
                    ha="center", va="center",
                    bbox=dict(boxstyle="round,pad=0.25", fc=col, ec="white", lw=1, alpha=0.9))

if fence_box:
    out = 0
    for c, (x, y) in comps.items():
        f = fence_box.get(block[c])
        if f and not (f["x0"] <= x <= f["x1"] and f["y0"] <= y <= f["y1"]):
            out += 1
    print("cells outside their block's fence: %d of %d" % (out, len(comps)))

# Fence outlines, when the layout was placed with fences (notes/fences.md)
if FENCES:
    colour_of = dict((p, c) for p, c, _ in order)
    for f in json.load(open(FENCES)):
        ax.add_patch(plt.Rectangle((f["x0"], f["y0"]), f["x1"] - f["x0"], f["y1"] - f["y0"],
                                   fill=False, ec=colour_of.get(f["block"], "white"), lw=1.0, ls="--"))

# Pins: a tick on the die edge, a leader line, and the port name outside it.
# Pins can sit closer than a line of text, so labels are spread along each
# edge to at least SEP apart; the leader shows which pin each name belongs to.
TICK, LEAD, SEP = 0.008 * W, 0.035 * W, 0.0115 * W


def spread(pos, lo, hi):
    out = list(pos)
    for i in range(1, len(out)):
        out[i] = max(out[i], out[i - 1] + SEP)
    shift = max(0.0, out[-1] - hi) if out else 0.0
    out = [v - shift for v in out]
    for i in range(len(out) - 2, -1, -1):
        out[i] = min(out[i], out[i + 1] - SEP)
    shift = max(0.0, lo - out[0]) if out else 0.0
    return [v + shift for v in out]


by_edge = collections.defaultdict(list)
for name, direction, x, y in pins:
    by_edge[min((x, "L"), (W - x, "R"), (y, "B"), (H - y, "T"))[1]].append((name, direction, x, y))
for edge, ps in by_edge.items():
    vertical = edge in "LR"
    ps.sort(key=lambda q: q[3] if vertical else q[2])
    at = spread([q[3] if vertical else q[2] for q in ps], 0, H if vertical else W)
    for (name, direction, x, y), t in zip(ps, at):
        mk = {"INPUT": "#58a6ff", "OUTPUT": "#ff9f43"}.get(direction, "#cccccc")
        out = -1 if edge in "LB" else 1
        if vertical:
            e = 0 if edge == "L" else W
            ax.plot([e, e + out * TICK, e + out * LEAD], [y, y, t], color=mk, lw=0.9, clip_on=False)
            ax.text(e + out * (LEAD + 0.004 * W), t, name, fontsize=6, ha="right" if out < 0 else "left",
                    va="center", color="#222222", clip_on=False)
        else:
            e = 0 if edge == "B" else H
            ax.plot([x, x, t], [e, e + out * TICK, e + out * LEAD], color=mk, lw=0.9, clip_on=False)
            ax.text(t, e + out * (LEAD + 0.004 * W), name, fontsize=6, ha="center",
                    va="top" if out < 0 else "bottom", rotation=90, color="#222222", clip_on=False)
ax.plot([], [], color="#58a6ff", lw=2, label="input pin")
ax.plot([], [], color="#ff9f43", lw=2, label="output pin")

ax.set_xlim(-10, W + 10)  # pin names extend outside, drawn unclipped
ax.set_ylim(-10, H + 10)
ax.set_aspect("equal")
# No axis numbers: they would collide with the pin names. A scale bar instead.
ax.set_xticks([])
ax.set_yticks([])
bar = 100.0 if W < 1500 else 200.0
ax.plot([0.02 * W, 0.02 * W + bar], [0.015 * H] * 2, color="white", lw=2.5)
ax.text(0.02 * W + bar / 2, 0.022 * H, "%d µm" % bar, color="white", fontsize=8, ha="center", va="bottom")
# Die size beside the scale bar, inside the die: outside, it collided with
# the names of pins at the bottom right corner.
ax.text(0.02 * W + bar + 0.015 * W, 0.015 * H, "die %.0f × %.0f µm" % (W, H),
        fontsize=8, ha="left", va="center", color="white")
if TITLE:
    ax.set_title(TITLE, loc="left", fontsize=12, weight="bold", pad=34 + (60 if "T" in by_edge else 0))
NOTE = ("Each dot is one placed logic cell (tap, fill, decap and diode cells omitted). Block from the "
        "hierarchical names of the nets its registers drive,\npropagated through the logic between them; "
        "tb/floorplan_blocks.py.")
if MEMBERS:
    NOTE = ("Each dot is one placed logic cell (tap, fill, decap and diode cells omitted), coloured by the block "
            "fence (dashed) it was placed in; flow/fences.py.\nPins: port name at the die edge, blue input, "
            "orange output. tb/floorplan_blocks.py.")
ax.text(0, 1.008 + (0.075 if "T" in by_edge else 0), NOTE, transform=ax.transAxes, fontsize=7.5, color="#444444", va="bottom")
leg = ax.legend(loc="upper center", bbox_to_anchor=(0.5, -0.06 - (0.06 if "B" in by_edge else 0)), ncol=2, fontsize=8.5,
                markerscale=8, frameon=False)
fig.savefig(OUT, dpi=180, bbox_inches="tight")
print("wrote", OUT)
