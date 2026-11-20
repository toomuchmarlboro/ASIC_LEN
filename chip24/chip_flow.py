#!/usr/bin/env python3
"""OpenLane flow for the pad-ring variant: core macro + SkyWater I/O ring.

    olrun "cd <repo> && python3 chip/chip_flow.py chip/config.json <run-tag>"

The Classic flow with these changes (why: notes/padring.md):

- UATR.PlacePads, once the floorplan exists and the pad power pins are
  connected (Odb.SetPowerConnections), places the ring and the core
  (chip/place_pads.py, from chip/placement.json) and puts the chip pins on
  the bond pads. So the I/O placement steps are dropped.
- UATR.PadPowerStraps right after the power grid ties the core-supply tabs
  of the power pads to the core ring (chip/pad_power.py); UATR.PowerGridCheck
  then repeats OpenROAD's grid check on the finished grid.
- No clock tree or timing repair: the only logic at this level is tie and
  inverter cells between pads and core. Design repair after placement
  stays (OpenROAD.RepairDesignPostGPL, ports not buffered: they are the bond
  pads): it buffers core-to-pad wires that break a pad pin's slew limit
  (run statest3: bclk_out). Signoff timing runs (OpenROAD.STAPostPNR,
  chip/chip.sdc) with the core's timing model, SkyWater's pad models and
  pin-only models of the cells that have none (chip/pad_stubs.lib).
- UATR.PostDRTAntennaRepair after detailed routing, as for the core.
- UATR.KLayoutStreamOut in place of KLayout.StreamOut: lets two cells that
  are empty in SkyWater's GDS through (chip/klayout_stream_out.py), so the
  XOR runs.
- UATR.MagicDRC in place of Magic.DRC: the I/O cells as the PDK's abstract
  views, and errors the I/O ring has on its own not counted as ours
  (chip/magic_drc.tcl, chip/pad_drc_check.py).
- Two known Magic read messages about SkyWater's I/O cell GDS are warnings,
  not fatal (see _PDK_IO_QUIRK).
"""

import os
import re
import sys
from glob import glob
from os.path import abspath

sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "flow"))

from openlane.common import Path, aggregate_metrics  # noqa: E402
from openlane.flows import Flow  # noqa: E402
from openlane.logging import info  # noqa: E402
from openlane.steps import Step  # noqa: E402
from openlane.state import DesignFormat  # noqa: E402
from openlane.steps.klayout import StreamOut as KLayoutStreamOut  # noqa: E402
from openlane.steps.magic import DRC as MagicDRC, MagicOutputProcessor  # noqa: E402
from openlane.steps.odb import OdbpyStep, SetPowerConnections  # noqa: E402
from openlane.steps.openroad import (  # noqa: E402
    DetailedRouting, GeneratePDN, OpenROADStep, get_psm_error_count)

import uatr_flow  # noqa: E402  (registers UATR.PostDRTAntennaRepair)

HERE = os.path.dirname(os.path.abspath(__file__))

# Magic reports two known quirks of SkyWater's own I/O cell GDS as "Error
# while reading cell", which OpenLane treats as fatal: NODE records (8, in
# sky130_fd_io__res250_sub_small) and one unclosed boundary (in
# sky130_fd_io__overlay_vddio_lvc). Magic copies those cells unchanged from
# the PDK's GDS into the output, so neither changes the layout. Exempt
# exactly those two messages, and only for sky130_fd_io cells; every other
# read error stays fatal. Found in run dev5, notes/padring.md.
_PDK_IO_QUIRK = re.compile(r'Error while reading cell "sky130_fd_io__\S+" .*: '
                           r"(NODE elements not supported|Boundary is not closed)")
_magic_process_line = MagicOutputProcessor.process_line


def _process_line(self, line):
    if _PDK_IO_QUIRK.match(line):
        self.step.warn(line)
        return True
    return _magic_process_line(self, line)


