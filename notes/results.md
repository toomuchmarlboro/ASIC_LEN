# Results

## tdm8_rx — synthesis, sky130_fd_sc_hd

Yosys 0.69, `synth_tdm8_rx.ys`, liberty `sky130_fd_sc_hd__tt_025C_1v80`,
`abc -D 40000`. Standalone module, no floorplan, no place and route.

| | |
| --- | --- |
| Cells | 644 |
| Cell area | 13 432.88 µm² (0.0134 mm²) |
| Sequential area | 11 260.80 µm² — 83.8 % |
| Flip-flops | 450 |

| Cell | Count | Area µm² |
| --- | --- | --- |
| `dfrtp_1` (posedge, async reset) | 449 | 11 235.78 |
| `dfrtn_1` (negedge, async reset) | 1 | 25.02 |
| `mux2_1` | 192 | 2 161.92 |
| `clkinv_1` | 1 | 3.75 |
| `nor2b_1` | 1 | 6.26 |

### Reading the numbers

The module is a shift register and a latch, and the area says so — 84 % of it
is flip-flops, and the combinational logic is five cells.

450 flops is the expected count, exactly: 255 of the 264 `shift_reg` bits, all
192 `ch_data_out` bits, `lrclk_d`, `lrclk_d2` and `sdata_f`. The nine missing
shift register bits are `shift_reg[263:255]`, which nothing reads — the
highest bit any slice touches is `255 + C_BIT_ADJ` = 254. They are dead in the
VHDL too; Quartus will have dropped them as well. Nothing to fix, and the
width must stay 264 as written.

The 192 `mux2_1` are the capture enable on the output latch: sky130 has an
enable flop (`edfxtp`) and a reset flop (`dfrtp`) but none with both, so the
enable becomes a feedback mux per bit. That is 2 162 µm², 16 % of the module,
and it is the price of the async reset on the output register.

The single `dfrtn_1` is `sdata_f`, the falling-edge input register.

At `FP_CORE_UTIL = 35` from `config.json` the core would land near
38 000 µm², about 195 µm square. For scale, that leaves a 16-channel system —
two of these plus `tdm16_merge` and `packet_formatter` — comfortably inside a
1 mm² die, which is the useful thing Phase 0 was supposed to establish.

Timing was not closed: `abc` was given the 40 ns target and the logic depth is
one mux, so there is nothing to close. Real numbers need STA after routing.

## tdm8_rx — post-route, OpenLane run `tdm8rx4` — current

OpenLane 2.3.10, sky130A, `config_tdm8_rx.json` as in the repo, `src/tdm8_rx.v`
with the active-low `rst_n` port. Every number is from
`runs/tdm8rx4/final/metrics.json` unless a command is given. Run record and
hashes: [runs.md](runs.md).

| | |
| --- | --- |
| Die | 211.03 x 221.75 µm, 46 795.9 µm² (`design__die__bbox`, `design__die__area`) |
| Core | 39 640.5 µm² (`design__core__area`) |
| Instance area | 19 446.2 µm² (`design__instance__area`), includes tap cells |
| Instances | 1 822, of which 562 tap cells and 1 260 logic and buffer cells. Fill and decap not counted (2 513) |
| Utilisation | 49.1 % (`design__instance__utilization`) |
| Wirelength | 26 976 µm (`route__wirelength`) |
| Power | 1.08 mW total: 0.82 internal, 0.26 switching. OpenLane default activity, not a measured workload (`power__total`) |
| Setup slack | +11.70 ns worst over all corners at `CLOCK_PERIOD` 40 ns. TNS 0 |
| Hold slack | +0.011 ns worst over all corners. TNS 0. **Thin by construction**, see below |
| Implied max clock | about 35 MHz on `bclk_in` (1 / (40 - 11.70) ns). Derived, generic SDC |
| Design frequency | 24.576 MHz BCLK (96 kHz x 256 BCLK/frame) |
| DRC | 0 (Magic `magic__drc_error__count`, KLayout `klayout__drc_error__count`, `route__drc_errors`) |
| LVS | 0 errors, 0 unmatched nets (`design__lvs_*`) |
| Antenna | 0 violating nets |
| Power grid | 0 violations on VPWR and VGND |
| Magic vs KLayout GDS XOR | 0 differences |
| Fanout, slew, cap | **0 violations** in all three (was 33 fanout in `tdm8rx1`) |
| `design__violations` | 0 |
| GDSII | `runs/tdm8rx4/final/gds/tdm8_rx.gds`, sha256 `ec53171cd29fc46180c66c6c9cc2604e941f03c7564bbb914e3d52ce17967124` |

