# power — power plan of the second-filing chip (chip24)

2026-11-10. Figure: `figures/chip24_preview_power.png` (floorplan-stage
preview, run `chip24fp`; regenerate with `tb/floorplan_chip24.py`).

One 1.8 V core supply, `vccd1` / `vssd1` at the pads, `VPWR` / `VGND` inside
the core and the macros. Three levels, all OpenROAD pdngen:

| Level | Config | Grid |
| --- | --- | --- |
| Decimator macro (x3) | `config_decim_lane.json`, `FP_PDN_MULTILAYER false`, `RT_MAX_LAYER met4` | met1 followpin rails, met4 vertical straps; power pins on met4 |
| Chip (pads, macros, flat logic) | `chip24/config.json`, `chip24/pdn_cfg.tcl` (as chip8) | core ring 10 um per net on met4/met5, 4 um off `CORE_AREA`; met4 vertical and met5 horizontal straps over the whole core; met1 rails in the logic; the met5 straps tie into each macro's met4 pins (`PDN_MACRO_CONNECTIONS u_core.u_decim_.* vccd1 vssd1 VPWR VGND`); every `clamped3` pad's VCCD1/VSSD1 met3 tab strapped to the ring (`chip24/pad_power.py`) |

## Supply pads

Eight `clamped3` core-supply pads, four `vccd1` and four `vssd1`: one pair
under each decimator lane on S and one pair on N for the logic (chip8 had
two pairs). Why: the core is about 16 times
chip8's area and the decimators add about 135k flops clocked at 24.576 MHz;
their clock load alone is roughly C V^2 f = 400 pF x 1.8^2 x 24.576 MHz, about
32 mW. Only N and S, because `pad_power.py` straps tabs to the met5 ring
sides; E/W pads would need horizontal straps to the met4 sides.

## Geometry constraints found on the way (run chip24fp)

- The core ring is drawn outside `CORE_AREA`. With `CORE_AREA` 215 µm in, the
  outer `vssd1` ring fell under the 211 µm deep pads and was dropped
  (PSM-0069 on `vssd1`). `CORE_AREA` is 242 µm in, and the die grew to
  6010 x 6032 so the core sits at 267.65 µm with a row band between ring and core.
- `CORE_AREA` must leave standard-cell rows beside the core macro, or the
  followpin rails fail (PDN-0190).
- One S-side pad position left a pdngen met3 stub on `pad_vccd1_s2/VSSD1` with
  no via to the ring; the pad moved one slot.

Result of the preview: 8 tabs strapped by pdngen, 8 by `pad_power.py`, 336 via
stacks; `UATR.PowerGridCheck`: all shapes on `vccd1` and on `vssd1` connected.

Still to do on the real runs: IR drop (OpenROAD `analyze_power_grid`) with the
routed core's power estimate.

## Core-to-chip power connection (resolved 2026-11-10)

chip8's core was met4-only and the chip's met5 straps crossed it. A core that
holds met4 macros needs met5 itself, so with three levels the chip grid could
not reach the core (the first preview's "all connected" used a core LEF
without obstructions and was not valid). Resolved by building chip24 with two
levels (notes/floorplan24.md): the decimator macros are met4-only, as chip8's
core was, and the chip grid's met5 straps cross them; the logic's standard
cells get met1 rails tied to the met4 straps. Supply pads: a vccd1/vssd1 pair
under each lane on S and one on N (8 clamped3 pads).

## pad_power.py: a tab counts as tied only through a met3 via (2026-11-10)

pdngen sometimes leaves a met3 stub on a pad tab, with a met4 stripe over it
joined to the ring by a met4-met5 via but no met3-met4 via: the tab floats
(run chip24fp: `pad_vccd1_s3/VSSD1`). `chip24/pad_power.py` now treats a tab
as already tied only if a met3 shape on it crosses its ring and a via whose
bottom layer is met3 sits in that crossing; otherwise it draws its own strap
and via stacks. Result, run chip24fp2: 7 tabs tied by pdngen, 9 by the
script, 360 via stacks; `UATR.PowerGridCheck`: all shapes on `vccd1` and on
`vssd1` connected, the three macros included.

## No met3-met4 connect at the pads (2026-11-17)

`chip24/pdn_cfg.tcl` had `add_pdn_connect -layers "met3 met4"` for the pad
straps. With it, pdngen put a via3 array wherever a core met4 stripe crossed a
pad's met3 VCCD1 pin or pdngen's own met3 pad strap, and stretched the stripe
over the array, down into the pad (to y 113 / 150 um) and across the pad's
own met4 buses. In chip24r that shorted `amuxbus_a`, `amuxbus_b` and the
ring's `vssa` to `vccd1` (LVS, 3 nets; stripes at x 1486.7 over
`pad_vccd1_s` and x 4558.7 over `pad_vccd1_s3`) and gave 21 met4.5b at
x 1488. The connect is removed: the met3 straps reach the met5 ring through
met3-met5 via stacks, and `UATR.PadPowerStraps` places its own via3 + via4
arrays. Checked offline on chip24r's floorplan (no power shape left on a pad's
AMUXBUS or VSSA pin), then in chip24s and chip24t: LVS 0.

chip24t: 6 tabs strapped by pdngen, 10 by `UATR.PadPowerStraps`, 388 via
stacks (32 sites skipped for clearance to existing vias);
`UATR.PowerGridCheck`: all shapes on `vccd1` and on `vssd1` connected.
Power at `nom_tt`, default activity: 193.9 mW at chip level plus 66.0 mW per
decimator macro (its own run), about 392 mW. IR drop has still not been
analysed.
