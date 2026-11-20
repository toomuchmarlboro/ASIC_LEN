#!/usr/bin/env python3
"""Fence every RTL block into its own rectangle of the core, or remove the fences.

Run by the UATR.CreateFences and UATR.RemoveFences steps in flow/uatr_flow.py,
under `openroad -python`. Why and how: notes/fences.md.

create  Runs after the first, unfenced, global placement. Attributes every
        standard cell to its block (flow/blocks.py), cuts the core into one
        rectangle per block by the slicing plan LAYOUT below (rectangle area
        in proportion to the block's synthesised cell area), makes one region
        + group per block, and moves each block's cells into its rectangle.
        The move is a recursive bisection of the fence by the placer's
        positions, so cells the placer put together stay together and the
        fence fills evenly. The detailed placer
        then legalises them inside their fences.

        OpenROAD's global placer is not run with fences: it only honours
        fences tied to power domains, and with 18 of them it did not converge
        (run fencetest2, notes/fences.md).

remove  Deletes the groups and regions. Cells stay where they are. Done before
        antenna repair, whose diode legaliser runs inside OpenROAD and cannot
        be told which fence a new diode belongs to.
"""

import json
import os
import sys

import click
import odb
from reader import click_odb

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from blocks import BLOCKS, GLUE, attribute  # noqa: E402

# Slicing plan. ("H", [...]) splits left to right, ("V", [...]) top to bottom.
# Neighbours are the blocks that talk most: the TDM receivers feed the merges,
# the merges feed the formatter, the formatter writes the FIFO along its whole
# left edge, the UDP core reads it, and the Ethernet and I2C blocks sit under
# the audio path.
LAYOUT = ("H", [
    ("V", [
        ("H", ["u_rx_a", "u_rx_b", "u_rx_c"]),
        ("H", ["u_master", "u_merge", "u_merge_c"]),
        "u_fmt",
        ("V", [
            ("H", ["u_udp", "u_arp", GLUE]),
            ("H", ["u_udp_rx", "u_rmii_rx", "u_rmii"]),
        ]),
        ("H", [
            ("V", ["u_i2c_master", "u_adau_sequencer"]),
            ("V", ["u_i2c_master_2", "u_adau_sequencer_2"]),
            "u_clkmon",   # 2nd filing: ring oscillator monitor
        ]),
    ]),
    "u_fifo",
])

GAP_UM = 8.0          # empty channel between neighbouring fences
MARGIN_UM = 4.0       # between the fences and the core edge
MIN_WEIGHT_UM2 = 3000.0  # so the LRCLK generator (about 600 um2) is not a sliver

# Second filing (chip24, --layout bands): four full-width bands, one per
# function, top to bottom: audio (under the audio pins on N), the FIFO, the
# Ethernet blocks, ADC control and the clock monitor. Every block under
# BANDS_MIN_WEIGHT_UM2 gets that weight, so the small blocks in a band have
# equal widths and the bands read as tidy rows.
LAYOUT_BANDS = ("V", [
    ("H", ["u_rx_a", "u_rx_b", "u_rx_c", "u_master", "u_merge", "u_merge_c", "u_fmt"]),
    "u_fifo",
    ("H", ["u_udp", "u_udp_rx", "u_arp", "u_rmii", "u_rmii_rx", GLUE]),
    ("H", ["u_i2c_master", "u_adau_sequencer", "u_i2c_master_2", "u_adau_sequencer_2",
           "u_clkmon"]),
])
BANDS_MIN_WEIGHT_UM2 = 30000.0


def leaves(node):
    if isinstance(node, str):
        return [node]
    return [x for child in node[1] for x in leaves(child)]


def weight(node, area):
    return sum(max(area.get(b, 0.0), MIN_WEIGHT_UM2) for b in leaves(node))


def cut(node, x0, y0, x1, y1, area, gap, out):
    """Slice (x0, y0)-(x1, y1) among the node's children by weight."""
    if isinstance(node, str):
        out[node] = (x0, y0, x1, y1)
        return
    kind, children = node
    ws = [weight(c, area) for c in children]
    total = sum(ws)
    span = (x1 - x0) if kind == "H" else (y1 - y0)
    free = span - gap * (len(children) - 1)
    pos = x0 if kind == "H" else y1          # H: left to right; V: top down
    for c, w in zip(children, ws):
        size = free * w / total
        if kind == "H":
            cut(c, pos, y0, pos + size, y1, area, gap, out)
            pos += size + gap
        else:
            cut(c, x0, pos - size, x1, pos, area, gap, out)
            pos -= size + gap


def cell_insts(block):
    """Standard cells the placer moves: not taps, endcaps, fill or fixed."""
    for inst in block.getInsts():
        if inst.getMaster().getType() != "CORE":
            continue
        if inst.getPlacementStatus() in ("FIXED", "COVER", "LOCKED"):
            continue
        yield inst


