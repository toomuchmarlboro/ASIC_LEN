# floorplan24 — floorplan of the second-filing chip (chip24)

2026-11-10, owner: "make a better floorplan that is realistic and do it
creatively". Source of truth: `chip24/floorplan.py` (writes
`chip24/floorplan.json`); figures `figures/chip24_preview_floorplan.png` and
`figures/chip24_preview_power.png` (`tb/floorplan_chip24.py`).

## Two levels of hierarchy, not three

The first version nested three levels: decimator macros in a core macro in the
I/O ring. That cannot be powered the way chip8 was: chip8's core was met4-only
and the chip's met5 straps crossed it, but a core holding met4 macros needs
met5 itself to feed them (notes/power.md). chip24 is therefore built as real
chips with hard macros are: the I/O ring, three hard decimator macros, and the
rest of the logic as flat standard cells around them, all in one run
(`chip24/config.json`). The power grid is then chip8's scheme with the
decimators in the core's place.

## Layout: three lanes, a front-end band, a back-end column

Die 6224 x 4564 um (was 6010 x 6032 in the 2 x 2 version: 22 % smaller).

The numbers in this section are for the 1680 x 3700 um macro. Since the
polyphase macro (2026-11-13) the die is 5724 x 3104 um: see "The polyphase
macro" at the end.

- **Lanes.** One decimator macro per TDM line (A: channels 1-8, B: 9-16, C:
  17-24), side by side, 1680 x 3700 um each (run decim8l, about 45 %
  utilisation). Every macro pin is on its top edge (`pin_order_decim.cfg`):
  192 data bits in on the left half, 192 out on the right, clock and control
  in the middle.
- **Front-end band** (280 um, across the top of the lanes, under the N pads).
  Cut into one segment per lane, so each lane's `tdm8_rx` is right above it
  and right below its own `sdata_in` pad. `fmt`, which takes all 3 x 192
  output bits, sits over the centre lane: the wide buses stay short and only
  `fmt`'s 8-bit FIFO port travels. The clock pad `clk_24m576` is over the centre
  lane as well, so the tree reaches the three lanes evenly. I2C bus 1 (the
  ADCs of lines A and B) sits over lane A, bus 2 (line C) over lane C, with
  the clock monitor and the status glue at the E end, next to their pads.
- **Back-end column** (480 um, west, facing the Ethernet pads). The CDC FIFO
  at the top, next to `fmt`: it is written in the audio domain and read in
  the RMII domain, and physically sits between the two. Below it UDP, ARP and
  the RMII MAC, down toward the RMII pads.
- **Channels.** 60 um between lanes and between lane A and the column: PDN
  straps and room for the few signals that cross.
- **Pads** (N 13, W 13, E 14, S 9). N: the audio inputs, each anchored over
  its lane, the clock, bclk/lrclk, I2C bus 1. W: Ethernet and the two
  50 MHz clocks. E: status, enables, I2C bus 2, the clock monitor outputs.
  S: a vccd1/vssd1 pair under each lane, plus analogue and I/O supplies.
  `chip24/pads.py` pins anchored pads ("name@x") and spreads the rest.

Fences: `flow/fences.py --plan chip24/floorplan.json` (`UATR_FENCE_PLAN`)
places each block's fence exactly as planned; block areas are from run
core24fp's synthesis.

## The chip run

`olrun "cd <repo> && python3 chip24/chip_flow.py chip24/config.json <tag>"`
after the macro run has finished (the config takes its views from
`runs/decim8l30f/final`). The flow (74 steps) is the fenced flow of
`flow/uatr_flow.py` with chip8's pad steps: the I/O-pin placement steps
dropped (pads give the pins), `UATR.PlacePads` places the ring and the three
macros from `chip24/placement.json`, `UATR.PadPowerStraps` and
`UATR.PowerGridCheck` follow the PDN, and the pad-aware Magic/KLayout steps
replace the stock ones. Unlike chip8's chip flow it keeps STA, CTS and timing
repair: the logic is in this run now. `chip24/chip.sdc` carries the core's
internal constraints as well (ring clock `clk_rosc`, loop break, I2C/MDIO
inputs and clock-monitor outputs false).

