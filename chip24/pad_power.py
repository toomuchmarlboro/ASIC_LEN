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

SPACE = {"met3": 300, "met4": 450, "met5": 1600}   # dbu (nm), with margin
# met4: 0.4 um next to met4 wider than 3 um (met4.5b), the core ring being 10 um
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
    vias = []     # (box, net): via shapes, to tell a connected tab from a stub
    via_pads = {"met3": [], "met4": [], "met5": []}   # metal of existing vias
    rings = {}
    for net in block.getNets():
        for sw in net.getSWires():
            for sb in sw.getWires():
                if sb.isVia():
                    v = sb.getTechVia() or sb.getBlockVia()
                    bottom = v.getBottomLayer().getName() if v else ""
                    if bottom == "met3":   # only a met3 -> met4 via ties a met3 tab strap
                        vias.append(((sb.xMin(), sb.yMin(), sb.xMax(), sb.yMax()), net.getName()))
                    # The via's metal pads count in the clearance checks too:
                    # run chip24p put new via stacks 0.04 um from pdngen's
                    # (Magic met4.2, KLayout via4.2 / m4.2, 10 XOR differences).
                    if v:
                        ox, oy = sb.getViaXY()
                        for g in v.getBoxes():
                            lay = g.getTechLayer().getName()
                            if lay in shapes:
                                box = (ox + g.xMin(), oy + g.yMin(), ox + g.xMax(), oy + g.yMax())
                                shapes[lay].append((box, net.getName()))
                                via_pads[lay].append(box)
                    continue
                lay = sb.getTechLayer().getName()
                box = (sb.xMin(), sb.yMin(), sb.xMax(), sb.yMax())
                if lay in shapes:
                    shapes[lay].append((box, net.getName()))
                if sb.getWireShapeType() == "RING" and lay == "met5":
                    rings.setdefault(net.getName(), []).append(box)

    def clear(lay, box, net):
        return all(n == net or not overlaps(box, b, SPACE[lay]) for b, n in shapes[lay])

    def clear_any(lay, box, net):
        """For a via pad: it may overlap shapes of its own net (they merge),
        but must keep the spacing from every shape it does not overlap,
        whatever the net; a 0.04 um gap to its own net is a DRC error too.
        It must not overlap or come near another via of any net, either:
        Magic merges overlapping via arrays and redraws their cuts on its
        own grid, so the Magic and KLayout GDSII differ (runs chip24p and
        chip24r: 10 XOR differences where a new stack overlapped pdngen's
        via4 array at x 3180 and 4562, and via4.2 at x 1641)."""
        for b in via_pads[lay]:
            if overlaps(box, b, SPACE[lay]):
                return False
        for b, n in shapes[lay]:
            if overlaps(box, b):
                if n != net:
                    return False
            elif overlaps(box, b, SPACE[lay]):
                return False
        return True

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
            # (second filing: only if that met3 crosses the ring AND has a via
            # of its net there; pdngen sometimes leaves a stub with no via)
            def tied(b):
                cross = (max(b[0], ring[0]), max(b[1], ring[1]), min(b[2], ring[2]), min(b[3], ring[3]))
                return cross[0] < cross[2] and cross[1] < cross[3] and \
                    any(n == net.getName() and overlaps(v, cross) for v, n in vias)
            if any(n == net.getName() and overlaps(b, tab) and tied(b) for b, n in shapes["met3"]):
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
                hit = [(n, b) for b, n in shapes["met3"]
                       if n != net.getName() and overlaps(strap, b, SPACE["met3"])][:3]
                raise SystemExit("[ERROR] met3 strap from %s/%s %s would short another net: %s"
                                 % (inst.getName(), pin, strap, hit))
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
                    if clear_any("met4", m4, net.getName()):
                        shapes["met4"].append((m4, net.getName()))
                        via_pads["met4"].append(m4)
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
    # second filing: eight clamped3 pads (chip24/pads.py), not four
    n_pads = sum(1 for i in block.getInsts() if "clamped3" in i.getMaster().getName())
    if n_done + n_straps != 2 * n_pads:
        raise SystemExit("[ERROR] expected %d tabs (%d clamped3 pads x 2)" % (2 * n_pads, n_pads))


if __name__ == "__main__":
    main()