def pad_tie(inst):
    """A tie cell whose output drives only pad cells (chip24: the DM, INP_DIS
    and other static pins of the I/O ring). Left out of every fence and put
    next to its pad by place_pad_ties; fenced as glue it sat up to 9 mm away
    (run chip24c)."""
    if "conb" not in inst.getMaster().getName():
        return False
    loads = [it for o in inst.getITerms() if o.isOutputSignal() and o.getNet()
             for it in o.getNet().getITerms() if it.getInst().getName() != inst.getName()]
    return bool(loads) and all(it.getInst().getMaster().isPad() for it in loads)


def place_pad_ties(block, inset_um=6):
    """Put each pad tie cell just inside the core edge, next to the pin of the
    pad it drives. No global placement runs after the fences are made, so a
    tie cell left where the first (I/O-blind) placement put it stays there:
    in run chip24e about 400 of them sat in the west column, up to 8.5 mm from
    their pads, and their wires along the pad ring made 337 of the 342
    routing violations. Detailed placement legalises them later."""
    core = block.getCoreArea()
    d = int(inset_um * block.getDefUnits())
    n = 0
    for inst in block.getInsts():
        if inst.getMaster().getType() != "CORE" or not pad_tie(inst):
            continue
        pin = next(it for o in inst.getITerms() if o.isOutputSignal() and o.getNet()
                   for it in o.getNet().getITerms() if it.getInst().getMaster().isPad())
        b = pin.getBBox()
        x, y = (b.xMin() + b.xMax()) // 2, (b.yMin() + b.yMax()) // 2
        m = inst.getMaster()
        x = min(max(x, core.xMin() + d), core.xMax() - d - m.getWidth())
        y = min(max(y, core.yMin() + d), core.yMax() - d - m.getHeight())
        inst.setLocation(int(x), int(y))
        inst.setPlacementStatus("PLACED")
        n += 1
    return n


def move_into(cells, x0, y0, x1, y1):
    """Spread the cells evenly over the fence, keeping the placer's
    neighbourhoods: recursive bisection. Split the rectangle across its longer
    side, send each cell to the side its current position is on (by rank, in
    proportion to the two areas), and repeat in each half. Cells that were
    close stay close, and every part of the fence ends up equally full."""
    pos = {}
    for i in cells:
        b = i.getBBox()
        pos[i.getName()] = ((b.xMin() + b.xMax()) / 2, (b.yMin() + b.yMax()) / 2)
    stack = [(list(cells), x0, y0, x1, y1)]
    while stack:
        group, a0, b0, a1, b1 = stack.pop()
        if len(group) <= 4 or (a1 - a0) < 4000 or (b1 - b0) < 6000:
            k = len(group)
            for j, i in enumerate(sorted(group, key=lambda i: pos[i.getName()][0])):
                m = i.getMaster()
                x = a0 + (j + 0.5) / k * (a1 - a0) - m.getWidth() / 2
                y = (b0 + b1) / 2 - m.getHeight() / 2
                i.setLocation(int(min(max(x, x0), x1 - m.getWidth())),
                              int(min(max(y, y0), y1 - m.getHeight())))
                i.setPlacementStatus("PLACED")
            continue
        horizontal = (a1 - a0) >= (b1 - b0)
        axis = 0 if horizontal else 1
        group.sort(key=lambda i: pos[i.getName()][axis])
        h = len(group) // 2
        if horizontal:
            mid = a0 + (a1 - a0) * h / len(group)
            stack.append((group[:h], a0, b0, mid, b1))
            stack.append((group[h:], mid, b0, a1, b1))
        else:
            mid = b0 + (b1 - b0) * h / len(group)
            stack.append((group[:h], a0, b0, a1, mid))
            stack.append((group[h:], a0, mid, a1, b1))


@click.group()
def cli():
    pass


@click.command("create")
@click.option("--report", default=None, help="Write the fence table as JSON here")
@click.option("--layout", "layout_name", default="slices", type=click.Choice(["slices", "bands"]),
              help="slices: LAYOUT (first filing); bands: LAYOUT_BANDS (second filing)")
@click.option("--plan", "plan_path", default=None,
              help="floorplan.json (chip24/floorplan.py): take each block's fence from its "
              "'fences' list, in die coordinates, instead of slicing")
@click.option("--area", default=None, help="x0,y0,x1,y1 in um: slice the fences from this "
              "rectangle instead of the core (keeps them off macros)")