MagicOutputProcessor.process_line = _process_line


@Step.factory.register()
class PlacePads(OdbpyStep):
    """Place the I/O ring and the core; chip pins on the bond pads."""

    id = "UATR.PlacePads"
    name = "Place I/O ring"

    def get_script_path(self):
        return os.path.join(HERE, "place_pads.py")

    def get_subcommand(self):
        return ["--placement", os.path.join(HERE, "placement.json"),
                "--pins", os.path.join(HERE, "pins.json")]


@Step.factory.register()
class PadPowerStraps(OdbpyStep):
    """Tie the clamped3 power pads' core-supply tabs to the core ring."""

    id = "UATR.PadPowerStraps"
    name = "Pad power straps"

    def get_script_path(self):
        return os.path.join(HERE, "pad_power.py")


@Step.factory.register()
class PowerGridCheck(OpenROADStep):
    """OpenROAD's power-grid check again, after the pad straps; chip/check_power_grid.tcl.

    OpenROAD.GeneratePDN reports the grid before UATR.PadPowerStraps has
    finished it; this step's count replaces that one, and is what
    Checker.PowerGridViolations reads."""

    id = "UATR.PowerGridCheck"
    name = "Power grid check (after pad straps)"
    outputs = []

    def get_script_path(self):
        return os.path.join(HERE, "check_power_grid.tcl")

    def run(self, state_in, **kwargs):
        views_updates, metrics_updates = super().run(state_in, **kwargs)
        for report in glob(os.path.join(self.step_dir, "*-grid-errors.rpt")):
            net = os.path.basename(report).split("-", maxsplit=1)[0]
            count = get_psm_error_count(open(report, encoding="utf8"))
            metrics_updates[f"design__power_grid_violation__count__net:{net}"] = count
        return views_updates, aggregate_metrics(
            metrics_updates, {"design__power_grid_violation__count": (0, lambda x: sum(x))})


@Step.factory.register()
class PadViewMagicDRC(MagicDRC):
    """Magic DRC of the chip with the I/O cells as the PDK's abstract views
    (chip/magic_drc.tcl), less what those views report on their own.

    The step checks the chip, then the same GDSII with everything but the
    I/O ring removed (chip/ring_only.py), the same way. An error on the chip
    that the ring alone also has, same rule, same place, is the I/O cells'
    (chip/pad_drc_check.py); magic__drc_error__count counts the rest, which
    is ours. The full chip report and the ring-only report are kept, and
    their counts are metrics too (uatr__magic_drc__chip_count,
    uatr__magic_drc__io_ring_count). notes/padring.md."""

    id = "UATR.MagicDRC"
    name = "Design Rule Check (Magic, I/O cells as abstracts)"

    def get_script_path(self):
        return os.path.join(HERE, "magic_drc.tcl")

    def run(self, state_in, **kwargs):
        views_updates, metrics_updates = super().run(state_in, **kwargs)
        chip_rpt = os.path.join(self.step_dir, "reports", "drc_violations.magic.rpt")

        ring_dir = os.path.join(self.step_dir, "io_ring_only")
        os.makedirs(os.path.join(ring_dir, "reports"), exist_ok=True)
        ring_gds = os.path.join(ring_dir, "ring_only.gds")
        self.run_subprocess([sys.executable, os.path.join(HERE, "ring_only.py"),
                             str(state_in[DesignFormat.GDS.value.id]), ring_gds])
        env = self.prepare_env(dict(os.environ), state_in)
        env["CURRENT_GDS"] = ring_gds
        env["STEP_DIR"] = ring_dir
        self.run_subprocess(self.get_command(), env=env)
        ring_rpt = os.path.join(ring_dir, "reports", "drc_violations.magic.rpt")

        sys.path.insert(0, HERE)
        import pad_drc_check

        chip, ring = pad_drc_check.read(chip_rpt), pad_drc_check.read(ring_rpt)
        ours = pad_drc_check.ours(chip, ring)
        with open(os.path.join(self.step_dir, "reports", "drc_violations.ours.rpt"), "w") as f:
            for rule, boxes in ours.items():
                f.write(rule + "\n")
                for b in boxes:
                    f.write(" %.3fum %.3fum %.3fum %.3fum\n" % b)
        n_chip = sum(len(v) for v in chip.values())
        n_ring = sum(len(v) for v in ring.values())
        n_ours = sum(len(v) for v in ours.values())
        info(f"Magic DRC: chip {n_chip}, I/O ring alone {n_ring}, ours {n_ours}")
        metrics_updates["uatr__magic_drc__chip_count"] = n_chip
        metrics_updates["uatr__magic_drc__io_ring_count"] = n_ring
        metrics_updates["magic__drc_error__count"] = n_ours
        return views_updates, metrics_updates


