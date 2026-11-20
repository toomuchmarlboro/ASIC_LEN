# drc — physical verification of the filed layout

Run `full12`: the 24-channel design with each RTL block fenced
([fences.md](fences.md)). **No violations remain**, so there are no
exceptions to list here. Each check below is the OpenLane step that produced
it, in `runs/full12/`. The run directory is not in git; its GDSII is, as
`gds/top_system_full12.gds.gz`.

| Check | Tool | Step | Result |
| --- | --- | --- | --- |
| Design rules | Magic, sky130A deck | `66-magic-drc`, `68-checker-magicdrc` | **0** |
| Design rules | KLayout, sky130A deck | `67-klayout-drc`, `69-checker-klayoutdrc` | **0** |
| Routing rules | OpenROAD detailed router | `50-checker-trdrc` | **0** |
| Layout vs schematic | Netgen | `72-netgen-lvs`, `73-checker-lvs` | **0 errors** |
| Stream-out consistency | KLayout XOR, Magic GDS against KLayout GDS | `64-klayout-xor`, `65-checker-xor` | **0 differences** |
| Antenna | OpenROAD `check_antennas` | `49-openroad-checkantennas-1` | **0 nets, 0 pins** |

## Antenna: how it got to zero

OpenLane 2.3.10 repairs antennas only after global routing. On this design,
violations appear after detailed routing, once the real wires exist. The
16-channel runs `full1`-`full4` all ended with 7 to 51 violating nets
([runs.md](runs.md)). `flow/` adds a step right after detailed routing:
check, insert diodes, reroute incrementally, up to `UATR_DRT_ANTENNA_PASSES`
passes.

| Run | Before pass 1 | Pass 2 | Pass 3 | Pass 4 | Pass 5 | Final |
| --- | --- | --- | --- | --- | --- | --- |
| `full7` (16 channels) | 20 | 1 | 0 | | | **0** |
| `full8` (24 channels) | 69 | 2 | 1 | 0 | | **0** |
| `full10` (fenced, margin 20 %) | 317 | 12 | 1 | 1 | 1 | **1** |
| `full12` (fenced, margin 50 %, filed) | 349 | 20 | 1 | 1 | 0 | **0** |

Fencing lengthens the wires between blocks, so `full12` starts with about
five times as many violating nets as `full8`. In `full10` one net
(`net3297`, met1 side-area ratio 1.25 times the limit) survived three passes
at the 20 % margin. A 50 % margin closes it: `full12` reaches zero on pass 5.
The diodes are standard `sky130_fd_sc_hd__diode_2` cells, 8 329 of them in
`full12` (772 in `full8`). They are in the layout and in the LVS netlist.

## Not failures, recorded for completeness

The static timing step reports electrical-rule warnings that do not fail
signoff (`metrics.json`, `design__max_*_violation__count`):

| | `full8` | `full12` |
| --- | --- | --- |
| Max slew | 130 | 4 803 at the slow corner (ss, 100 °C); 344-486 at the fast corners |
| Max capacitance | 1 | 129 |
| Max fanout | 460 | 898 |

The worst slews in `full12` (about 3.6 ns against a 0.75 ns limit) are on
long nets with small drivers. Some of those nets carry up to 11 antenna
diodes, added after the last resizing step, so nothing re-sizes their
drivers. Post-GRT design repair (`RUN_POST_GRT_DESIGN_REPAIR`) did not change
the count, because it runs before the diodes go in. Timing, which accounts
for these slews, passes in every corner: setup +5.97 ns, hold +0.16 ns. Like
the `full8` warnings, these limit how a fabricated part would behave at the
edges; this layout is for registration and is not fabricated.

## The pad-ring chip, run `chip8` (the filed layout)

The 24-channel core (`core17`) inside an I/O ring of SkyWater's pad cells
([padring.md](padring.md)). Steps in `chip/runs/chip6/` (to parasitic
extraction) and `chip/runs/chip8/` (timing onward).