Dry run `chip24dry` (preview macro views, to `UATR.CreateFences`): ring and
macros placed 0 off target; 7 + 9 tabs strapped; power grid all connected;
39 240 cells fenced into 19 blocks by the plan.

Found on the way: the merge A+B output registers drive nets that synthesis
names `u_core.n543[...]` (GHDL's name for the old formatter concatenation,
still in `top_system.v`), which `flow/blocks.py` counted as glue, putting 384
flops in the glue fence at the far east end. `n543` is now mapped like
`fmt_data` (bits below 192 to `u_merge_c`, the rest to `u_merge`): `u_merge`
796 cells, the three receivers 639/639/641.

## Chip runs, 2026-11-12: what failed and what changed

Macro views from `runs/decim8l30f/final` (2760 x 4150 um, signed off at the
40.69 ns audio clock). Die 9464 x 5254 um after the band grew to 480 um.

| Run | Outcome | Change that followed |
| --- | --- | --- |
| `chip24a_fail` | global routing GRT-0118 with a 280 um band | band 480 um; `GRT_ALLOW_CONGESTION`, `GRT_ADJUSTMENT` 0.15 as for the macro |
| `chip24b` | detailed routing DRT-0073, no access point for 3 west pad PAD pins: hold repair had put buffers between the RMII input ports and their pads | `RSZ_DONT_TOUCH_LIST` = the 33 signal port nets (`chip24/config.json`) |
| `chip24c` | routed, 0 DRC; signoff STA stalled: the macro SPEFs were not read (`MACROS.decimator.instances` empty), so 1.17 M macro nets were unannotated and OpenLane's filter_unannotated.py ran for hours; `clk_rosc` missing because the netlist escapes the ring cell's brackets | the three instances listed (no location: `UATR.PlacePads` places them); ring pin pattern `*ring_dly*23*.u_dly/X`; `STA_THREADS` 4 |
| `chip24d` | signoff STA of chip24c with the macro SPEFs: setup -40 ns, hold -9.8 ns (tt), 15 k slew violations; stopped by earlyoom (9 corners in parallel) | see below |
| `chip24e` | from `UATR.CreateFences` on chip24b's placement, with the changes below | |

Why chip24c failed timing: the `glue` fence was at the east end of the band,
but most of glue is in the RMII domain (`pc_mac_r`, the learned MAC address,
read by ARP, UDP and RMII) or the reset synchronisers, so its paths to the
Ethernet column on the west edge were 8-9 mm long, and the RMII clock tree
spanned the chip. 441 tie cells that only hold pad pins were fenced with glue
too, up to 9 mm from their pads. Post-CTS and post-GRT STA (estimated
parasitics) had already shown setup -11.7 ns after global routing.

Changes for `chip24e`:
- `glue` moved into the column, under the FIFO (`chip24/floorplan.py`).
- Tie cells that drive only pad pins are left out of every fence
  (`flow/fences.py`, `pad_tie`), so the placer puts them by their pads.
- `RUN_POST_GRT_RESIZER_TIMING` on: setup and hold repaired again on the
  global-routing parasitics.
- `lrclk_out` made a false path like `bclk_out` (`chip24/chip.sdc`, reason
  there): the ADCs sample it on `bclk_out`, not against the clock pin.

chip24e after CTS and hold repair (tt): setup +4.55 ns, hold +0.44 ns, TNS 0.

