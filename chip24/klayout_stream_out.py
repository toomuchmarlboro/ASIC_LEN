#!/usr/bin/env python3
"""OpenLane's KLayout stream-out (scripts/klayout/stream_out.py), unchanged,
except that two cells SkyWater's sky130_fd_io.gds defines empty are not
taken for missing GDS.

Used by UATR.KLayoutStreamOut (chip/chip_flow.py), with the same arguments
as OpenLane's script. Why: OpenLane's script stops if any cell of the
merged layout is empty, assuming a LEF cell without GDS. Two cells in
SkyWater's I/O library are empty by design (run dev6, notes/padring.md).
Any other empty cell still stops the stream-out.
"""

import os
import runpy
import sys

import pya
from openlane.common import get_script_dir

EMPTY_IN_PDK = {
    "sky130_fd_pr__gendlring__example_559591418081",
    "genDLring_CDNS_5246887918517",
}

_is_empty = pya.Cell.is_empty


def is_empty(self):
    if self.name in EMPTY_IN_PDK:
        return False
    return _is_empty(self)


pya.Cell.is_empty = is_empty

script = os.path.join(get_script_dir(), "klayout", "stream_out.py")
sys.argv[0] = script
runpy.run_path(script, run_name="__main__")
