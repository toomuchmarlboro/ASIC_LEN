#!/usr/bin/env python3
"""Render a VCD as a data-sheet style timing diagram (PNG, printed size).

The data-sheet counterpart of tb/wave2jpeg.py, which draws the ModelSim-style
figures and is not changed: same VCD reader, same signal lists
(tb/waves/*.txt), drawn as black line art on white, 165 mm wide (style in
tb/ds_style.py): bold upper-case names, slanted edges, buses as hexagon
segments with their value, undefined (X) in grey, high-Z as a mid-level
line, dashed cursors with their time and the interval between them, a time
axis, a NOTES block and a drawing number.

Where edges come closer than the drawing can resolve (a 24.576 MHz clock
over a millisecond), a trace is drawn as a dense band; a regular clock gets
its measured frequency written on the band.

Usage:
  wave_datasheet.py <file.vcd> <signals.txt> -o out.png [--from NS] [--to NS]
                    [--cursor NS ...] [--note TEXT ...] [--id DRAWING_NO]
"""
import argparse
import os
import re
import statistics
import sys
import textwrap

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import matplotlib.ticker  # noqa: E402
from matplotlib.patches import Polygon, Rectangle  # noqa: E402

import ds_style as S  # noqa: E402
from ds_style import dashed, drawing_no, head, line, notes, text  # noqa: E402
from wave2jpeg import fmt_bus, norm_bit, read_vcd, resolve, value_at  # noqa: E402

NX = 35.5            # right edge of the name column, mm
TX0, TX1 = 38.0, 160.0
ROW, AROW, GROW = 6.0, 18.0, 4.8
MARGIN = 1.5         # high / low level inside a row
SL = 0.5             # edge slant, mm
MINW = 0.9           # narrower segments are not given slanted edges
MINB = 1.2           # narrower bus segments are merged into a dense region
NOTE_FS, NOTE_W = S.FS_NOTE, 128


def parse_rows(path):
    rows = []
    for raw in open(path):
        ln = raw.split("#")[0].strip()
        if not ln:
            continue
        if ln.startswith("--"):
            rows.append(("div", ln[2:].strip()))
            continue
        parts = ln.split()
        rows.append(("sig", parts[0], parts[1] if len(parts) > 1 else None,
                     parts[2] if len(parts) > 2 else "hex"))
    return rows


def label_of(label):
    return label.upper().replace("(", " (")


UNITS = {"MHZ": "MHz", "KHZ": "kHz", "HZ": "Hz", "NS": "ns", "US": "µs", "MS": "ms", "PS": "ps"}


def heading_of(s):
    """Upper case, but units keep their case: 24.576 MHz, not MHZ."""
    return re.sub(r"(\d)\s*(MHZ|KHZ|HZ|NS|US|MS|PS)\b",
                  lambda m: m.group(1) + " " + UNITS[m.group(2)], s.upper())


def text_w(s, size=5):
    """Printed width in mm (bold digits 0.556 em, capitals about 0.72 em)."""
    em = size * 0.3528
    return sum((0.556 if c.isdigit() else 0.72 if c.isalpha() else 1.0 if c == "…" else 0.33) * em
               for c in s)


class Trace:
    def __init__(self, ax, t0, t1):
        self.ax, self.t0, self.t1 = ax, t0, t1

    def x(self, t):
        return TX0 + (t - self.t0) / (self.t1 - self.t0) * (TX1 - TX0)

    def segments(self, ch):
        """[(x_start, x_end, value, t_start, t_end)] clipped to the window."""
        t0, t1 = self.t0, self.t1
        segs, cur_t, cur_v = [], t0, value_at(ch, t0)
        for tt, vv in ch:
            if tt <= t0:
                continue
            if tt >= t1:
                break
            segs.append((cur_t, tt, cur_v))
            cur_t, cur_v = tt, vv
        segs.append((cur_t, t1, cur_v))
        return [(self.x(s), self.x(e), v, s, e) for s, e, v in segs]


# ------------------------------------------------------------------ 1-bit

