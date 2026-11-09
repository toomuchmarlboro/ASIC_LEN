# filing — DTLST artifacts for the filed layout

**The filed layout is run `full12`**: the 24-channel design with each RTL
block fenced into its own rectangle, `gds/top_system_full12.gds.gz` (GDSII
sha256 `4e748585acc2f9aa…`, both hashes in [../gds/README.md](../gds/README.md)).
It passes DRC, LVS and antenna with no exceptions ([drc.md](drc.md)). Why 24
channels and not the 16-channel `full7`: [decisions.md](decisions.md),
2026-10-28. Why fenced rather than `full8`'s free placement: 2026-10-29 and
[fences.md](fences.md).

**Candidate replacement: run `full14`** (2026-11-08), the same with the pins
in functional groups, evenly spread per edge (`pin_order.cfg`), port buffers
next to their pins and post-routing hold repair. It passes everything
`full12` does, including the gate-level simulation ([runs.md](runs.md)); its
figures are `figures/filing_full14_*.png`, made the same way, and its GDSII
is `gds/top_system_full14.gds.gz`. Which of the two is filed is the owner's
decision; everything below still describes `full12`. A third variant, the
chip with an I/O ring of SkyWater's pad cells (`chip8`,
[padring.md](padring.md)), is not for filing as it stands: the ownership
declaration covers our layout, not SkyWater's cells.

## Plots

All in `notes/figures/`, made from `runs/full12/final/gds/top_system.gds`
(identical to the archived file decompressed) and `runs/full12/final/def/top_system.def`.
The `filing_full8_*` set of the unfenced layout stays in the folder for
comparison; it is not the filed one.
**No text, pin labels or cell names** appear in any layout image: the script
turns text and cell boxes off and draws only drawn-shape layers (datatype 20
and the via/contact layers); label (5), pin (16), boundary and area-ID layers
are excluded.

| WORKFLOW item | File | What it shows |
| --- | --- | --- |
| 1. Full die, all layers | `filing_full12_die_all.png` | 1243 × 1254 µm, every drawn layer |
| 2. Per layer | `filing_full12_die_poly.png`, `_li1`, `_met1` … `_met5` | each conductor alone; met4/met5 are mostly the power grid |
| 2. Cell layer | `filing_full12_die_cells.png` | wells, diffusion, poly, implants: the placed transistors |
| 3. Zoom | `filing_full12_zoom_all.png` | 25 µm square at the die centre, every drawn layer: individual cells and their wiring |
| 3. Zoom, cells | `filing_full12_zoom_cells.png` | the same window, device layers and li1 only |
| 4. Annotated floorplan | `filing_full12_floorplan.png` | every placed logic cell coloured by the block fence it was placed in, the 18 fences outlined and labelled, every signal pin named at its place on the die edge (input blue, output orange), legend with cell counts |

**Figures 3-5 of the Gambar template** (block diagram, gate level,
transistor level), drawn for `full14`. In data-sheet style, for the filing:
`figures/datasheet/filing_full14_{block,logic,schematic}.png`
(`tb/filing_diagrams_ds.py`); a first colour version of the same content is
`figures/filing_full14_{block,logic,schematic}.png`
(`tb/filing_diagrams.py`). Figure 3 shows every chip pin, the blocks and the
three clock domains. Figure 4 is one `tdm8_rx` output bit traced through the
synthesis and routed netlists: cell types and instance names as routed, the
buffers the flow inserted left out. Figure 5 is the transistor circuit of
two of its cells, `and2b_2` and `mux2_1`, from the PDK's SPICE netlists:
SkyWater's cell design, included by the owner's decision and said so in the
figure's notes ([decisions.md](decisions.md), 2026-11-08).

Recipes, run from the repository root:

```bash
LYP=<pdk>/sky130A/libs.tech/klayout/tech/sky130A.lyp       # notes/klayout.md
olrun "cd <repo> && GDS=runs/full12/final/gds/top_system.gds OUT=notes/figures \
       TAG=full12 LYP=$LYP QT_QPA_PLATFORM=offscreen klayout -z -nc -rx -r tb/render_filing.py"
~/tools/wave-venv/bin/python tb/floorplan_blocks.py runs/full12/final/def/top_system.def \
       notes/figures/filing_full12_floorplan.png \
       "top_system, 24 channels, SKY130 (run full12): placed cells by RTL block, each block fenced" \
       runs/full12/24-uatr-createfences/fences.json runs/full12/43-uatr-removefences/members.json
```

`render_filing.py` takes `ZOOM_UM`, `ZX_UM`, `ZY_UM` to move or resize the
zoom. Images are 2400 px (die) and 2000 px (zoom) square; for print, raise
the `w` argument of `save()`.

**How the floorplan is drawn.** Each block was placed inside its own
fence, so the fences are the block boundaries, drawn dashed. The flow
assigns each cell to a block from the hierarchical names of the nets its
registers drive (`flow/blocks.py`), fences it, and records the fence of every
cell when the fences are lifted (`members.json`); the figure colours each
cell by that record. The FIFO fills the right-hand side (72 % of logic
cells). The audio path runs down the left: receivers, then merges, then the
formatter, which borders the FIFO. Ethernet, glue and the two I2C buses sit
below. 120 of 61 316 cells (0.2 %) lie outside their fence, most likely moved by
the legalisations after the fences are lifted; the figure shows them where
they are.

**Pins.** The 37 ports (39 bits) are named at their positions on the die
edge. The pin placer put them next to the fenced blocks they connect to: the
three SDATA inputs above their receivers, the RMII and I2C pins on the left
beside Ethernet and I2C, the Ethernet transmit pins and LEDs along the bottom.

## The uraian: claims and where the evidence is

WORKFLOW.md's outline, updated for 24 channels.

| Claim | Evidence |
| --- | --- |
| Function: 24-channel, 24-bit, 96 kHz acquisition from six ADAU1978 ADCs on three TDM8 lines; TDM deserialisation; framing into 602-byte UDP packets over RMII Ethernet; ADC configuration over two I2C buses | [channels24.md](channels24.md); `tb/tb_top24.v` decodes the chip's Ethernet output |
| Block architecture, matching the floorplan | `filing_full12_floorplan.png` (one fence per block); `legacy/rtl/top_system.vhd` + `patches/` |
| Design choices that are ours: 3 × TDM8 (two parts per line) rather than one TDM16/TDM24 line; 32-BCLK slots; external 24.576 MHz master clock; Gray-code dual-clock FIFO written from scratch; second I2C bus for parts 5-6 because the ADAU1978 has four addresses | [decisions.md](decisions.md), [fifo.md](fifo.md), [clocking.md](clocking.md) |
| Process: SKY130 130 nm CMOS, `sky130_fd_sc_hd` standard cells, OpenLane 2.3.10 | [environment.md](environment.md), [runs.md](runs.md) `full12` |
| Numbers: 1.559 mm² die, 91 257 cells (11 978 flip-flops), clocks 24.576 / 50 / 50 MHz, 32.6 mW | [results.md](results.md) |
| Silicon differs structurally from the FPGA mapping: sky130 has no flip-flop with both enable and reset, so `tdm8_rx`'s 192-bit output latch becomes a feedback mux per bit (192 muxes, 16 % of the block) where the Cyclone IV logic element has both built in | [results.md](results.md), `tdm8_rx` section |
| Derived from our own RTL, no third-party IP | [provenance.md](provenance.md): source commit, patches, conversion, hashes to the GDSII |

**State this plainly in the uraian:** the 16-channel design runs on our
Cyclone IV hardware; the 24-channel extension (patches 0007-0010) is
verified in simulation (the audio-to-Ethernet path also on the post-route
netlist, [channels24.md](channels24.md)) and has not run on hardware. The filing must not imply otherwise.

## Archive

The GDSII is in git. The run directory `runs/full12/` (logs showing the
layout built from our sources) is about 4 GB and not in git; keep a dated
copy with the repository at the commit that records `full12`.