Signoff of the full chip (owner's decision, 2026-11-12): KLayout DRC and LVS
run side by side (`chip24/signoff_parallel.sh`), and Magic DRC is not run on
the full chip (`RUN_MAGIC_DRC` false). The decimator macros are Magic-DRC
clean in their own run (decim8l30f); KLayout DRC covers the whole GDSII.

## The polyphase macro: geometry and runs chip24p to chip24t (2026-11-13 to 18)

With the polyphase delay lines ([decim24.md](decim24.md)) the macro is
`decimpoly1`, 1500 x 2000 um. The arrangement is unchanged; the numbers
(`chip24/floorplan.py`):

| | |
| --- | --- |
| Die | 5724 x 3104 um (was 9464 x 5254 with decim8l30f) |
| `CORE_AREA` | 242 um in from the die edge on every side |
| Lanes | macros at x 802, 2362, 3922, y 262; 60 um between lanes and to the column; 60 um east of lane C (20 um in chip24p, see below) |
| Front-end band | y 2362-2842 (480 um), 100 um above the macros' pin edge |
| Back-end column | x 262-742, full height |

| Run | Outcome | Change that followed |
| --- | --- | --- |
| `chip24p` | routed, 0 routing DRC, antenna 0; setup +0.40 / hold -0.61 ns (tt), setup -7.23 ns (ss); LVS 5 396 errors, Magic 11 892, KLayout 20, XOR 10 | east margin 20 -> 60 um (the strip east of lane C got no tap cells: floating n-wells under fillers and 131 pad tie cells, the LVS and most Magic errors); `pad_power.py` spacing check includes vias (met4/via4 errors, XOR); static outputs (enables, resets, LEDs) false paths in `chip24/chip.sdc`; hold margins 0.25/0.2 -> 1.0 ns |
| `chip24q` | stopped in detailed routing: the 1.0 ns margins added 36 883 hold buffers (chip24p 12 505), 29 990 violations at iteration 11 | margins back to 0.25/0.2 (owner); clock leaf buffers pulled to their flops (`uatr_pull_leaves` in `flow/fence_dpl.tcl`: 66 leaves up to 2.2 mm from their flops) |
| `chip24r` | routed; hold -4.2 ns (tt), setup -9.0 ns (ss); LVS 12 errors, Magic 67, KLayout 10, XOR 10 | see the three causes below |
| `chip24s` | LVS 0, KLayout 0, XOR 0, Magic 8 (+7 ring); hold -1.16 ns (tt, 71 endpoints), setup +3.22 ns (tt) | long-wire buffers upsized (below) |
| `chip24t` | **LVS 0, KLayout 0, XOR 0, Magic 8 (+7 ring); setup +5.81, hold +0.02 ns (tt), no violations at tt; gate level passes** | none: the second-filing layout ([results.md](results.md), [drc.md](drc.md)) |

The three causes found in chip24r:

1. **Buffer chains dragged to one end.** `uatr_assign_ungrouped`
   (`flow/fence_dpl.tcl`) put every new buffer in the fence of the cells it
   connects to. A buffer that connects only to other buffers followed its
   neighbours, so whole chains collapsed: the `clk_board` tree crossed the die
   twice through two 6 mm wires (4.46 ns skew), and a reset wire was left as
   one weak buffer driving 5.4 mm. Now clock-tree buffers that drive only
   buffers, and the resizer's `wire*`, `max_length*` and `fanout*` buffers,
   go to the fence nearest where the tool placed them (`uatr_by_position`,
   `uatr_nearest_fence`). Rerun of chip24r's CTS offline: hold -3.89 ->
   -1.25 ns, skew 4.46 -> 2.75 ns before repair.
2. **Power short into the pad buses.** pdngen's met3-met4 connect put via3
   arrays where core met4 stripes crossed a pad's met3 VCCD1 pin and pulled
   the stripes down into the pads, across the pads' met4 AMUXBUS_A,
   AMUXBUS_B and VSSA buses: LVS merged them with `vccd1`, and 21 met4.5b at
   x 1488. That connect is removed (`chip24/pdn_cfg.tcl`, [power.md](power.md)).
3. **Overlapping via stacks.** `pad_power.py`'s stacks overlapped pdngen's
   via arrays at x 1641, 3180 and 4562; Magic and KLayout redraw merged vias
   differently, giving the 10 XOR differences and 38 via4.2. A new stack now
   keeps clear of every existing via, whatever its net.

After those, chip24s still failed hold at tt (-1.16 ns): buffers placed over
a macro are moved to a fence edge, so the `clk_rmii` trunk was left with
small buffers driving the 2 mm across `u_decim_a` (`wire1146`, clkbuf_2,
0.52 pF). `uatr_upsize_long` (`flow/fence_dpl.tcl`) now gives a clock-tree or
long-wire buffer at least x8 when its net spans more than 400 um
(`CTS_CLK_MAX_WIRE_LENGTH`) and x16 above 1 mm; hold-fixing delay cells keep
their size. It runs before every legalisation; in chip24t it upsized 334
buffers to x8 and 823 to x16 in all (3 and 15 of them at CTS). Standard-cell
area 1.0469 mm2 in chip24s, 1.0587 mm2 in chip24t (+1.1 %).