def draw_bit(tr, segs, yt, yb, to_ns):
    ax = tr.ax
    hi, lo, mid = yt - MARGIN, yb + MARGIN, (yt + yb) / 2

    def level(v):
        b = norm_bit(v) if v else "x"
        return b, {"0": lo, "1": hi, "z": mid}.get(b)

    n = len(segs)
    wide = [(e - s) >= MINW for s, e, *_ in segs]
    i, prev = 0, None          # prev: (x, y) where the trace stopped, for joins
    pen = []

    def flush():
        nonlocal pen
        if len(pen) > 1:
            line(ax, pen)
        pen = []

    while i < n:
        s, e, v, ts, te = segs[i]
        if wide[i]:
            b, y = level(v)
            if b == "x":
                flush()
                ax.add_patch(Rectangle((s, lo), e - s, hi - lo, fc=S.GREY, ec="none", zorder=2))
                line(ax, [(s, hi), (e, hi)]); line(ax, [(s, lo), (e, lo)])
                prev = None
                i += 1
                continue
            pw = i > 0 and wide[i - 1] and level(segs[i - 1][2])[0] in "01z"
            nw = i + 1 < n and wide[i + 1] and level(segs[i + 1][2])[0] in "01z"
            yprev = level(segs[i - 1][2])[1] if i > 0 else None
            ynext = level(segs[i + 1][2])[1] if i + 1 < n else None
            xs = s + (SL / 2 if pw and yprev != y else 0)
            xe = e - (SL / 2 if nw and ynext != y else 0)
            if pw and pen:
                pen.append((xs, y))             # slanted edge from the last point
            else:
                flush()
                if prev is not None and prev[1] != y:
                    line(ax, [(s, prev[1]), (s, y)])
                pen = [(xs, y)]
            pen.append((xe, y))
            prev = (e, y)
            i += 1
            continue
        # a run of narrow segments
        j = i
        while j < n and not wide[j]:
            j += 1
        flush()
        rs, re = segs[i][0], segs[j - 1][1]
        count = j - i
        if count >= 3 and (re - rs) / count < 0.35:
            # dense band: a square wave at 0.5 mm pitch stands in for the edges
            ax.add_patch(Rectangle((rs, lo), re - rs, hi - lo, fc="white", ec="none", zorder=2))
            pts, x, up = [(rs, lo)], rs, True
            while x < re:
                xn = min(x + 0.25, re)
                yv = hi if up else lo
                pts += [(x, yv), (xn, yv)]
                x, up = xn, not up
            pts.append((re, lo))
            line(ax, pts, lw=0.3)
            line(ax, [(rs, lo), (rs, hi)]); line(ax, [(re, lo), (re, hi)])
            durs = [segs[k][4] - segs[k][3] for k in range(i + 1, j - 1)]
            if re - rs >= 20 and len(durs) >= 10:
                m = statistics.mean(durs)
                if m > 0 and statistics.pstdev(durs) / m < 0.12:
                    f = 1e9 / (2 * m * to_ns)
                    lab = f"{f / 1e6:.3f} MHz" if f >= 1e6 else f"{f / 1e3:.1f} kHz"
                    w = len(lab) * 1.05 + 2
                    cx = (rs + re) / 2
                    ax.add_patch(Rectangle((cx - w / 2, mid - 1.2), w, 2.4, fc="white",
                                           ec="none", zorder=5))
                    text(ax, cx, mid, lab, size=5, ha="center")
            prev = None
        else:
            # few or well-spaced edges: draw them as they are, vertical
            pts = []
            if prev is not None:
                pts.append(prev)
            for k in range(i, j):
                b, y = level(segs[k][2])
                if y is None:
                    y = mid
                pts += [(segs[k][0], y), (segs[k][1], y)]
            line(ax, pts)
            prev = pts[-1]
        i = j
    flush()


# ------------------------------------------------------------------ buses