| Check | Tool | Result |
| --- | --- | --- |
| Design rules, full GDSII (pads included) | KLayout, `sky130A_mr.drc`, front end and back end | **0** |
| Design rules | Magic, pads as the PDK's abstract views (`UATR.MagicDRC`) | **8, waived** (W1 below): all 8 are on the I/O ring alone too; 0 of ours |
| Routing rules | OpenROAD detailed router | **0** |
| Stream-out consistency | KLayout XOR, Magic GDS against KLayout GDS | **0 differences** |
| Layout vs schematic | Netgen, pads as black boxes | **0** errors: 697 devices, 1 049 nets, match uniquely |
| Antenna | OpenROAD `check_antennas` | **0** |
| Power grid (`vccd1`, `vssd1`) | OpenROAD `check_power_grid` on the finished grid (`UATR.PowerGridCheck`) | **0** |
| Electrical rules | OpenSTA, 9 corners | max slew **0**, max cap **0**, max fanout **0** |

The 8 Magic errors on the ring: `nwell.4` (an nwell must contain a
metal-connected N+ tap) in the abstracts of the 3.3 V supply pads, which keep
the nwell but not the taps; 1 or 2 per placed pad. The core itself is checked
in its own run (`core17`: Magic 0, KLayout 0, LVS 0, XOR 0).

**Waiver W1 (accepted by the owner, 2026-11-08): the 8 `nwell.4` errors.**

| | |
| --- | --- |
| Rule | `nwell.4`: every nwell holds a metal-connected N+ tap |
| Count | 8 in Magic's report of `chip8` (`magic__drc_error__count` 0 counts only the chip's errors the ring alone lacks; the raw count is `uatr__magic_drc__chip_count` 8) |
| Where | inside the abstract views of the four 3.3 V supply pad types, `sky130_ef_io__{vddio,vssio,vdda,vssa}_hvc_clamped_pad`; 1 or 2 per placed pad |
| Why it is not a defect | the abstracts keep the pads' nwell as a blockage but drop the taps that are in the full cell. SkyWater's LEF has the same nwell blockage (reading the pads from the LEF gives the same 8). KLayout's manufacturing deck finds no `nwell.4` error on the full GDSII, where the taps are present |
| Why not fixed | the errors are inside SkyWater's cells, copied unchanged; clearing them means editing third-party cells or dropping the 3.3 V supply pads |
| Ours | 0: the I/O ring alone, checked the same way, has the same 8 |

Inside SkyWater's cells, Magic reports, with the cells as the PDK's full
Magic views, 117 109 errors on the chip (`dev11`; 3 910 in one
`gpiov2_pad_wrapped`, 34 in one `vddio_hvc_clamped_pad`), and with the cells
re-read from SkyWater's GDS 1 293 459, most of them artefacts of reading
transistors split across sub-cells. KLayout's manufacturing deck reports
none. These are the PDK's cells as shipped, copied unchanged; they are not
changed here.

## The second-filing chip, run `chip24t` (2026-11-18)

Three decimator macros (`decimpoly1`), the flat logic and the clock monitor
inside the I/O ring ([floorplan24.md](floorplan24.md)). Steps in
`chip24/runs/chip24t/`. The flow ran to the end of signoff; OpenLane exited
with status 2 only because its hold checker fails on `max_tt` (2 paths,
below). The GDSII is `56-uatr-klayoutstreamout/chip_top.klayout.gds`
(488 869 706 bytes, sha256 `0361e19662fd653d…`); there is no `final/`
folder, because OpenLane writes it only when the flow ends without error.

| Check | Tool | Result |
| --- | --- | --- |
| Design rules, full GDSII (pads and macros included) | KLayout, sky130A deck (`63-checker-klayoutdrc`) | **0** |
| Design rules | Magic, pads as abstracts (`UATR.MagicDRC`) | **8 ours** (met2.3b, R1 below) + 7 on the I/O ring alone (`nwell.4`, as W1) |
| Routing rules | OpenROAD detailed router | **0** |
| Stream-out consistency | KLayout XOR, Magic GDS against KLayout GDS | **0 differences** |
| Layout vs schematic | Netgen, pads as black boxes | **0 errors** |
| Power grid (`vccd1`, `vssd1`) | `UATR.PowerGridCheck` | all shapes on both nets connected; 6 pad tabs strapped by pdngen, 10 by `UATR.PadPowerStraps`, 388 via stacks |
| Antenna | OpenROAD `check_antennas` | **1 net, 1 pin** (R2 below) |
| Gate level | `tb/run_chip24_gate.sh` on the routed netlist | tests 1-4 pass (`.sim/chip24t_gate.log`) |

### R1: 8 Magic `met2.3b`, east pads (open; owner to accept or reject)

