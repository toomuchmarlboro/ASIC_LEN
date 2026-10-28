#!/usr/bin/env python3
"""The Classic OpenLane flow plus one step: antenna repair after detailed routing.

    olrun "cd <repo> && python3 flow/uatr_flow.py config.json <run-tag>"

Identical to `openlane --run-tag <tag> config.json`, and runs through that same
command line, except that
UATR.PostDRTAntennaRepair runs right after OpenROAD.DetailedRouting. Why:
flow/drt_antenna_repair.tcl and notes/runs.md (full5).
"""

import os
import sys

from openlane.config import Variable
from openlane.flows import Flow
from openlane.steps import Step
from openlane.steps.openroad import DetailedRouting

HERE = os.path.dirname(os.path.abspath(__file__))


@Step.factory.register()
class PostDRTAntennaRepair(DetailedRouting):
    """Check antennas on the routed design, insert diodes, reroute; repeat."""

    id = "UATR.PostDRTAntennaRepair"
    name = "Antenna repair after detailed routing"

    config_vars = DetailedRouting.config_vars + [
        Variable(
            "UATR_DRT_ANTENNA_PASSES",
            int,
            "Maximum check / repair / reroute passes after detailed routing.",
            default=5,
        ),
        Variable(
            "UATR_DRT_ANTENNA_MARGIN",
            int,
            "Ratio margin for the post-DRT repair, as GRT_ANTENNA_MARGIN is for the global one.",
            default=20,
            units="%",
        ),
    ]

    def get_script_path(self):
        return os.path.join(HERE, "drt_antenna_repair.tcl")


Classic = Flow.factory.get("Classic")
steps = list(Classic.Steps)
steps.insert(steps.index(DetailedRouting) + 1, PostDRTAntennaRepair)


@Flow.factory.register()
class UATRFlow(Classic):
    """Classic, with antenna repair after detailed routing."""

    Steps = steps


if __name__ == "__main__":
    # Hand over to OpenLane's own command line with this flow selected, so PDK
    # resolution, run directories and logs are exactly those of a plain
    # `openlane --run-tag <tag> config.json` run.
    from openlane.__main__ import cli

    config, tag = sys.argv[1], sys.argv[2]
    sys.argv = ["openlane", "--flow", "UATRFlow", "--run-tag", tag, config]
    cli()