def hexagon(ax, s, e, hi, lo, fill="white"):
    """Bus segment: slanted ends, square where the window cuts it."""
    mid = (hi + lo) / 2
    d = min(0.5, (e - s) / 2)
    left = [(s, lo), (s, hi)] if s <= TX0 + 1e-6 else [(s + d, lo), (s, mid), (s + d, hi)]
    right = [(e, hi), (e, lo)] if e >= TX1 - 1e-6 else [(e - d, hi), (e, mid), (e - d, lo)]
    ax.add_patch(Polygon(left + right, closed=True, fc=fill, ec=S.INK, lw=S.LW, zorder=3,
                         joinstyle="miter"))
    return d


def draw_bus(tr, segs, yt, yb, width, radix):
    ax = tr.ax
    hi, lo, mid = yt - MARGIN, yb + MARGIN, (yt + yb) / 2
    n, i = len(segs), 0
    while i < n:
        s, e, v, *_ = segs[i]
        if e - s >= MINB:
            txt = fmt_bus(v, width, radix) if v else "X"
            if txt == "Z":
                line(ax, [(s, mid), (e, mid)])
            else:
                d = hexagon(ax, s, e, hi, lo, fill=S.GREY if txt == "X" else "white")
                if txt != "X":
                    room = e - s - 2 * d - 0.6
                    short = txt[:4] + "…" + txt[-4:] if len(txt) > 9 else None
                    lab = txt if text_w(txt) <= room else (
                        short if short and text_w(short) <= room else None)
                    if lab:
                        text(ax, (s + e) / 2, mid, lab, size=5, ha="center")
            i += 1
            continue
        j = i
        while j < n and segs[j][1] - segs[j][0] < MINB:
            j += 1
        rs, re = segs[i][0], segs[j - 1][1]
        hexagon(ax, rs, re, hi, lo)
        last = rs
        for k in range(i + 1, j):
            x = segs[k][0]
            if x - last >= 0.6 and re - x >= 0.4:
                line(ax, [(x - 0.25, hi), (x + 0.25, lo)])
                line(ax, [(x - 0.25, lo), (x + 0.25, hi)])
                last = x
        i = j


# ------------------------------------------------------------------ analog

def draw_analog(tr, segs, yt, yb):
    ax = tr.ax
    vals = []
    for s, e, v, *_ in segs:
        b = "".join(norm_bit(c) for c in (v or "x"))
        vals.append(None if any(c in "xz" for c in b) else int(b, 2))
    good = [v for v in vals if v is not None]
    vmin, vmax = (min(good), max(good)) if good else (0, 1)
    rng = (vmax - vmin) or 1
    ytop, ybot = yt - 2.0, yb + 2.0
    pts = []
    for (s, e, *_), v in zip(segs, vals):
        y = ybot if v is None else ybot + (v - vmin) / rng * (ytop - ybot)
        pts += [(s, y), (e, y)]
    line(ax, [(TX0, ybot), (TX1, ybot)], lw=0.3)
    line(ax, pts)
    text(ax, TX0 - 0.8, ytop, str(vmax), size=5, ha="right", weight="normal")
    text(ax, TX0 - 0.8, ybot, str(vmin), size=5, ha="right", weight="normal")


# ------------------------------------------------------------------ main

