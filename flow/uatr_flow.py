#!/usr/bin/env python3
"""The Classic OpenLane flow plus antenna repair after routing and block fences.

    olrun "cd <repo> && python3 flow/uatr_flow.py config.json <run-tag> [openlane options]"

Identical to `openlane --run-tag <tag> config.json`, and runs through that same
command line, except:

- UATR.PostDRTAntennaRepair runs right after OpenROAD.DetailedRouting. Why:
  flow/drt_antenna_repair.tcl and notes/runs.md (full5).
- With UATR_FENCES true, UATR.CreateFences fences each RTL block into its own
  rectangle after the first (I/O-blind) global placement and moves the cells
  in; pins are then placed around the fenced blocks, the second global
  placement is skipped, and UATR.RemoveFences lifts the fences before antenna
  repair. Every OpenROAD step then sees a copy of OpenLane's
  scripts in which common/dpl.tcl is flow/fence_dpl.tcl, which puts newly
  inserted buffers into their fence before legalising. With no fences in the
  design that file does nothing more than the original. Why: notes/fences.md.
"""

import os
import shutil
import sys
from decimal import Decimal
from typing import List, Optional

from openlane.config import Variable
from openlane.flows import Flow
from openlane.common import Path, get_script_dir
from openlane.steps import Step
from openlane.steps.odb import OdbpyStep
from openlane.steps.openroad import DetailedRouting, GlobalPlacement, GlobalPlacementSkipIO, OpenROADStep, RepairAntennas

HERE = os.path.dirname(os.path.abspath(__file__))
OPENLANE_SCRIPTS = os.path.abspath(get_script_dir())
OVERLAY = os.path.join(os.path.dirname(HERE), "runs", ".uatr_scripts")


def build_overlay():
    """OpenLane's scripts as symlinks, with common/dpl.tcl swapped for ours."""
    if os.path.isdir(OVERLAY):
        shutil.rmtree(OVERLAY)
    for root, dirs, files in os.walk(OPENLANE_SCRIPTS):
        rel = os.path.relpath(root, OPENLANE_SCRIPTS)
        os.makedirs(os.path.join(OVERLAY, rel), exist_ok=True)
        for f in files:
            os.symlink(os.path.join(root, f), os.path.join(OVERLAY, rel, f))
    dpl = os.path.join(OVERLAY, "openroad", "common", "dpl.tcl")
    os.unlink(dpl)
    os.symlink(os.path.join(HERE, "fence_dpl.tcl"), dpl)


_prepare_env = OpenROADStep.prepare_env


def prepare_env(self, env, state):
    env = _prepare_env(self, env, state)
    if os.path.isdir(OVERLAY):
        env["SCRIPTS_DIR"] = OVERLAY
        env["_UATR_OPENLANE_SCRIPTS"] = OPENLANE_SCRIPTS
    return env


OpenROADStep.prepare_env = prepare_env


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


FENCES = Variable(
    "UATR_FENCES",
    bool,
    "Fence each RTL block into its own rectangle from global placement to antenna repair.",
    default=False,
)


# Second filing (2026-11-10): with the decimator macros in the core, the
# fences must stay out of the macros' area. None keeps the whole core.
FENCE_AREA = Variable(
    "UATR_FENCE_AREA",
    Optional[List[Decimal]],
    "Rectangle x0 y0 x1 y1 to slice the fences from, instead of the whole core.",
    default=None,
    units="µm",
)


FENCE_PLAN = Variable(
    "UATR_FENCE_PLAN",
    Optional[Path],
    "floorplan.json whose 'fences' list gives every block's fence (chip24/floorplan.py).",
    default=None,
)

FENCE_LAYOUT = Variable(
    "UATR_FENCE_LAYOUT",
    Optional[str],
    "Fence slicing plan in flow/fences.py: slices (first filing) or bands (second).",
    default=None,
)


@Step.factory.register()
class CreateFences(OdbpyStep):
    """One placement region per RTL block, sliced from the core; flow/fences.py."""

    id = "UATR.CreateFences"
    name = "Fence each block"
    config_vars = [FENCES, FENCE_AREA, FENCE_LAYOUT, FENCE_PLAN]

    def get_script_path(self):
        return os.path.join(HERE, "fences.py")

    def get_subcommand(self):
        cmd = ["create", "--report", os.path.join(self.step_dir, "fences.json")]
        area = self.config.get("UATR_FENCE_AREA")
        if area:
            cmd += ["--area", ",".join(str(v) for v in area)]
        cmd += ["--layout", self.config.get("UATR_FENCE_LAYOUT") or "slices"]
        if self.config.get("UATR_FENCE_PLAN"):
            cmd += ["--plan", str(self.config["UATR_FENCE_PLAN"])]
        return cmd

    def run(self, state_in, **kwargs):
        if not self.config["UATR_FENCES"]:
            return {}, {}
        return super().run(state_in, **kwargs)


@Step.factory.register()
class RemoveFences(CreateFences):
    """Delete the fences; cells stay where they are."""

    id = "UATR.RemoveFences"
    name = "Remove block fences"

    def get_subcommand(self):
        return ["remove", "--members", os.path.join(self.step_dir, "members.json")]


@Step.factory.register()
class FenceAwareGlobalPlacement(GlobalPlacement):
    """OpenROAD.GlobalPlacement, skipped when the blocks are fenced: the global
    placer would only honour fences as power domains, and does not converge
    with 18 of them (notes/fences.md). The cells already sit in their fences."""

    id = "UATR.GlobalPlacement"
    name = "Global Placement (skipped with fences)"
    config_vars = GlobalPlacement.config_vars + [FENCES]

    def run(self, state_in, **kwargs):
        if self.config["UATR_FENCES"]:
            return {}, {}
        return super().run(state_in, **kwargs)


Classic = Flow.factory.get("Classic")
steps = list(Classic.Steps)
steps.insert(steps.index(DetailedRouting) + 1, PostDRTAntennaRepair)
steps.insert(steps.index(GlobalPlacementSkipIO) + 1, CreateFences)
steps[steps.index(GlobalPlacement)] = FenceAwareGlobalPlacement
steps.insert(steps.index(RepairAntennas), RemoveFences)


@Flow.factory.register()
class UATRFlow(Classic):
    """Classic, with antenna repair after detailed routing and optional block fences."""

    Steps = steps


if __name__ == "__main__":
    # Hand over to OpenLane's own command line with this flow selected, so PDK
    # resolution, run directories and logs are exactly those of a plain
    # `openlane --run-tag <tag> config.json` run.
    from openlane.__main__ import cli

    config, tag, extra = sys.argv[1], sys.argv[2], sys.argv[3:]
    build_overlay()
    sys.argv = ["openlane", "--flow", "UATRFlow", "--run-tag", tag] + extra + [config]
    cli()