Post-route cell mix, from `52-odb-cellfrequencytables/cell.rpt`: 450
`dfrtp_1`, 192 `mux2_1`, 1 `inv_2`, 248 `dlygate4sd3_1` (hold fixing), 208
`buf_2`, 78 clock-tree buffers (`clkbuf_*`), 562 tap cells.

### Where the area went, `tdm8rx1` to `tdm8rx4`

| | `tdm8rx1` | `tdm8rx4` | Change |
| --- | --- | --- | --- |
| Synthesis cells | 1 094 | 644 | active-low reset port |
| Synthesis area µm² | 15 687.5 | 13 998.4 | -10.8 % |
| Instance area µm² (final) | 23 258.6 | 19 446.2 | -16.4 % |
| Instances (final) | 2 552 | 1 822 | -28.6 % |
| Die area µm² | 52 005.4 | 46 795.9 | -10.0 % |
| Hold cells | 447 | 248 | hold margin 0.1 to 0 ns |
| Max-fanout violations | 33 | 0 | `CTS_SINK_CLUSTERING_SIZE` 25 to 8 |
| Power mW | 1.132 | 1.079 | -4.7 % |

Which change did what, from the sweep in [runs.md](runs.md): the `rst_n` port
(`tdm8rx3`) took instance area 23 259 to 21 225 µm². Hold margin 0 took it to
about 19 250. CTS cluster size 8 added back about 200 µm² of clock buffers and
removed all fanout violations.

### Choices this result depends on

- **Hold margin 0.** OpenLane's default keeps 0.1 ns of extra hold slack. It
  is set to 0 in `config_tdm8_rx.json`, so every corner meets hold with only
  11 ps to spare. Right for a layout that is registered and not fabricated;
  wrong for anything that will run. Entry in [decisions.md](decisions.md).
- **Cluster size 8 is tuned.** Sizes 7 and 8 reach 0 fanout violations; 6 and 9
  do not. A different design will need its own value.

### Synthesis versus final

| Stage | Cells | Area µm² | Source |
| --- | --- | --- | --- |
| Standalone Yosys 0.69 | 644 | 13 432.88 | `synth_tdm8_rx.ys`, above |
| OpenLane Yosys 0.46 | 644 | 13 998.43 | `runs/tdm8rx4/06-yosys-synthesis/reports/stat.rpt` |
| Final layout | 1 822 | 19 446.2 | `metrics.json` |

Cell counts now agree with the standalone run. The area difference is
`dfrtp_2` in OpenLane against `dfrtp_1` standalone; the resizer downsizes to
`dfrtp_1` later. Use the OpenLane numbers for anything quoted as this flow's
result.

### Caveats

- Timing used OpenLane's generic fallback SDC, no `PNR_SDC_FILE` given.
- Power is at default switching activity.
- The gate-level check is zero-delay. It shows the netlists compute what the
  RTL computes; hold timing rests on STA, not on that simulation.

---

## tdm8_rx — post-route, first run `tdm8rx1` (superseded)

Historical. Active-high reset port, default CTS and hold margin. Current
result is `tdm8rx4` above.

OpenLane 2.3.10, sky130A, `config_tdm8_rx.json`. Every number is from
`runs/tdm8rx1/final/metrics.json` unless a command is given. Run record:
[runs.md](runs.md).