| | |
| --- | --- |
| Rule | `met2.3b`: met2 wider than 3 um keeps 0.28 um from unrelated met2 |
| Count | 8: 4 at `pad_debug_led_tx` (x 5515.2, y 694.7-700.9), 4 at `pad_clkmon_rosc_div` (x 5515.2, y 2764.4-2770.9) |
| Where | at the tips of the gpiov2 pads' core-side met2 pins (`sky130_ef_io__gpiov2_pad_wrapped`, pins end at x 5515.435). The router joined ENABLE_H (y 697.655-697.935) to HLD_H_N (y 700.875-701.155), both on the pad's tie-high net `<pad>_hi`, with a 0.14 um met2 jog at x 5515.10-5515.24, and dropped a met2-met3 via on ENABLE_INP_H (`<pad>_lo`), 0.045 um past the pin's edge |
| Why it may not be a defect | no shape involved is 3 um wide; KLayout's sky130 deck, on the same GDSII, reports 0. The jog joins two pins of one net, so LVS is unaffected (0 errors) |
| Why not fixed | a fix means changing how the router reaches these two pads' tie pins (one tie cell per pin, or a routing blockage at the pin tips) and a new 5 h chip run. CLAUDE.md: relax rather than fix |
| Ours | yes: routing of this chip, not inside SkyWater's cells. In chip24r, chip24s and chip24t alike |

The 7 `nwell.4` are in the abstracts of the 3.3 V supply pads, as W1 for
`chip8`: the ring alone, checked the same way, has the same 7
(`uatr__magic_drc__io_ring_count`), so `magic__drc_error__count` counts only
the 8 above.

### R2: 1 antenna violation (open, deferred by the owner)

`net11019`, pin `fanout11011/A`, met2: partial area ratio 558.64 against 400
(1.40 times the limit), after the post-routing repair passes
(`45-openroad-checkantennas-1`). Antenna is outside the acceptance criterion
for this filing (owner, "except antenna").

### R3: timing outside the typical corner (open)

Post-route STA, `54-openroad-stapostpnr`, 9 corners. Worst slack in ns, with
the number of violating endpoints; "I/O" means paths to or from a pad.

| Corner | Setup | Hold | Max slew / cap |
| --- | --- | --- | --- |
| nom_tt | +5.808 | +0.020 | 3 / 1 |
| min_tt | +6.257 | +0.204 | 0 / 0 |
| max_tt | +5.363 | **-0.172** (2, reg to reg) | 3 / 1 |
| nom_ss | **-4.925** (10: 8 reg to reg, 2 I/O) | **-1.983** (14, all I/O) | 71 / 9 |
| min_ss | **-3.724** (8, reg to reg) | **-1.415** (11, all I/O) | 5 / 2 |
| max_ss | **-6.177** (13: 8 reg to reg, 5 I/O) | **-2.356** (17, all I/O) | 105 / 19 |
| nom_ff | +8.061 | **-0.140** (6, reg to reg) | 0 / 0 |
| min_ff | +8.439 | +0.003 | 0 / 0 |
| max_ff | +7.717 | **-0.295** (19, reg to reg) | 0 / 0 |

- Setup at ss: the 8 register paths all start at one flop (`_63293_`,
  `clk_rmii`) and end at one byte (`_54479_`-`_54486_`). The data path is
  about 28 ns at ss through repeater chains across the die, against the
  RMII period of 20 ns, which the RMII standard fixes. The I/O misses are the
  outputs `rmii_txd0/1`, `rmii_tx_en`, `i2c_sda`, `i2c2_scl` (-0.20 to
  -0.67 ns at `max_ss`).
- Hold at ss: inputs `rmii_crs_dv`, `rmii_rxd0/1` only.
- Hold at ff and `max_tt`: flop-to-flop pairs in `clk_board` and
  `clk_rmii`, worst -0.295 ns, from clock skew of 1.3-2.1 ns between
  distant leaves of the same tree.
- Max slew at tt: one net (`_28395_/Y` to `wire2258`), 1.517 against
  1.500 ns.
- Max fanout: 7 457 drivers over the limit of 10, clock-tree leaves and
  `fanout*` buffers; a design-rule limit, not timing.

The first filing (`chip8`) met all 9 corners. This chip has about 5 times
its die area (17.77 against 3.52 mm2), and that is the difference: paths and
clock trees that cross the macro lanes. At the typical corner, which the
gate-level check and the filing figures use, setup and hold are met with no
violation.