def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("vcd")
    ap.add_argument("signals")
    ap.add_argument("-o", "--out", required=True)
    ap.add_argument("--from", dest="t0", type=float, default=None, help="window start, ns")
    ap.add_argument("--to", dest="t1", type=float, default=None, help="window end, ns")
    ap.add_argument("--cursor", type=float, action="append", default=[], help="cursor time, ns")
    ap.add_argument("--note", action="append", default=[], help="a NOTES item")
    ap.add_argument("--id", default="", help="drawing number, printed small at the lower right")
    a = ap.parse_args()

    rows = parse_rows(a.signals)
    specs = [r[1] for r in rows if r[0] == "sig"]
    keys = set(sp.split(".")[-1].split("[")[0] for sp in specs)
    ts_fs, sigs = read_vcd(a.vcd, lambda n: n.split(".")[-1].split("[")[0] in keys or n in specs)
    to_ns = ts_fs / 1e6
    all_t = [t for _, (_, ch) in sigs.items() for t, _ in ch]
    t0 = a.t0 / to_ns if a.t0 is not None else 0
    t1 = a.t1 / to_ns if a.t1 is not None else (max(all_t) if all_t else 1)

    # page height from the content
    heights = [GROW if r[0] == "div" else AROW if r[3] == "analog" else ROW for r in rows]
    header = 10.0 if len(a.cursor) > 1 else 5.0 if a.cursor else 2.0
    lh = NOTE_FS * 0.3528 * 1.32
    n_note = (1 + sum(len(textwrap.wrap(t, NOTE_W - 4)) for t in a.note)) if a.note else 0
    H = 3 + header + sum(heights) + 13 + n_note * lh + 3
    fig, ax = S.page(H)
    tr = Trace(ax, t0, t1)

    y = H - 3 - header
    y_rows_top = y
    for r, h in zip(rows, heights):
        yt, yb = y, y - h
        if r[0] == "div":
            text(ax, 2, (yt + yb) / 2 - 0.4, heading_of(r[1]), size=5.5,
                 bbox=dict(fc="white", ec="none", pad=0.8))
        else:
            _, spec, label, radix = r
            full = resolve(spec, sigs)
            width, ch = sigs[full]
            text(ax, NX, (yt + yb) / 2, label_of(label or full.split(".")[-1]), size=6, ha="right")
            segs = tr.segments(ch)
            if radix == "analog":
                draw_analog(tr, segs, yt, yb)
            elif width == 1:
                draw_bit(tr, segs, yt, yb, to_ns)
            else:
                draw_bus(tr, segs, yt, yb, width, radix)
        y = yb

    # time axis
    span_ns = (t1 - t0) * to_ns
    unit, div = ("ms", 1e6) if span_ns >= 1e7 else ("µs", 1e3) if span_ns >= 1e5 else ("ns", 1.0)
    ya = y - 1.5
    line(ax, [(TX0, ya), (TX1, ya)])
    lo_u, hi_u = t0 * to_ns / div, t1 * to_ns / div
    loc = matplotlib.ticker.MaxNLocator(nbins=7, steps=[1, 2, 2.5, 5, 10])
    for tv in loc.tick_values(lo_u, hi_u):
        if lo_u - 1e-9 <= tv <= hi_u + 1e-9:
            xt = tr.x(tv * div / to_ns)
            line(ax, [(xt, ya), (xt, ya - 1.0)])
            text(ax, xt, ya - 1.6, "%g" % round(tv, 6), size=5.5, ha="center", va="top", weight="normal")
    text(ax, (TX0 + TX1) / 2, ya - 5.2, f"TIME ({unit})", size=5.5, ha="center", va="top")

    # cursors, their times and the intervals between them
    cur = sorted(a.cursor)
    for c in cur:
        xc = tr.x(c / to_ns)
        dashed(ax, [(xc, y_rows_top + 1.0), (xc, ya)])
        val = c / div
        lab = ("{:,.1f}".format(val).replace(",", " ") if unit == "ns" else "%g" % round(val, 4)) + f" {unit}"
        text(ax, xc, H - 3.2, lab, size=5, ha="center", va="top")
    for c0, c1 in zip(cur, cur[1:]):
        x0, x1 = tr.x(c0 / to_ns), tr.x(c1 / to_ns)
        if x1 - x0 >= 8:
            yd = H - 3 - 6.2
            line(ax, [(x0, yd), (x1, yd)])
            head(ax, (x0, yd), "l", length=1.2, width=0.8)
            head(ax, (x1, yd), "r", length=1.2, width=0.8)
            dt = (c1 - c0) / div
            dl = (("%.1f" % dt) if unit == "ns" else "%g" % round(dt, 4)) + f" {unit}"
            text(ax, (x0 + x1) / 2, yd + 0.6, dl, size=5, ha="center", va="bottom")

    if a.note:
        notes(ax, 4, ya - 9.0, a.note, width_chars=NOTE_W, size=NOTE_FS)
    if a.id:
        drawing_no(ax, 163.6, 1.0, a.id)
    S.save(fig, a.out)
    print(f"wrote {a.out}  ({len(specs)} signals, {t0 * to_ns:g} to {t1 * to_ns:g} ns, {H:.0f} mm tall)")


if __name__ == "__main__":
    main()