@click_odb
def create(reader, report, layout_name, plan_path, area):
    global MIN_WEIGHT_UM2
    area_rect = area
    layout = LAYOUT
    if layout_name == "bands":
        layout, MIN_WEIGHT_UM2 = LAYOUT_BANDS, BANDS_MIN_WEIGHT_UM2
    block = reader.block
    dbu = block.getDefUnits()
    insts = [i for i in cell_insts(block) if not pad_tie(i)]
    names = [i.getName() for i in insts]
    by_name = {i.getName(): i for i in insts}

    nets = []
    for net in block.getNets():
        if net.getSigType() in ("POWER", "GROUND"):
            continue
        d, s = [], []
        for it in net.getITerms():
            n = it.getInst().getName()
            if n not in by_name:
                continue
            if it.isOutputSignal():
                d.append(n)
            elif it.isInputSignal():
                s.append(n)
        nets.append((net.getName(), d, s))
    owner = attribute(names, nets)

    area = {}
    for n, b in owner.items():
        m = by_name[n].getMaster()
        area[b] = area.get(b, 0.0) + m.getWidth() * m.getHeight() / dbu / dbu
    plan = json.load(open(plan_path))["fences"] if plan_path else None
    known = {f["block"] for f in plan} if plan else set(leaves(layout))
    missing = set(area) - known
    if missing:
        raise SystemExit("blocks with cells but no place in LAYOUT: %s" % sorted(missing))

    core = block.getCoreArea()
    rows = list(block.getRows())
    site_w = rows[0].getSite().getWidth()
    row_h = rows[0].getSite().getHeight()
    ox, oy = rows[0].getOrigin()
    oy = min(r.getOrigin()[1] for r in rows)
    m = MARGIN_UM * dbu
    rects = {}
    if area_rect:
        ax0, ay0, ax1, ay1 = (int(float(v) * dbu) for v in area_rect.split(","))
    else:
        ax0, ay0, ax1, ay1 = core.xMin(), core.yMin(), core.xMax(), core.yMax()
    if plan:
        for f in plan:
            rects[f["block"]] = tuple(int(round(f[k] * dbu)) for k in ("x0", "y0", "x1", "y1"))
    else:
        cut(layout, ax0 + m, ay0 + m, ax1 - m, ay1 - m, area, GAP_UM * dbu, rects)

    def snap(v, origin, step):
        return origin + int(round((v - origin) / step)) * step

    table = []
    for b, (x0, y0, x1, y1) in rects.items():
        x0, x1 = snap(x0, ox, site_w), snap(x1, ox, site_w)
        y0, y1 = snap(y0, oy, row_h), snap(y1, oy, row_h)
        region = odb.dbRegion_create(block, "uatr_" + b)
        odb.dbBox_create(region, x0, y0, x1, y1)
        group = odb.dbGroup_create(region, "uatr_" + b)
        cells = [by_name[n] for n, o in owner.items() if o == b]
        for inst in cells:
            group.addInst(inst)
        move_into(cells, x0, y0, x1, y1)
        fence_um2 = (x1 - x0) * (y1 - y0) / dbu / dbu
        table.append({
            "block": b, "cells": len(cells), "cell_area_um2": round(area.get(b, 0.0)),
            "x0": x0 / dbu, "y0": y0 / dbu, "x1": x1 / dbu, "y1": y1 / dbu,
            "fence_area_um2": round(fence_um2),
            "utilisation": round(area.get(b, 0.0) / fence_um2, 3),
        })

    table.sort(key=lambda r: -r["cell_area_um2"])
    print("[INFO UATR] %d cells fenced into %d blocks" % (len(insts), len(table)))
    print("[INFO UATR] %d pad tie cells placed next to their pads" % place_pad_ties(block))
    for r in table:
        print("[INFO UATR] %-20s %6d cells %8d um2 in (%7.1f %7.1f)-(%7.1f %7.1f) util %.2f"
              % (r["block"], r["cells"], r["cell_area_um2"], r["x0"], r["y0"], r["x1"], r["y1"],
                 r["utilisation"]))
    if report:
        json.dump(table, open(report, "w"), indent=1)


@click.command("remove")
@click.option("--members", default=None, help="Write {cell: block} of every fenced cell here first")
@click_odb
def remove(reader, members):
    block = reader.block
    n = 0
    if members:
        json.dump({i.getName(): g.getName()[len("uatr_"):]
                   for g in block.getGroups() if g.getName().startswith("uatr_")
                   for i in g.getInsts()}, open(members, "w"))
    for g in list(block.getGroups()):
        if g.getName().startswith("uatr_"):
            odb.dbGroup_destroy(g)
            n += 1
    for r in list(block.getRegions()):
        if r.getName().startswith("uatr_"):
            odb.dbRegion_destroy(r)
    print("[INFO UATR] removed %d fences" % n)


cli.add_command(create)
cli.add_command(remove)

if __name__ == "__main__":
    cli()