| | |
| --- | --- |
| Die | 222.75 x 233.47 µm, 52 005.4 µm² (`design__die__bbox`, `design__die__area`) |
| Core | 44 317.5 µm² (`design__core__area`) |
| Instance area | 23 258.6 µm² (`design__instance__area`), includes tap cells |
| Instances | 2 552, of which 632 tap cells and 1 920 logic and buffer cells. Fill and decap are not counted (2 844 fill/decap instances) |
| Utilisation | 52.5 % (`design__instance__utilization`) |
| Wirelength | 31 783 µm (`route__wirelength`) |
| Power | 1.13 mW total: 0.83 internal, 0.30 switching, leakage negligible. OpenLane default activity, not a measured workload (`power__total`) |
| Setup slack | +11.86 ns worst over all corners, at `CLOCK_PERIOD` 40 ns. TNS 0 |
| Hold slack | +0.133 ns worst over all corners. TNS 0 |
| Implied max clock | about 35 MHz on `bclk_in` (1 / (40 - 11.86) ns). Derived, generic SDC |
| Design frequency | 24.576 MHz BCLK (96 kHz x 256 BCLK/frame), so the 40 ns target is about right |
| DRC | 0 (Magic `magic__drc_error__count`, KLayout `klayout__drc_error__count`, `route__drc_errors`) |
| LVS | 0 errors, 0 unmatched nets, 0 unmatched devices (`design__lvs_*`) |
| Antenna | 0 violating nets and pins |
| Power grid | 0 violations on VPWR and VGND |
| Magic vs KLayout GDS XOR | 0 differences (`design__xor_difference__count`) |
| Fanout | 33 max-fanout violations, all on CTS buffers. Slew and cap: 0. See [runs.md](runs.md) |
| GDSII | `runs/tdm8rx1/final/gds/tdm8_rx.gds`, sha256 `4a02cbb6ab1e18258fb4948b6135db8272b8f575b1921fba71b4ae5e42540268` |

Post-route cell mix, from `52-odb-cellfrequencytables/cell.rpt`: 450
`dfrtp_1`, 192 `mux2_1`, 451 `inv_2`, 447 `dlygate4sd3_1` (hold fixing),
about 350 clock-tree and other buffers, 632 tap cells.

### Synthesis versus final

| Stage | Cells | Area µm² | Source |
| --- | --- | --- | --- |
| Standalone Yosys 0.69 | 644 | 13 432.88 | `synth_tdm8_rx.ys`, above |
| OpenLane Yosys 0.46 | 1 094 | 15 687.55 | `runs/tdm8rx1/06-yosys-synthesis/reports/stat.rpt` |
| Final layout | 2 552 | 23 258.6 | `metrics.json` |

Use the OpenLane numbers, not the standalone ones, for anything quoted as
this flow's result. Why they differ: [runs.md](runs.md), `tdm8rx1`.

### Caveats

- Timing used OpenLane's generic fallback SDC, no `PNR_SDC_FILE` given.
- The power figure is at default switching activity.
- LVS proves the layout matches the synthesised netlist. It does not prove
  the netlist matches the RTL. That gate-level check was done afterwards, on
  the `tdm8rx4` netlists: [phase0.md](phase0.md).

## Full chip, 24 channels, pins by function — run `full14`, filing candidate

`full12` with the pins in functional groups, evenly spread per edge
(`pin_order.cfg`): audio on top, Ethernet on the left, I2C and enables at the
bottom, LEDs, reset and status on the right; port buffers kept next to their
pins, and OpenLane's post-routing hold repair on. Same RTL, netlist and die.
From `runs/full14/final/metrics.json`; record in [runs.md](runs.md).

| | |
| --- | --- |
| Die | 1243.2 × 1254.0 µm, 1.559 mm² |
| Cells | 91 373 (fill excluded) |
| Clocks | as `full12`: 24.576 MHz, 50 MHz, 50 MHz |
| Setup | worst slack **+4.68 ns**; no violations |
| Hold | worst slack **+0.14 ns**; no violations |
| Power | **32.4 mW**, typical corner, default activity |
| DRC / LVS / antenna / XOR | **0 / 0 / 0 / 0** |
| Gate level | `tb/run_top24.sh` tests 1-4 on the routed netlist ([runs.md](runs.md)) |

It supersedes `full13` (same pin order; hold +0.003 ns, and `bclk_out`'s
output buffer pulled into a fence over 1 mm from its pin).

## Second filing: decimators, clock monitor, I/O ring — run `chip24t` (2026-11-18)

Three hard decimator macros (`decimpoly1`, 1500 x 2000 um each), the flat
standard-cell logic in fenced blocks, and the ring-oscillator clock monitor,
in the I/O ring ([floorplan24.md](floorplan24.md), [decim24.md](decim24.md),
[clkmon.md](clkmon.md)). From `chip24/runs/chip24t/`; record in
[runs.md](runs.md), checks and open items in [drc.md](drc.md).

