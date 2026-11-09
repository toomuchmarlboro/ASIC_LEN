#!/usr/bin/env python3
"""Tie the core-supply tabs of the clamped3 power pads to the core ring.

Run by UATR.PadPowerStraps (chip/chip_flow.py) right after the power grid,
under `openroad -python`.

Each sky130_ef_io__v{cc,ss}d_lvc_clamped3_pad brings both core supplies out
on its core side as met3 tabs (VCCD1, VSSD1). pdngen's -connect_to_pads joined
only some of them to the core ring (run dev2, notes/padring.md); this step
joins the others: a met3 strap the width of the tab, straight
from the tab across the core ring, and a via3 + via4 array where it crosses
the ring segment of its own net (met5 on the top and bottom sides, where the
clamped3 pads are). Every shape is checked against nearby shapes of other
nets first; a via that would come too close is left out, and a strap that
would short is an error.
"""

import click
import odb
from reader import click_odb

SPACE = {"met3": 300, "met4": 300, "met5": 1600}   # dbu (nm), with margin
VIA_PITCH = 2000                                   # dbu; via4 0.8 + 0.8 spacing


def xform(inst, r):
    ox, oy = inst.getOrigin()
    f = {"R0": lambda x, y: (x, y), "R90": lambda x, y: (-y, x), "R180": lambda x, y: (-x, -y),
         "R270": lambda x, y: (y, -x), "MX": lambda x, y: (x, -y), "MY": lambda x, y: (-x, y)}[inst.getOrient()]
    a, c = f(r.xMin(), r.yMin()), f(r.xMax(), r.yMax())
    return (min(a[0], c[0]) + ox, min(a[1], c[1]) + oy, max(a[0], c[0]) + ox, max(a[1], c[1]) + oy)


def overlaps(a, b, gap=0):
    return a[0] < b[2] + gap and b[0] < a[2] + gap and a[1] < b[3] + gap and b[1] < a[3] + gap


@click.command()
@click_odb
def main(reader):
    block = reader.block
    tech = reader.tech
    die = block.getDieArea()
    mid_y = (die.yMin() + die.yMax()) // 2
    via34 = tech.findVia("M3M4_PR")
    via45 = tech.findVia("M4M5_PR")
    met3, met4 = tech.findLayer("met3"), tech.findLayer("met4")

    # Every special-wire shape by layer, with its net, for the clash checks.
    shapes = {"met3": [], "met4": [], "met5": []}
    rings = {}
    for net in block.getNets():
        for sw in net.getSWires():
            for sb in sw.getWires():
                if sb.isVia():
                    continue
                lay = sb.getTechLayer().getName()
                box = (sb.xMin(), sb.yMin(), sb.xMax(), sb.yMax())
                if lay in shapes:
                    shapes[lay].append((box, net.getName()))
                if sb.getWireShapeType() == "RING" and lay == "met5":
                    rings.setdefault(net.getName(), []).append(box)

    def clear(lay, box, net):
        return all(n == net or not overlaps(box, b, SPACE[lay]) for b, n in shapes[lay])

    n_straps = n_vias = n_skipped = n_done = 0
    for inst in block.getInsts():
        if "clamped3" not in inst.getMaster().getName():
            continue
        top = inst.getBBox().yMin() > mid_y
        for pin in ("VCCD1", "VSSD1"):
            it = inst.findITerm(pin)
            net = it.getNet()
            rects = [xform(inst, g) for mp in it.getMTerm().getMPins() for g in mp.getGeometry()
                     if g.getTechLayer().getName() == "met3"]
            # The tab: the rectangle reaching furthest toward the core.
            tab = min(rects, key=lambda r: r[1]) if top else max(rects, key=lambda r: r[3])
            ring = (max if top else min)(rings[net.getName()], key=lambda r: r[1])
            # Tabs pdngen has already strapped to the ring are left alone: a
            # second via array on top of pdngen's makes Magic merge the two
            # and redraw the cuts on its own grid, while KLayout writes each
            # via as defined, so the two GDSII would differ (XOR, xortest2).
            if any(n == net.getName() and overlaps(b, tab) for b, n in shapes["met3"]):
                n_done += 1
                continue
            if top:
                strap = (tab[0], ring[1], tab[2], min(tab[1] + 1000, tab[3]))
            else:
                strap = (tab[0], max(tab[3] - 1000, tab[1]), tab[2], ring[3])
            # odb stores a wire as a centre line, so it refuses (returns None
            # for) a box with an odd width or height in dbu; trim 5 nm, one
            # manufacturing-grid step, off such a side.
            strap = (strap[0], strap[1], strap[2] - 5 * ((strap[2] - strap[0]) % 2),
                     strap[3] - 5 * ((strap[3] - strap[1]) % 2))
            if not clear("met3", strap, net.getName()):
                raise SystemExit("[ERROR] met3 strap from %s/%s would short another net" % (inst.getName(), pin))
            sw = odb.dbSWire_create(net, "ROUTED")
            if odb.dbSBox_create(sw, met3, *strap, "STRIPE") is None:
                raise SystemExit("[ERROR] odb refused the strap %s for %s/%s" % (strap, inst.getName(), pin))
            shapes["met3"].append((strap, net.getName()))
            n_straps += 1
            # Via stack where the strap crosses its own ring segment.
            x0, x1 = max(strap[0], ring[0]) + 1000, min(strap[2], ring[2]) - 1000
            y0, y1 = ring[1] + 1000, ring[3] - 1000
            y = y0 + 710
            while y <= y1 - 710:
                x = x0 + 710
                while x <= x1 - 710:
                    m4 = (x - 590, y - 590, x + 590, y + 590)
                    if clear("met4", m4, net.getName()):
                        for via in (via34, via45):
                            if odb.dbSBox_create(sw, via, x, y, "STRIPE") is None:
                                raise SystemExit("[ERROR] odb refused a via at (%d, %d)" % (x, y))
                        n_vias += 1
                    else:
                        n_skipped += 1
                    x += VIA_PITCH
                y += VIA_PITCH
    print("[INFO UATR] %d tabs already strapped by pdngen, %d pad straps added, %d via stacks, "
          "%d via sites skipped for clearance" % (n_done, n_straps, n_vias, n_skipped))
    if n_done + n_straps != 8:
        raise SystemExit("[ERROR] expected 8 tabs (4 clamped3 pads x 2)")


if __name__ == "__main__":
    main()
