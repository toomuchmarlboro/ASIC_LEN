"""Shared drawing style for the datasheet-style figures.

Used by tb/filing_diagrams_ds.py (block, logic and transistor diagrams) and
tb/wave_datasheet.py (timing diagrams). The look follows the drawing
conventions of semiconductor data sheets: black line art on white, bold
upper-case sans-serif labels, open-circle pins, small filled arrowheads,
dashed reference lines, a NOTES block inside the drawing and a small
drawing number at the lower right. No colour, no figure caption in the
image (the document that holds the figure captions it).

Figures are drawn at their printed size: coordinates are millimetres on a
page 165 mm (6.5 in) wide, type sizes are the printed point sizes, so a
figure placed at 100 % on an A4 page reads as drawn.
"""
import textwrap

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402
from matplotlib import font_manager  # noqa: E402
from matplotlib.patches import Circle, Polygon, Rectangle  # noqa: E402

MM = 1 / 25.4                      # inches per millimetre
PAGE_W = 165.0                     # printed width, mm
DPI = 600

INK = "#000000"
GREY = "#c4c4c4"                   # undefined / don't-care fill
LIGHT = "#ececec"

LW = 0.6                           # signal lines, pt
LW_BOX = 0.9                       # block outlines
LW_CHIP = 1.2                      # chip outline
LW_DASH = 0.45                     # reference and boundary lines

FS = 6.5                           # standard label, pt
FS_SMALL = 5.5
FS_NOTE = 5.5


def _font():
    for name in ("Liberation Sans", "Nimbus Sans", "Arial", "Helvetica"):
        try:
            path = font_manager.findfont(font_manager.FontProperties(family=name),
                                         fallback_to_default=False)
            if path:
                return name
        except Exception:
            continue
    return "DejaVu Sans"


FONT = _font()
plt.rcParams.update({
    "font.family": FONT,
    "font.weight": "bold",
    "font.size": FS,
    "lines.solid_capstyle": "butt",
    "lines.solid_joinstyle": "miter",
    "path.simplify": False,
})


def page(h_mm, w_mm=PAGE_W):
    """Figure of w x h mm with one axes in millimetre units, origin lower left."""
    fig = plt.figure(figsize=(w_mm * MM, h_mm * MM))
    ax = fig.add_axes([0, 0, 1, 1])
    ax.set_xlim(0, w_mm)
    ax.set_ylim(0, h_mm)
    ax.set_aspect("equal")
    ax.axis("off")
    return fig, ax


def save(fig, path):
    fig.savefig(path, dpi=DPI, facecolor="white")
    plt.close(fig)


def text(ax, x, y, s, size=FS, ha="left", va="center", weight="bold", **kw):
    return ax.text(x, y, s, fontsize=size, ha=ha, va=va, weight=weight,
                   color=INK, zorder=6, **kw)


def line(ax, pts, lw=LW, ls="-", z=3):
    xs, ys = zip(*pts)
    ax.plot(xs, ys, color=INK, lw=lw, ls=ls, zorder=z, solid_capstyle="butt",
            dash_capstyle="butt")


def dashed(ax, pts, lw=LW_DASH):
    xs, ys = zip(*pts)
    ax.plot(xs, ys, color=INK, lw=lw, dashes=(4, 3), zorder=2)


def pin(ax, x, y, r=0.85):
    """Open-circle pin."""
    ax.add_patch(Circle((x, y), r, fc="white", ec=INK, lw=LW, zorder=5))


def dot(ax, x, y, r=0.42):
    """Filled junction dot."""
    ax.add_patch(Circle((x, y), r, fc=INK, ec="none", zorder=5))


def bubble(ax, x, y, r=0.55):
    ax.add_patch(Circle((x, y), r, fc="white", ec=INK, lw=LW, zorder=5))


def head(ax, tip, direction, length=1.5, width=1.0):
    """Filled arrowhead with its tip at `tip`, pointing 'r', 'l', 'u' or 'd'."""
    x, y = tip
    h, w = length, width / 2
    pts = {"r": [(x, y), (x - h, y + w), (x - h, y - w)],
           "l": [(x, y), (x + h, y + w), (x + h, y - w)],
           "u": [(x, y), (x - w, y - h), (x + w, y - h)],
           "d": [(x, y), (x - w, y + h), (x + w, y + h)]}[direction]
    ax.add_patch(Polygon(pts, closed=True, fc=INK, ec=INK, lw=0.2, zorder=5))


def wire(ax, pts, end=None, start=None, lw=LW):
    """Polyline; optional arrowheads at the end and/or the start.
    The arrowhead direction follows the last (first) segment."""
    line(ax, pts, lw=lw)

    def d(a, b):
        (x0, y0), (x1, y1) = a, b
        if abs(x1 - x0) >= abs(y1 - y0):
            return "r" if x1 > x0 else "l"
        return "u" if y1 > y0 else "d"
    if end:
        head(ax, pts[-1], d(pts[-2], pts[-1]))
    if start:
        head(ax, pts[0], d(pts[1], pts[0]))


def box(ax, x0, y0, x1, y1, label=None, size=FS, rotate=False, lw=LW_BOX, fill="white"):
    ax.add_patch(Rectangle((x0, y0), x1 - x0, y1 - y0, fc=fill, ec=INK, lw=lw, zorder=4))
    if label:
        text(ax, (x0 + x1) / 2, (y0 + y1) / 2, label, size=size, ha="center", va="center",
             rotation=90 if rotate else 0, linespacing=1.05)


def bus_slash(ax, x, y, width_bits, vertical=False):
    """Bus-width mark: short slash across the line and the width beside it."""
    if vertical:
        line(ax, [(x - 0.8, y - 0.5), (x + 0.8, y + 0.5)], lw=LW)
        text(ax, x + 1.0, y, str(width_bits), size=FS_SMALL - 0.5, ha="left", va="center")
    else:
        line(ax, [(x - 0.5, y - 0.8), (x + 0.5, y + 0.8)], lw=LW)
        text(ax, x, y + 1.1, str(width_bits), size=FS_SMALL - 0.5, ha="center", va="bottom")


def notes(ax, x, y_top, items, width_chars=80, size=FS_NOTE, title="NOTES"):
    """NOTES block: title, then numbered items wrapped to width_chars, hanging indent.
    Returns the y of the bottom of the block."""
    lh = size * 0.3528 * 1.32          # line height in mm
    text(ax, x, y_top, title, size=size, va="top")
    y = y_top - lh
    for i, item in enumerate(items, 1):
        lines = textwrap.wrap(item, width_chars - 4)
        for j, ln in enumerate(lines):
            prefix = f"{i}." if j == 0 else ""
            text(ax, x, y, prefix, size=size, va="top")
            text(ax, x + 2.6, y, ln, size=size, va="top")
            y -= lh
    return y


def drawing_no(ax, x, y, s):
    """Small drawing number, rotated, at the lower right of the drawing."""
    text(ax, x, y, s, size=4.5, ha="center", va="bottom", rotation=90, weight="normal")
