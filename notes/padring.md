# padring — the chip with an I/O ring of the PDK's pad cells

**Status (2026-11-09): this is the filed layout.** Built and signed off as
run `chip8` on 2026-11-08 (results below), and chosen for filing by the owner on
2026-11-09; until then a separate variant, the bare core `full12`/`full14`
being the filing. The ring is SkyWater's and Efabless's layout, copied
unchanged, so the ownership claim covers the core and its placement in the
ring, not the I/O cells ([filing.md](filing.md)). Decisions, approval and the
conflict with CLAUDE.md rule 2: [decisions.md](decisions.md), 2026-11-07 and
2026-11-09.

![chip8 floorplan](figures/padring_chip8_floorplan.png)

## What it is

| | |
| --- | --- |
| Die | 1 870 × 1 880 µm = 3.516 mm² (bare core 1.559 mm²). Set explicitly: a pad ring is fixed geometry |
| Core | `top_system`, run `core17`: the 24-channel design, block fences, pins by function (`pin_order.cfg`) with the port buffers next to them, power grid and signal routing on met4 and below, so the chip grid can run met5 over it. 1 243 × 1 254 µm, centred on the die (lower-left corner at 313.38, 313.02 µm) |
| Signal pads | 29 `sky130_ef_io__gpiov2_pad_wrapped`: 10 inputs, 14 outputs, 5 bidirectional (I2C SCL/SDA ×2, MDIO) |
| Supply pads | 12: core 1.8 V `vccd1`/`vssd1` ×2 each (`*_lvc_clamped3_pad`, with core-side tabs), ring 1.8 V `vccd`/`vssd` (`*_lvc_clamped_pad`), 3.3 V `vddio`/`vssio` ×2 each, `vdda`/`vssa` (`*_hvc_clamped_pad`) |
| Ring | 4 `corner_pad`, 254 `com_bus_slice_{20,10,5,1}um` fillers, 1 `connect_vcchib_vccd_and_vswitch_vddio_slice_20um` (ties VCCHIB to VCCD and VSWITCH to VDDIO) |
| Chip-level logic | tie cells for the pads' 1.8 V configuration pins, 5 inverters (`OE_N = ~oe` of I2C/MDIO), from `chip/chip_top.v`; the 3.3 V configuration pins are tied from each pad's own `TIE_HI_ESD`/`TIE_LO_ESD` |
| Source of the pad cells | `sky130A/libs.ref/sky130_fd_io` (open_pdks, SkyWater and Efabless, Apache-2.0), copied unchanged into the GDSII |

Pads follow `pin_order.cfg`, so every pad faces the core pins it serves:
audio on top, Ethernet on the left, I2C and enables at the bottom, LEDs,
reset and status on the right. The I2C and MDIO lines, split into
`_i`/`_o`/`_oe` at the core boundary ([ports.md](ports.md)), are one
bidirectional pad each again: tristate resolution is where CLAUDE.md said
it belongs. Pad drive modes: inputs `DM=001`, `OE_N=1`; outputs `DM=110`,
`OE_N=0`; bidirectional `DM=110`, `OE_N` from the core's `_oe`.

Ring geometry: every cell's outer edge lies on the die edge. The cells draw
their supply buses at fixed distances from that edge, so the buses join by
abutment all the way round (LVS confirms one net per bus). Corners are
200 × 204 µm; each side is tiled exactly with pads and fillers.

## How it is built

| File | What |
| --- | --- |
| `chip/pads.py` | the pad plan (order per side, supplies, ties) and the generator: writes `chip_top.v`, `pad_cells.v` (black-box models of the pad cells, from the PDK LEF), `pad_stubs.lib`, `placement.json`, `pins.json` |
| `chip/chip_flow.py` | OpenLane Classic with the steps below; no clock tree or timing repair (only ties and inverters at this level) |
| `chip/place_pads.py` | `UATR.PlacePads`: places the ring and the core (FIRM), puts each chip pin on its bond pad (met5) |
| `chip/pdn_cfg.tcl` | the chip grid: OpenLane's default plus a 10 µm core ring on met4/met5 |
| `chip/pad_power.py` | `UATR.PadPowerStraps`: met3 strap and via3/via4 arrays from each `clamped3` pad tab that pdngen left unconnected to the core ring |
| `chip/check_power_grid.tcl` | `UATR.PowerGridCheck`: OpenROAD's grid check on the finished grid |
| `chip/magic_drc.tcl`, `chip/ring_only.py`, `chip/pad_drc_check.py` | `UATR.MagicDRC`: Magic DRC with the pads as the PDK's abstract views, of the chip and of the I/O ring alone, and the comparison |
| `chip/klayout_stream_out.py` | `UATR.KLayoutStreamOut`: OpenLane's KLayout stream-out, letting two cells that are empty in SkyWater's GDS through, so the XOR runs |
| `chip/chip.sdc`, `chip/pad_stubs.lib` | chip-level timing: the core's constraints at the chip pins (output budget halved, as the output pads are now inside the path); pin-only Liberty models of the ring cells the PDK has none for |
| `chip/check_pad_drc.sh` | the ring-only Magic comparison by hand, for any run |
| `chip/config.json` | the chip run's configuration; the core from `runs/core17/final/` |
| `tb/padring_plot.py` | the floorplan figure above |

```bash
python3 chip/pads.py <sky130A>/libs.ref/sky130_fd_io/lef/sky130_ef_io.lef runs/core17/final/lef/top_system.lef
olrun "cd <repo> && python3 chip/chip_flow.py chip/config.json <tag>"
```

## How it is checked, and why that way