| | |
| --- | --- |
| Die | 5 724 × 3 104 µm, **17.767 mm²** (core 13.724 mm²) |
| Pads | 49: 33 signal, 16 supply (4 `vccd1`/`vssd1` pairs and the I/O supplies) |
| Macros | 3 × `decimpoly1`, 3.0 mm² each; 245 272 cells each (fill excluded) |
| Cells, chip level | 140 187 (fill excluded): 12 021 flip-flops, 26 894 logic, 26 045 timing-repair buffers, 2 485 clock buffers and inverters, 63 497 taps, 8 946 antenna diodes |
| Clocks | 24.576 MHz audio, 50 MHz RMII, 50 MHz board; ring oscillator declared at 25 ns |
| Timing, typical corner (`nom_tt`) | setup **+5.808 ns**, hold **+0.020 ns**; no violations |
| Timing, other corners | `min_tt` met; setup fails at ss (worst -6.18 ns), hold at ss (I/O only), `max_tt` and ff (worst -0.30 ns): [drc.md](drc.md) R3 |
| Power | chip level **193.9 mW**, `nom_tt`, default activity; each decimator macro 66.0 mW in its own run, so about **392 mW** in all. The pads' consumption is not modelled |
| DRC | KLayout (full GDSII) **0**; Magic 8 ours (`met2.3b`, [drc.md](drc.md) R1) + 7 in the pad abstracts (as W1) |
| XOR / LVS / power grid | **0 / 0 / 0** |
| Antenna | 1 net (1.40 times the limit), deferred: [drc.md](drc.md) R2 |
| Gate level | `tb/run_chip24_gate.sh` tests 1-4 pass on the routed netlist, zero delay, macros as `src/decimator.v` (`.sim/chip24t_gate.log`) |

## Chip with an I/O ring — run `chip8`, core `core17` (the filed layout, 2026-11-09)

The 24-channel core in an I/O ring of SkyWater's pad cells
([padring.md](padring.md)). The core, `core17`, is `full14` with the power
grid and routing on met4 and below.

