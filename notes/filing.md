# filing — DTLST artifacts for the filed layout

**The filed layout is run `full8`**: the 24-channel design,
`gds/top_system_full8.gds.gz` (GDSII sha256 `0e2d83b3ed1cade7…`, both hashes
in [../gds/README.md](../gds/README.md)). It passes DRC, LVS and antenna with
no exceptions ([drc.md](drc.md)). Why 24 channels and not the 16-channel
`full7`: [decisions.md](decisions.md), 2026-10-28.

## Plots

All in `notes/figures/`, made from `runs/full8/final/gds/top_system.gds`
(identical to the archived file decompressed) and `runs/full8/final/def/top_system.def`.
**No text, pin labels or cell names** appear in any layout image: the script
turns text and cell boxes off and draws only drawn-shape layers (datatype 20
and the via/contact layers); label (5), pin (16), boundary and area-ID layers
are excluded.

| WORKFLOW item | File | What it shows |
| --- | --- | --- |
| 1. Full die, all layers | `filing_full8_die_all.png` | 1243 × 1254 µm, every drawn layer |
| 2. Per layer | `filing_full8_die_poly.png`, `_li1`, `_met1` … `_met5` | each conductor alone; met4/met5 are mostly the power grid |
| 2. Cell layer | `filing_full8_die_cells.png` | wells, diffusion, poly, implants: the placed transistors |
| 3. Zoom | `filing_full8_zoom_all.png` | 25 µm square at the die centre, every drawn layer: individual cells and their wiring |
| 3. Zoom, cells | `filing_full8_zoom_cells.png` | the same window, device layers and li1 only |
| 4. Annotated floorplan | `filing_full8_floorplan.png` | every placed logic cell coloured by RTL block, 17 blocks labelled, legend with cell counts |

Recipes, run from the repository root:

```bash
LYP=<pdk>/sky130A/libs.tech/klayout/tech/sky130A.lyp       # notes/klayout.md
olrun "cd <repo> && GDS=runs/full8/final/gds/top_system.gds OUT=notes/figures \
       TAG=full8 LYP=$LYP QT_QPA_PLATFORM=offscreen klayout -z -nc -rx -r tb/render_filing.py"
~/tools/wave-venv/bin/python tb/floorplan_blocks.py runs/full8/final/def/top_system.def \
       notes/figures/filing_full8_floorplan.png \
       "top_system, 24 channels, SKY130 (run full8): placed cells by RTL block"
```

`render_filing.py` takes `ZOOM_UM`, `ZX_UM`, `ZY_UM` to move or resize the
zoom. Images are 2400 px (die) and 2000 px (zoom) square; for print, raise
the `w` argument of `save()`.

**How the floorplan is attributed.** The flow flattens the design, so there
are no block rectangles to draw. A cell belongs to the block whose register
it is (from the hierarchical name of the net it drives) or, for logic,
whose registers it feeds; the method and its rules are in the script's
header. The FIFO occupies the whole right-hand side (74 % of logic cells);
audio receive and framing sit top left, Ethernet and I2C bottom left. The
placer interleaves blocks at their borders, which the image shows honestly
rather than as drawn boxes.

## The uraian: claims and where the evidence is

WORKFLOW.md's outline, updated for 24 channels.

| Claim | Evidence |
| --- | --- |
| Function: 24-channel, 24-bit, 96 kHz acquisition from six ADAU1978 ADCs on three TDM8 lines; TDM deserialisation; framing into 602-byte UDP packets over RMII Ethernet; ADC configuration over two I2C buses | [channels24.md](channels24.md); `tb/tb_top24.v` decodes the chip's Ethernet output |
| Block architecture, matching the floorplan | `filing_full8_floorplan.png`; `legacy/rtl/top_system.vhd` + `patches/` |
| Design choices that are ours: 3 × TDM8 (two parts per line) rather than one TDM16/TDM24 line; 32-BCLK slots; external 24.576 MHz master clock; Gray-code dual-clock FIFO written from scratch; second I2C bus for parts 5-6 because the ADAU1978 has four addresses | [decisions.md](decisions.md), [fifo.md](fifo.md), [clocking.md](clocking.md) |
| Process: SKY130 130 nm CMOS, `sky130_fd_sc_hd` standard cells, OpenLane 2.3.10 | [environment.md](environment.md), [runs.md](runs.md) `full8` |
| Numbers: 1.559 mm² die, 81 173 cells (11 978 flip-flops), clocks 24.576 / 50 / 50 MHz, 31.1 mW | [results.md](results.md) |
| Silicon differs structurally from the FPGA mapping: sky130 has no flip-flop with both enable and reset, so `tdm8_rx`'s 192-bit output latch becomes a feedback mux per bit (192 muxes, 16 % of the block) where the Cyclone IV logic element has both built in | [results.md](results.md), `tdm8_rx` section |
| Derived from our own RTL, no third-party IP | [provenance.md](provenance.md): source commit, patches, conversion, hashes to the GDSII |

**State this plainly in the uraian:** the 16-channel design runs on our
Cyclone IV hardware; the 24-channel extension (patches 0007-0010) is
verified in simulation (the audio-to-Ethernet path also on the post-route
netlist, [channels24.md](channels24.md)) and has not run on hardware. The filing must not imply otherwise.

## Archive

The GDSII is in git. The run directory `runs/full8/` (logs showing the
layout built from our sources) is about 4 GB and not in git; keep a dated
copy with the repository at the commit that records `full8`.
