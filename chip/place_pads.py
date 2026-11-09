#!/usr/bin/env python3
"""Place the I/O ring and the core, and put the chip pins on the bond pads.

Run by UATR.PlacePads (chip/chip_flow.py) after the floorplan and power
connections, under `openroad -python`. Inputs come from chip/pads.py:

  placement.json  instance, x, y (um, lower left of the placed outline), orient
  pins.json       chip pin -> [[pad instance, pad pin], ...]

Every ring cell and the core are FIRM: nothing later moves them. Each chip
pin becomes a pin shape on the bond-pad metal (met5) of its pad, so the
layout is labelled where a bond wire would land. The nets of those pins and
the two analogue buses that run through the ring are marked special: they
are complete by abutment, and the router must not touch them.
"""

import json

import click
import odb
from reader import click_odb



@click.command()
@click.option("--placement", required=True)
@click.option("--pins", required=True)
@click_odb
def main(reader, placement, pins):
    block = reader.block
    dbu = block.getDefUnits()
    um = lambda v: int(round(v * dbu))  # noqa: E731

    bad = 0
    for p in json.load(open(placement)):
        inst = block.findInst(p["inst"])
        if inst is None:
            raise SystemExit("[ERROR] %s is in placement.json but not in the netlist" % p["inst"])
        inst.setOrient(p["orient"])
        inst.setLocation(um(p["x"]), um(p["y"]))
        inst.setPlacementStatus("FIRM")
        b = inst.getBBox()
        if (b.xMin(), b.yMin()) != (um(p["x"]), um(p["y"])):
            bad += 1
            print("[WARNING] %s placed at (%d, %d), wanted (%d, %d)"
                  % (p["inst"], b.xMin(), b.yMin(), um(p["x"]), um(p["y"])))
    print("[INFO UATR] placed %d ring cells and the core; %d off target" % (len(json.load(open(placement))), bad))
    if bad:
        raise SystemExit(1)

    met5 = reader.tech.findLayer("met5")
    n_pins = 0
    for name, pads in json.load(open(pins)).items():
        net = block.findNet(name)
        if net is None:
            net = odb.dbNet_create(block, name)
        bterm = block.findBTerm(name)
        if bterm is None:
            bterm = odb.dbBTerm_create(net, name)
            bterm.setIoType("INOUT")
            bterm.setSigType("GROUND" if name.startswith("vss") else "POWER")
            net.setSigType("GROUND" if name.startswith("vss") else "POWER")
        for inst_name, pin in pads:
            it = block.findInst(inst_name).findITerm(pin)
            if it.getNet() is None or it.getNet().getName() != net.getName():
                raise SystemExit("[ERROR] %s/%s is not on net %s" % (inst_name, pin, name))
            b = it.getBBox()
            bpin = odb.dbBPin_create(bterm)
            odb.dbBox_create(bpin, met5, b.xMin(), b.yMin(), b.xMax(), b.yMax())
            bpin.setPlacementStatus("FIRM")
            n_pins += 1
        net.setSpecial()
    for name in ("amuxbus_a", "amuxbus_b"):
        net = block.findNet(name)
        if net is not None:
            net.setSpecial()
    print("[INFO UATR] %d pin shapes on bond pads" % n_pins)


if __name__ == "__main__":
    main()