| | |
| --- | --- |
| Die | 1 870 × 1 880 µm, **3.516 mm²** (core 1.559 mm²) |
| Pads | 41: 29 signal (10 in, 14 out, 5 bidirectional), 12 supply; 4 corners |
| Chip timing (9 corners, pads included) | setup **+3.705 ns**, hold **+1.249 ns**; no violations |
| Core timing (`core17`) | setup **+4.66 ns**, hold **+0.19 ns**; no violations |
| Core gate level (`core17`) | `tb/run_top24.sh` tests 1-4 pass on the routed netlist |
| Core power (`core17`) | 32.4 mW, typical corner, default activity; the pads' consumption is not modelled |
| DRC | KLayout (full GDSII) **0**; Magic **8, waived** (`nwell.4` in SkyWater's 3.3 V pad abstracts, [drc.md](drc.md) W1), ours 0 |
| XOR / LVS / antenna / power grid | **0 / 0 / 0 / 0** |
| Electrical rules at chip level | max slew 0, max cap 0, max fanout 0 |

The pads' timing models exist only for the typical corner, so the slow and
fast corners use typical pad delays. The chip's output budget for the board
is 10 % of the period (the core's is 20 %, which includes the output pad).

## Full chip, 24 channels, blocks fenced — run `full12`, the filed design

The `full8` design (same synthesised netlist, same die), placed with each RTL
block fenced into its own rectangle ([fences.md](fences.md)). Every number is
from `runs/full12/final/metrics.json` unless noted. Record: [runs.md](runs.md).

| | |
| --- | --- |
| Die | 1243.245 × 1253.965 µm = **1.559 mm²** (automatic floorplan, `FP_CORE_UTIL` 35; fences sliced from the core) |
| Standard-cell area | 768 269 µm², utilisation 50.6 % |
| Cells | **91 257** standard cells: 26 359 logic, 11 978 flip-flops, 19 263 timing-repair buffers, 3 461 clock-tree cells, 8 329 antenna-diode cells, 21 612 tap, plus fill |
| Cells out of synthesis | 38 605, as `full8` |
| Clocks | as `full8`: 24.576 MHz, 50 MHz, 50 MHz, mutually asynchronous |
| Setup | worst slack **+5.97 ns** over all corners; no violations |
| Hold | worst slack **+0.16 ns** (ff −40 °C); no violations |
| Power | **32.6 mW**, typical corner: internal 23.7, switching 8.9, leakage 0.001 |
| DRC | 0 (Magic, KLayout) |
| LVS | 0 errors |
| Antenna | 0 nets |
| Routed wire | 3.30 m |
| Ports | 37 (39 bits), plus power |

Placed logic cells by fence (`tb/floorplan_blocks.py` with the fence
membership): FIFO 44 227 of 61 316 (72 %), the three TDM receivers and two
merges 6 401, LRCLK generator 113, packet formatter 3 673, Ethernet (UDP TX/RX,
ARP, RMII TX/RX) 2 343, I2C (two masters, two sequencers) 3 257, glue 1 302.
120 cells (0.2 %) lie outside their fence.

**What fencing cost**, against `full8`: 67 % more routed wire (blocks can no
longer interleave at their borders), so 12 % more cells (buffers and antenna
diodes) and 5 % more power; three flow settings (hold-repair margins, post-GRT
design repair, antenna margin) to close it. Of the two hold margins only the
placement-stage one acted: the routing-stage one needs
`RUN_POST_GRT_RESIZER_TIMING`, off by default (found 2026-11-08 in `core15`). Timing margins are slightly
better.

### Caveats

- Power is at default switching activity, not from simulation.
- The electrical-rule warnings (max slew 4 803 at the slow corner, max cap
  129, max fanout 898) are reported and do not fail signoff; they would
  matter for a fabricated part ([drc.md](drc.md)).
- LVS proves the layout matches the post-route netlist. That the netlist
  matches the RTL is checked by simulation: [channels24.md](channels24.md).

## Full chip, 24 channels — run `full8`, superseded by `full12`

The same design without fences, the filing candidate until 2026-10-29.

OpenLane 2.3.10 (`flow/uatr_flow.py`: Classic plus antenna repair after
detailed routing), sky130A `0fe599b2…`, `sky130_fd_sc_hd`. Every number is
from `runs/full8/final/metrics.json` unless noted. Record: [runs.md](runs.md).

| | |
| --- | --- |
| Die | 1243.245 × 1253.965 µm = **1.559 mm²** (automatic floorplan, `FP_CORE_UTIL` 35) |
| Standard-cell area | 722 235 µm², core utilisation 47.6 % |
| Cells | **81 173** standard cells: 26 359 logic, 11 978 flip-flops, 16 899 timing-repair buffers, 3 298 clock-tree cells, 772 antenna-diode cells, plus fill and tap |
| Cells out of synthesis | 38 605 (`06-yosys-synthesis/reports/stat.rpt`), 0.531 mm² |
| Clocks | `clk_24m576` 24.576 MHz (40.69 ns), `rmii_ref_clk` 50 MHz (20 ns), `clk_50m_board` 50 MHz (20 ns), mutually asynchronous (`top_system.sdc`) |
| Setup | worst slack **+5.47 ns** over all corners; no violations |
| Hold | worst slack **+0.09 ns** (ff −40 °C); no violations |
| Power | **31.1 mW**, typical corner: internal 23.7, switching 7.4, leakage 0.001 |
| DRC | 0 (Magic, KLayout) |
| LVS | 0 errors |
| Antenna | 0 nets |
| Ports | 37 (39 bits), plus power |

Where the area goes (placed logic cells, attributed by `tb/floorplan_blocks.py`):
FIFO 43 420 of 58 789 (74 %), the three TDM receivers and two merges 7 147, LRCLK generator 76,
packet formatter 2 302, Ethernet (UDP TX/RX, ARP, RMII TX/RX) 2 102, I2C
(two masters, two sequencers) 2 771, glue 971.

The 16-channel reference, `full7`, for comparison: 0.853 mm², 41 150 cells,
setup +7.85 ns, 17.1 mW, all checks pass. It is not filed.

### Caveats

- Power is at default switching activity, not from simulation.
- The electrical-rule warnings (max slew 130, max cap 1, max fanout 460) are
  reported and do not fail signoff; they would matter for a fabricated part.
- LVS proves the layout matches the post-route netlist. That the netlist
  matches the RTL is checked by simulation: tests 1-4 of `tb/run_top24.sh`
  pass on `runs/full8/final/nl/top_system.nl.v` with the sky130 cell models,
  zero delay ([channels24.md](channels24.md)). Zero delay, so hold rests on
  STA. The 400 ms I2C test (5) was run on `src/*.v` only.
