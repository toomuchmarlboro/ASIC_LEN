#!/usr/bin/env python3
"""Which of the chip's Magic DRC errors are ours?

    python3 chip/pad_drc_check.py <chip drc_violations.magic.rpt> <ring_drc.rpt>

ring_drc.rpt is Magic DRC (chip/magic_drc.tcl) of the chip's I/O ring
alone, cells exactly as placed and abutted (chip/ring_only.py): the errors
the SkyWater cells report by themselves. chip/check_pad_drc.sh runs it all.
An error box in the chip report is the cells' own if a box of the same rule
in the ring-only report overlaps it.
Everything else is ours: core, routing, power grid, pad straps, or something
we placed next to a cell. Exit status 0 only if nothing is ours.
notes/padring.md.
"""

import collections
import re
import sys

GRID = 10.0   # um, bucket size of the spatial index
TOL = 0.01    # um


def read(path):
    out = collections.defaultdict(list)
    rule = None
    for line in open(path):
        line = line.rstrip()
        m = re.match(r"\s*([\d.]+)um ([\d.]+)um ([\d.]+)um ([\d.]+)um", line)
        if m:
            out[rule].append(tuple(map(float, m.groups())))
        elif line and not line.startswith("-") and not line.startswith("[INFO]") and line != "chip_top":
            rule = line
    return out


def buckets(b):
    for i in range(int(b[0] // GRID), int(b[2] // GRID) + 1):
        for j in range(int(b[1] // GRID), int(b[3] // GRID) + 1):
            yield i, j


def ours(chip, ring):
    """{rule: [box]} of the chip's errors that the ring-only report does not
    have: same rule, overlapping box."""
    index = collections.defaultdict(list)
    for rule, boxes in ring.items():
        for b in boxes:
            for k in buckets(b):
                index[(rule, k)].append(b)
    out = collections.defaultdict(list)
    for rule, boxes in chip.items():
        for b in boxes:
            if not any(b[0] < g[2] + TOL and g[0] < b[2] + TOL and b[1] < g[3] + TOL and g[1] < b[3] + TOL
                       for k in buckets(b) for g in index.get((rule, k), ())):
                out[rule].append(b)
    return out


def main():
    chip, ring = read(sys.argv[1]), read(sys.argv[2])
    mine = ours(chip, ring)
    n_chip = sum(len(v) for v in chip.values())
    n_ring = sum(len(v) for v in ring.values())
    n_ours = sum(len(v) for v in mine.values())
    print("chip: %d error boxes; I/O ring alone: %d; ours: %d" % (n_chip, n_ring, n_ours))
    for rule, v in sorted(mine.items(), key=lambda x: -len(x[1])):
        print("  %6d  %s   e.g. %s" % (len(v), rule, " ".join("%.3f" % c for c in v[0])))
    sys.exit(0 if n_ours == 0 else 1)


if __name__ == "__main__":
    main()
