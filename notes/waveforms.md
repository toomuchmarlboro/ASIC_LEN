# waveforms — figures for reports

All figures are in `figures/`, JPEG, regenerated from the testbenches and the
recorded numbers. Nothing in them is drawn by hand.

## How to regenerate

```bash
# waveforms: runs the testbenches with a VCD dump, then renders (about 4 min)
tbrun "cd <repo> && PY=$HOME/tools/wave-venv/bin/python bash tb/make_waveforms.sh"
# charts of measured results (seconds)
~/tools/wave-venv/bin/python tb/plots.py
```

`tbrun` and the venv are in [environment.md](environment.md).

## The tools

- **`tb/wave2jpeg.py`** draws a VCD as a ModelSim-style wave window: black
  background, green traces, buses as hex segments with their value, X in red,
  Z in blue, divider rows, cursors, and an `analog` display for counts such as
  FIFO occupancy. Signal lists are plain text in `tb/waves/*.txt` (path, label,
  radix). Works on VCDs from Icarus and from GHDL.
- **VCD dumps are off by default.** The Verilog testbenches take `+vcd=<file>`
  and `+vcd_until=<n>` (n in that file's time unit), so pass/fail runs are
  unchanged. The GHDL bench takes `VCD=<file>` in `run_top_port.sh` and dumps
  only the signals in `tb/waves/top_port.opt`, because a full dump of the top
  level is gigabytes.
- **`tb/plots.py`** draws the charts. Every number in it is copied from a note
  that names the run or command behind it, with the source next to the data.
  Light theme, colours from the reference palette, checked with the palette
  validator (both series slots pass every check on the light surface).

## Waveforms

| Figure | Testbench | What it shows |
| --- | --- | --- |
| `tdm8_rx_overview.jpg` | `tb_tdm8_rx_gate`, pattern case, `tdm8rx4` post-route netlist | three frames; the VHDL, RTL and gate outputs latch the same `A1A1A1 .. 181818` |
| `tdm8_rx_capture_zoom.jpg` | same | the frame boundary: LRCLK rise at 21 036.7 ns, `lrclk_d` / `lrclk_d2` edge detect, latch update at 21 097.8 ns, `sdata` launched on the falling BCLK edge |
| `fifo_fill_drain.jpg` | `tb_async_fifo`, depth 8, first 5 µs | fill past full (extra writes ignored), drain past empty |
| `fifo_fill_zoom.jpg` | same | one Gray bit per write; `wrfull` at `wgray = 1100` against `rgray_sync = 0000` |
| `fifo_drain_zoom.jpg` | same | `q` one `rdclk` after `rdreq`; `rdempty` at `rgray = wgray_sync`; `wrfull` clears after the synchroniser |
| `fifo_system_overview.jpg` | `tb_fifo_system`, depth 512, 96 kHz, 7 µs stall | three packets through the real formatter and UDP core; occupancy peaks at 464 and never drains to 0, because the next packet's frames arrive while one is sent |
| `fifo_system_packet_start.jpg` | same | `packet_ready` toggle, the 7 µs grant stall, 42 header bytes, then the first FIFO reads; the peak is reached just as reading starts |
| `top_port_boot.jpg` | `tb_top_port --fast`, reference vs both patches | boot: release at 20 µs, ADC reset release, I2C boot traffic, two UDP frames, every pair identical |
| `top_port_i2c.jpg` | same | one I2C byte: the reference's `inout` pad and the patched top's pad built from `_oe`, identical; `i2c_sda` carries the clock because of `C_I2C_SWAP` |

Depth 8 in the FIFO unit figures is for legibility only; the 16-channel design
used 512, the 24-channel chip uses 1024.

## Charts

| Figure | Data from | What it shows |
| --- | --- | --- |
| `chart_tdm8_rx_area_by_run.jpg` | [runs.md](runs.md), `metrics.json` of `tdm8rx1..4` | post-route area and instance count per Phase 0 run, and what each change bought |
| `chart_cts_cluster_sweep.jpg` | [runs.md](runs.md), CTS sweep | fanout violations and clock buffers against cluster size; why 8 |
| `chart_fifo_depth_vs_stall.jpg` | [fifo.md](fifo.md), depth table | peak occupancy against line stall at 96 and 24 kHz, bytes lost where 512 is exceeded |
| `chart_block_area.jpg` | [results.md](results.md), [fifo.md](fifo.md), [phase1.md](phase1.md) | synthesised area per block measured so far; the decimator is about 95 % |

The block-area chart mixes a quick synthesis (decimator, `abc -fast`) with
OpenLane synthesis (the others), and says so on the figure. It will be redrawn
from post-route numbers once the blocks have been through the flow.

## Layout

Rendered from the GDSII by `tb/render_layout.py`, KLayout 0.29.4 headless,
sky130A layer properties from PDK `0fe599b2`. Command in
[klayout.md](klayout.md), *Headless images*. PNG, not JPEG: the layout is
fine line work and JPEG smears it.

| Figure | Layout | What it shows |
| --- | --- | --- |
| `layout_full1_die.png` | `runs/full1/final/gds/top_system.gds`, sha256 `6275b5aa3561a7da…` | the whole die, 918 x 929 µm, all layers: the met4/met5 power grid covering the core, pin labels on all four edges |
| `layout_full1_zoom150um.png` | same | 150 µm at the die centre: standard-cell rows, met1-met3 routing, power straps crossing |
| `layout_full1_zoom30um.png` | same | 30 µm at the die centre: individual cells and wires distinguishable, WORKFLOW's filing plot 3 in kind |

The DTLST filing set, from the filed layout `full12` (24 channels, blocks
fenced, `runs/full12/final/gds/top_system.gds`, sha256 `4e748585acc2f9aa…`),
with no text or pin labels except in the annotated floorplan. What each one
is and the exact recipe: [filing.md](filing.md). The same set with `full8` in
the name is of the unfenced `full8` layout, kept for comparison.

| Figure | What it shows |
| --- | --- |
| `filing_full12_die_all.png` | whole die, 1243 x 1254 µm, every drawn layer |
| `filing_full12_die_{poly,li1,met1,met2,met3,met4,met5}.png` | one conductor layer each |
| `filing_full12_die_cells.png` | device layers only: wells, diffusion, poly, implants |
| `filing_full12_zoom_all.png`, `filing_full12_zoom_cells.png` | 25 µm at the die centre, all layers / device layers and li1 |
| `filing_full12_floorplan.png` | placed logic cells coloured by their block fence, 18 fences outlined and labelled, every pin named on the die edge |

The same set from `full14` (`filing_full14_*.png`, 12 files, same recipe with
`TAG=full14`): as `full12`, with the pins in functional groups evenly spread
per edge. The candidate to replace `full12` in the filing ([filing.md](filing.md)).

The pad-ring chip, run `chip8` (`chip/runs/chip8/final/gds/chip_top.gds`,
sha256 `8949b5ed53763930…`), [padring.md](padring.md). The filed layout from 2026-11-09 ([filing.md](filing.md)).

| Figure | What it shows |
| --- | --- |
| `padring_chip8_floorplan.png` | the plan: every I/O cell where it is placed, coloured by kind and named by its chip pin, the core with its block fences (`tb/padring_plot.py <out.png> runs/core17/24-uatr-createfences/fences.json`) |
| `padring_chip8_floorplan_filing.png` | the same plot with a neutral title (no project name), for the filing |
| `padring_chip8_die_all.png`, `_die_{poly,li1,met1,…,met5}.png`, `_die_cells.png` | whole die, 1870 x 1880 µm, as the `filing_*` set |
| `padring_chip8_corezoom_all.png`, `_corezoom_cells.png` | 25 µm at the die centre inside the core, as `filing_*_zoom_*` (`render_filing.py`, defaults): standard cells and their wiring |
| `padring_chip8_zoom_all.png`, `_zoom_cells.png` | 420 µm at the bottom-left corner (`ZOOM_UM=420 ZX_UM=260 ZY_UM=260`): corner cell, ring buses, pads, core ring and pad straps, the core's edge |

The render script names its files `filing_<TAG>_*`; these were renamed to
`padring_chip8_*` so they are not taken for filing figures.

These are of `full1`, which fails the antenna check (18 nets). The filed
layout and its plots will come from the run that passes; regenerate with the
`TAG` and `GDS` of that run.

## Data-sheet style set (`figures/datasheet/`)

The nine waveforms above and filing figures 3-5 ([filing.md](filing.md)),
redrawn in the style of a semiconductor data sheet, after the ADAU1978's:
black line art on white, bold upper-case labels, slanted edges, buses as
hexagons with their value, grey for undefined, a NOTES block inside the
drawing and a drawing number (`UATR-W1` to `W9`, `UATR-F3` to `F5`). PNG,
drawn at printed size (165 mm wide, 600 dpi), so they read at 100 % on an A4
page. The figures above stay as they are.

```bash
# seconds; reads the VCDs tb/make_waveforms.sh leaves in .sim/waves/
PY=$HOME/tools/wave-venv/bin/python bash tb/make_datasheet_figures.sh
```

- `tb/wave_datasheet.py` reads the VCDs with `wave2jpeg.py`'s reader (not
  changed) and the same signal lists. Edges closer together than the drawing
  can show become a dense band; a regular clock gets its measured frequency
  written on the band (24.576 MHz, 50.000 MHz).
- `tb/filing_diagrams_ds.py` draws filing figures 3-5.
- `tb/ds_style.py` holds the shared style: Liberation Sans Bold (Arial
  metrics), line weights, pins, arrowheads, NOTES block.

The NOTES of the FIFO-system and top-level figures say they were recorded
with the 16-channel configuration (410-byte payloads, FIFO depth 512); the
chip sends 602-byte payloads through a 1024-deep FIFO. The group heading in
`tb/waves/tdm8_rx_frame.txt` said "four implementations" over three traces;
it now names them (the existing `tdm8_rx_*.jpg` keep the old heading until
they are regenerated).