@Step.factory.register()
class PadKLayoutStreamOut(KLayoutStreamOut):
    """KLayout.StreamOut through chip/klayout_stream_out.py, which lets two
    cells that are empty in SkyWater's GDS through; so KLayout.XOR can run."""

    id = "UATR.KLayoutStreamOut"
    name = "GDSII Stream Out (KLayout, empty PDK cells allowed)"

    def run(self, state_in, **kwargs):
        views_updates = {}
        klayout_gds_out = os.path.join(
            self.step_dir, f"{self.config['DESIGN_NAME']}.{DesignFormat.KLAYOUT_GDS.value.extension}")
        kwargs, env = self.extract_env(kwargs)
        self.run_pya_script(
            [sys.executable, os.path.join(HERE, "klayout_stream_out.py"),
             state_in[DesignFormat.DEF.value.id], "--output", abspath(klayout_gds_out),
             "--top", self.config["DESIGN_NAME"]]
            + self.get_cli_args(include_lefs=True, include_gds=True),
            env=env,
        )
        views_updates[DesignFormat.KLAYOUT_GDS] = Path(klayout_gds_out)
        return views_updates, {}


# Second filing (chip24): the chip run holds all the logic (flat standard
# cells) and the three decimator macros, not just pad ties around a hardened
# core. So, unlike chip8's flow, it keeps synthesis checks, STA, the clock
# tree and timing repair, and it takes the fenced placement and post-route
# antenna repair of flow/uatr_flow.py. Only the I/O-pin placement steps go
# (pads give the pins) and the pad-specific steps come in. notes/floorplan24.md.
DROP = {
    "Verilator.Lint", "Checker.LintTimingConstructs", "Checker.LintErrors",
    "Checker.LintWarnings",            # the pad models are black boxes to Verilator
    "OpenROAD.IOPlacement", "Odb.CustomIOPlacement", "Odb.ApplyDEFTemplate",
    "Odb.ManualGlobalPlacement", "OpenROAD.IRDropReport", "Yosys.EQY",
}

Classic = Flow.factory.get("Classic")
steps = [s for s in uatr_flow.UATRFlow.Steps if s.id not in DROP]
steps[steps.index(MagicDRC)] = PadViewMagicDRC
steps[steps.index(KLayoutStreamOut)] = PadKLayoutStreamOut
steps.insert(steps.index(SetPowerConnections) + 1, PlacePads)
steps.insert(steps.index(GeneratePDN) + 1, PadPowerStraps)
steps.insert(steps.index(PadPowerStraps) + 1, PowerGridCheck)


@Flow.factory.register()
class ChipFlow(Classic):
    """The pad-ring chip with hard macros and flat, fenced logic."""

    Steps = steps


if __name__ == "__main__":
    from openlane.__main__ import cli

    config, tag, extra = sys.argv[1], sys.argv[2], sys.argv[3:]
    sys.argv = ["openlane", "--flow", "ChipFlow", "--run-tag", tag] + extra + [config]
    cli()