**LVS** compares the extracted layout with the powered netlist, the pad
cells as black boxes (pins only). So the netlist describes each pad at its
pins: a power pad's bond pad (`VDDIO_PAD`) and the bus it feeds inside the
cell (`VDDIO`) are different nets, and every power pad has its own chip pin
(`vccd1_n`, `vccd1_s`, …; a package would bond same-supply pins together).
The connection inside each cell is SkyWater's and is not rechecked. A first
netlist that joined them failed LVS with 75 errors (`dev7`).

**DRC, full GDSII: KLayout** with the PDK's manufacturing deck
(`sky130A_mr.drc`, front end and back end): every layer of everything,
SkyWater's cells included.

**DRC, Magic.** Magic reports errors inside SkyWater's cells that are not
ours, in two ways:

1. Read from SkyWater's GDS, which keeps parts of each transistor in
   separate sub-cells, Magic checks the pieces out of context: 1 293 459
   errors on the chip, 50 571 in a single `gpiov2_pad_wrapped`. The PDK's
   full Magic views of the same cells (prepared by open_pdks) give 3 910 for
   that cell and 117 109 on the chip (`dev11`), all in the pad band. Those
   are SkyWater's cells as shipped; KLayout's deck finds none of them.
2. So `UATR.MagicDRC` takes the pads as the PDK's abstract views (outline,
   pins, blockages): everything we drew is checked in full, also against the
   pads' pins and blockages, and the pads' insides are not. The abstracts of
   the four 3.3 V supply pad types keep an nwell but not its taps, so each
   placed one reports `nwell.4` once or twice (8 on this chip). SkyWater's
   LEF of those cells has the same nwell blockage, so reading the pads from
   the LEF instead gives the same 8 (checked on `chip8`). The step
   checks the I/O ring alone the same way, gets the same 8, and counts only
   the chip's errors the ring does not have: 0. Both reports are kept.
   The owner accepted the 8 as a waiver on 2026-11-08 ([drc.md](drc.md),
   W1).

**XOR** of Magic's and KLayout's GDSII. KLayout's stream-out stops on any
empty cell, taking it for missing GDS; SkyWater's `sky130_fd_io.gds` has two
empty cells, which `UATR.KLayoutStreamOut` lets through (any other empty
cell still stops it). A via array placed over pdngen's own had made Magic
redraw the cuts (280 differences, `xortest2`); the strap step now leaves the
tabs pdngen joined alone.

**Timing** (`OpenROAD.STAPostPNR`, 9 corners): the core as its timing model
from `core17`, the pads as SkyWater's models (typical corner only: the PDK
ships no others, so the slow and fast corners use typical pad delays), the
ring cells without models as pin-only stubs. `chip/chip.sdc` is the core's
SDC at the chip pins, with the libraries' electrical limits instead of the
core's design-wide 0.75 ns / 0.2 pF (those would flag the two analogue buses
round the ring, 4.5 pF and undriven, and the bond pads; `statest2`). The
outputs get 10 % of the period for the board instead of the core's 20 %: the
core's budget covers everything outside the core, its output pad included,
and here the pad (3.4 ns for `lrclk_out` at the slow corner) is inside the
analysed path (`chip6`); inputs keep 20 % (`chip7` tried 10 % for them too,
which made input hold fail).

**Power grid**: OpenLane checks the grid inside `OpenROAD.GeneratePDN`,
before the pad straps exist (553 then, `chip1`); `UATR.PowerGridCheck`
checks the finished grid.

## Results, run `chip8`

| Check | Result |
| --- | --- |
| DRC, full GDSII, KLayout `sky130A_mr.drc` (front end, back end) | **0** |
| DRC, Magic (pads as abstracts) | **8, waived** ([drc.md](drc.md) W1): `nwell.4` in the 3.3 V supply pads' abstracts, the same 8 in the ring alone; ours **0** |
| Routing rules | **0** |
| XOR | **0** |
| LVS | **0**: 697 devices, 1 049 nets, circuits match uniquely |
| Antenna | **0** |
| Power grid, `vccd1`/`vssd1`, finished grid | **0** |
| Timing, 9 corners | setup **+3.705 ns**, hold **+1.249 ns**, no violations |
| Electrical rules | max slew **0**, max cap **0**, max fanout **0** |
| Critical disconnected pins | **0** (130 pad pins unused by design: `IN_H` and the analogue `PAD_A_*` on every GPIO pad, `IN` on output pads) |
| Core (`core17`, its own run) | DRC 0, XOR 0, LVS 0, antenna 0; setup +4.66 ns, hold +0.19 ns, no violations; gate-level tests 1-4 on its routed netlist ([runs.md](runs.md)) |

`bclk_out`, which in `chip5` broke its pad's slew limit (its output buffer
had been pulled into a fence over 1 mm from its pin), is fixed in `core17`:
port buffers stay next to their pins ([fences.md](fences.md)).

Die 1 870 × 1 880 µm = 3.516 mm². GDSII `gds/chip_top_chip8.gds.gz`
(36 MB; 178 MB unpacked, sha256 `8949b5ed53763930…`). Figures:
`figures/padring_chip8_*.png` ([waveforms.md](waveforms.md)). Run record:
[runs.md](runs.md), `chip8`.

## Problems met on the way

All in [runs.md](runs.md) (`dev1`-`dev11`, `core14`-`core17`, `chip1`-`chip8`,
`statest1`-`3`, `xortest`, `xortest2`): step order, partial pad connections
from pdngen, odb refusing odd-width boxes, GDS read order, two quirks of
SkyWater's GDS, empty cells that stop KLayout's stream-out, the LVS view of
the pads, Magic DRC from the vendor GDS, the electrical limits and the
output budget at chip level, double vias, a port buffer fenced far from its pin, and hold after routing in the met4-only core (OpenLane's
post-routing hold repair is off by default; `core16` turns it on).
