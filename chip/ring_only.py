#!/usr/bin/env python3
"""Write the chip's I/O ring alone: the chip GDSII with everything we added
(core, standard cells, routing, power grid, pad straps) removed, the ring
cells left exactly where and how they are placed.

    python3 chip/ring_only.py <chip.gds> <ring_only.gds>    (KLayout Python)

Magic DRC of this file is what the SkyWater cells, as placed and abutted,
report on their own; chip/check_pad_drc.sh runs it and chip/pad_drc_check.py
takes the chip's report minus this one as the errors that are ours.
notes/padring.md.
"""

import sys

import klayout.db as db

src, dst = sys.argv[1], sys.argv[2]
layout = db.Layout()
layout.read(src)
top = layout.top_cell()

kept = 0
for inst in list(top.each_inst()):
    name = layout.cell(inst.cell_index).name
    if name.startswith("sky130_ef_io__"):
        kept += 1
    else:
        inst.delete()
for li in layout.layer_indexes():
    top.shapes(li).clear()
layout.cleanup()
layout.write(dst)
print("[INFO] ring-only layout: %d ring cells kept" % kept)
