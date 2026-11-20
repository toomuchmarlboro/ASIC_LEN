# decisions — non-obvious choices

One entry per choice: date, decision, alternatives, reason. Newest last.

## 2026-09-19 — Rootless Nix on the lab server

**Decision.** Run OpenLane through `nix-portable` in `~/tools/`, no root.

**Alternatives.** The Determinate Nix installer (needs root and `/nix`); Docker
(`docker.sock` is `root:docker`, the account is not in the group); asking the
server admin for either; conda packages for the point tools (off the
documented OpenLane 2 path, version drift).

**Reason.** No sudo, and user namespaces work. Cost and reproduction steps are
in [environment.md](environment.md). If an admin later installs Nix
system-wide, nothing here needs to change except the shell wrapper.

## 2026-09-19 — Active-low reset port on `tdm8_rx`

**Decision.** `src/tdm8_rx.v` takes `rst_n`, active-low, instead of the VHDL
`rst`, active-high. Asynchronous style kept.

**Authorised by.** The project owner, in session: "its fine if restructured".
This overrides the CLAUDE.md line about not restructuring reset trees, for
this change only. CLAUDE.md itself is not edited.

**Alternatives tried, all on `tdm8_rx`, synthesis only.**

| Attempt | Cells | Area µm² | Inverters |
| --- | --- | --- | --- |
| `rst` active-high port (`tdm8rx1`) | 1 094 | 15 687.5 | 451 |
| `wire rst_n = ~rst`, flops on `negedge rst_n` (`tdm8rx2`) | 1 094 | 15 687.5 | 451 |
| `SYNTH_ABC_BUFFERING` off, `SYNTH_ABC_AREA_USE_NF`, `AREA 1`: same result. `AREA 3`: 19 413.6. `DELAY 0`: 17 849.6 | not recorded | 15 687.5 to 19 413.6 | 451 (`DELAY 0`: 643) |
| `rst_n` as the port (`tdm8rx3`) | 644 | 13 998.4 | 1 |

**Reason.** Yosys folds an inverter on a reset back into the flop's polarity
before mapping. `dfflegalize` then re-inserts one `$_NOT_` per flop to reach
the library's active-low flop, and OpenLane's final `abc` does not merge them
(the standalone script had an `opt_merge` after `abc`, which is why the laptop
run showed one). Only a reset that is active-low at its source avoids it.
Post-route, `tdm8rx3` against `tdm8rx1`: 2 552 to 2 019 instances, 23 259 to
21 225 µm² (-8.7 %), die 52 005 to 46 796 µm², power -8 %.

**Consequences for later phases.** This is a convention to adopt, not a
one-off. The same per-flop inverter will appear in every module that resets
with an active-high `rst`. Give every converted module an active-low `rst_n`
port, and make the ASIC top-level reset an active-low input (`rst_n`), so no
inverter is left for Yosys to fold across the flattened hierarchy. `top_system`
on the FPGA is not touched. Where the VHDL derives `rst` from something
active-high, invert once in the top level.

**Verification of the change.** [phase0.md](phase0.md), *Netlist-to-RTL check*.

## 2026-09-19 — Hold slack margin 0.1 ns to 0

**Decision.** `PL_RESIZER_HOLD_SLACK_MARGIN` and `GRT_RESIZER_HOLD_SLACK_MARGIN`
set to 0 in `config_tdm8_rx.json`.

**Alternatives.** Keep the 0.1 ns default (447 to 450 hold delay cells, the
largest single growth item in the layout); change CTS settings to cut skew
(no effect on hold cell count in any of nine runs); change the RTL (nothing to
change, the shift register is the design).

**Reason.** The hold cells exist because a 255-stage flop-to-flop shift
register has paths shorter than the clock skew. The default margin roughly
doubles them. Measured: 450 to 246 hold cells, about 2 000 µm² (-9.6 %).
Result is hold slack of +11 ps at the worst of nine corners, with no
violations.

**Cost, stated plainly.** That is no cushion. It is acceptable because this
layout is registered and not fabricated, and no silicon has to tolerate
process variation beyond what the signoff corners cover. It would be the wrong
setting for anything that will run. **Revisit for the full chip:** the margin
is applied to `config_tdm8_rx.json` only. `config.json` is unchanged.

## 2026-09-19 — CTS sink clustering size 25 to 8

**Decision.** `CTS_SINK_CLUSTERING_SIZE` 8 in `config_tdm8_rx.json`.
`CTS_SINK_CLUSTERING_MAX_DIAMETER` left at its default 50.

**Alternatives.** Sizes 6, 7, 9, 10, 12 and diameters 30 and 50, eleven runs
in [runs.md](runs.md). Only 7 and 8 reach zero max-fanout violations. Diameter
30 doubles the clock buffers for no gain. Raising `MAX_FANOUT_CONSTRAINT`
instead would hide the violation rather than remove it.

**Reason.** The 33 violations were all CTS buffers, 14 to 17 sinks against the
PDK limit of 10, because one clock net feeds 450 flops. Size 8 clears them.
Chosen over 7 on clock buffer count (78 against 80).

**Caveat.** It is tuned to this design. 9 and 6 do not pass, so it is not a
robust rule. Expect to redo the sweep for the full chip, which has two clocks.

## 2026-09-19 — FIFO 512 deep, not 1024

**Decision.** `src/async_fifo.v` defaults to `ADDR_WIDTH` 9, 512 x 8.

**Alternatives.** 1024 x 8, the megafunction's size; 256 x 8.

**Reason.** A packet is 410 bytes and `udp_tx_core` reads it only after it is
complete, so 256 cannot work (confirmed, 154 dropped bytes) and 512 is the
smallest power of two. Measured peak occupancy with the real producer and
consumer is 410, or 464 with a 7 µs transmit-line stall. Stall tolerance at 512
is about 15 µs at 96 kHz and about 60 µs at 24 kHz, against a realistic worst
case of about 7 µs. 1024 would cost twice the storage, about 0.18 mm² more,
for headroom nothing uses. Evidence: [fifo.md](fifo.md).

**Cost.** Overflow is silent and unrecoverable, because `packet_formatter`
never checks `wrfull`. The margin is what protects against it. Revisit if the
line can ever stall longer than about 15 µs at 96 kHz.

## 2026-09-19 — Include the decimator (owner decision, needs re-confirmation)

**Superseded 2026-10-26:** the decimator is removed. See the entry of that date.

**Decision.** The ASIC includes `decimator`, so `C_DECIMATE` stays `true`, the
frozen firmware's default. Chosen by the project owner from three options.

**Alternatives.** Exclude it and set `C_DECIMATE := false` (the documented
known-good reference configuration, 96 kHz packets); or measure first.

**Status.** Made before the area was known. Measured afterwards: 3.99 mm² and
625 612 cells for the decimator alone, roughly ten times the rest of the
design. **Re-confirmed by the owner the same day, after seeing that figure**
("go do both"). A place-and-route feasibility run followed, see
[phase1.md](phase1.md). Full-effort synthesis is 5.43 mm²; the die is about
15.6 mm².

## 2026-09-19 — `SYNTH_STRATEGY "AREA 3"` for the decimator

**Superseded 2026-10-26:** with the decimator gone, `config.json` is back to
`AREA 0`, the brief's setting.

**Decision.** Synthesise the decimator with OpenLane's `AREA 3` script.

**Alternatives.** The default `AREA 0`, which was stopped after 30 minutes in
ABC on a 252 000-gate netlist, unfinished.

**Reason.** `AREA 3` finished in 7 minutes. It is the only strategy measured to
finish on this block. Whether the full chip keeps `AREA 0` for everything else
is a Phase 4 question.

## 2026-09-19 — Top-level defaults proposed, three applied on "proceed PLL"

Proposed first, with reasons in [clocking.md](clocking.md) and
[ports.md](ports.md). The owner then said "proceed PLL", and the first, second
and fourth were applied in `patches/0001-top-system-remove-pll.patch`, and the
third in `patches/0002-top-system-split-tristates.patch`. They can still be
reversed.

- **Applied.** Keep `clk_50m_board` as a third clock input rather than fold it
  into `rmii_ref_clk`. The config's `CLOCK_PORT` then has three entries.
- **Applied.** Replace `pll_locked` with an external active-low `rst_n`, keeping
  the packet's status bits and so the wire format.
- **Applied** in patch 0002 on "go do both". Split `eth_mdio` into `_i`,
  `_o` = 0, `_oe` = 0 like the I2C pins.
- **Applied.** Remove the `c3` phase-shifted clock and the LRCLK re-timing
  path, dead while `C_LRCLK_RETIME` is false.

## 2026-09-20 — Phase 2: convert to Verilog with `ghdl --synth`, in one pass

**Decision.** `src/` holds the whole chip as generated Verilog-2005, produced
by `synth/convert_vhdl.sh` in a single `ghdl --synth --out=verilog` pass from
the patched top. No module is hand-converted.

**Superseded on the same day:** the first decision was to keep VHDL end to end
through the GHDL Yosys plugin, on the strength of `CLAUDE.md`'s "keep VHDL end
to end and skip the conversion entirely". That reading ignored the definition
of done ("`src/` contains synthesisable Verilog"), the Phase 4 config
(`dir::src/*.v`) and WORKFLOW.md's Phase 2 route. The owner caught it. The
plugin is still used, as the reference side of the equivalence proofs.

**Why one pass and not file by file.** Three modules take generic values from
the top. Converting files separately bakes in the entity defaults instead -
`BOOT_DELAY_CYCLES` 2 000 000 rather than 7 500 000, and so on - which would
produce a chip that boots wrongly and looks fine. See
[conversion.md](conversion.md).

**Alternatives.** Per-module `ghdl --synth --out=verilog` into `src/*.v`, which
is WORKFLOW.md's Phase 2 route; or hand conversion, which `CLAUDE.md` says to
use only for what the plugin rejects.

**Reason.** `CLAUDE.md` allows one day to try the plugin before falling back.
It took well under a day: the whole chip imports and synthesises in 3.5 minutes
to 628 684 cells, `check` clean, no Altera references. Four things were needed
(`--latches`, `read_liberty` before `check`, the lpflow exclusion, and the FIFO
blackbox swap), all recorded in [conversion.md](conversion.md). Keeping VHDL
means the FPGA sources stay the single source of truth, there is no generated
Verilog to re-verify or to drift, and the DTLST provenance chain is shorter:
our VHDL, our patches, one tool, the netlist.

**Cost.** OpenLane's own `VHDL_FILES` path calls `ghdl` without `--std=08` or
`--latches`, so the Phase 4 flow cannot simply be pointed at the VHDL. Either
the flow runs on a netlist produced by `synth/run_top_ghdl.sh`, or those two
flags have to reach OpenLane's ghdl call. That is the first thing to settle in
Phase 4.

## 2026-09-20 — `tb_chain` and `tb_tdm16` are not usable as gates

**Decision.** Replace them: `tb/tb_tdm16_merge_gate.v` for `tdm16_merge`, and
the top-level `tb/tb_top_port.vhd` for the chain. Record `tb_chain`'s failure
rather than work around it.

**Reason.** `sim/tb_tdm16.vhd` has no assertions at all, and `sim/tb_chain.vhd`
fails on the unmodified FPGA sources. Neither can gate this port.
[conversion.md](conversion.md) has the evidence for both.

**Open.** `tb_chain`'s failure is not diagnosed. It is on the FPGA side, not
ours, but it deserves an hour before anyone trusts the `sim/` directory again.

## 2026-09-24 — Fix the two CDC weaknesses rather than document them

**Decision.** Add `patches/0004-top-system-reset-release-sync.patch` (a
two-flop reset-release synchroniser per clock domain) and
`patches/0005-top-system-sync-i2c-pads.patch` (two flops on each I2C pad input
in the rmii domain). Owner's instruction, after both were written up as open
risks in [integration.md](integration.md).

**Alternatives.** Leave them and declare the reset a false path, which is
defensible for a layout that is registered and never fabricated; or patch
`i2c_master` itself instead of the top level.

**Reason.** Both are cheap and both are the kind of thing a reviewer of a
layout design would ask about. Measured cost for the pair: **+31 cells and
+185 µm² on a 4.21 mm² chip, 0.004 %.** The I2C synchroniser went in the top
level rather than inside `i2c_master` so the vendored module stays untouched
and the change stays in one file.

**Consequence.** The design is deliberately **no longer bit-identical** to the
FPGA original: each domain leaves reset two of its own clocks later, and the
I2C level arrives two rmii clocks later. Measured, not assumed: `lrclk_out`
shifts by exactly 81.38 ns (2 audio clocks) and `adc_rst_n` by 40 ns (2 board
clocks), with activity on every output otherwise unchanged. `tb_top_port`
gained `G_EXPECT_EQUAL` and `G_SDATA_LFSR` to make that measurable rather than
a failure. Full evidence in [integration.md](integration.md).

**Still not fixed:** the ten debug status bytes cross without coherency
(crossing 3). They are diagnostics, a one-frame inconsistent value is harmless,
and fixing it would mean a handshake or a hold register in the vendored source.

## 2026-10-26 — Remove the decimator; the full chip carries 96 kHz

**Decision.** `patches/0006-top-system-remove-decimator.patch` deletes
`u_decim`, its component, `C_DECIMATE` and the selection mux, so
`packet_formatter` takes `tdm16_merge` directly. `src/decimator.v` is gone.
Owner's instruction ("full chip with no decimator, we strip decimator
entirely"), given when asked how to proceed after the 8 October gate.

**Context.** The gate passed with no full-chip layout. The brief's answer is
the fallback scope (audio path only, no FIFO). The owner chose the full chip
instead, minus the one block that made it infeasible: the decimator was about
95 % of the area and alone did not finish routing in 4 hours.

**Alternatives.** The fallback scope; the full chip with the decimator; setting
`C_DECIMATE := false` and leaving the instance for synthesis to strip. The last
was rejected because "stripped entirely" should mean the netlist and the
provenance chain contain no decimator, not that an optimiser happened to remove
it.

**What it costs and what it changes.**

- Packets are 96 kHz again, the configuration the FPGA source calls the
  known-good reference. Wire format is unchanged; packet rate is 4x the
  decimated build. Hosts set for 24 kHz need their rate constant changed.
- Whole-chip synthesis, `synth/run_src.sh`: 637 127 cells and 4.21 mm² down to
  **32 227 cells and 0.279 mm²**, `check` clean, no latches.
- FIFO margin. At 96 kHz the 512-deep FIFO tolerates about 15 µs of line stall
  against a realistic 7 µs ([fifo.md](fifo.md)): about 2x, not the 8x the
  decimated stream had. The 2026-09-19 FIFO decision rests on the 96 kHz
  figure and still holds; the margin is thinner.
- Every other module is unchanged. With GHDL's net numbering normalised, only
  `top_system.v` differs from the Phase 3 output, so the Phase 2 formal proofs
  carry over.

**Verification.** `tb/run_top_port.sh --fast`, 20 ms, now builds the legacy
reference with `C_DECIMATE := false`, the configuration patch 0006 must equal
(patches 0004/0005 still shift reset release, so `EXPECT_EQUAL=false`):

| Run | Result |
| --- | --- |
| `SDATA_LFSR=false` | toggle counts identical on all 17 outputs; `lrclk_out` +81.38 ns (2 audio clocks), `adc_rst_n` +40 ns (2 board clocks), the 0004 shifts and nothing else |
| `SDATA_LFSR=true` | identical except `rmii_txd(1:0)`, 0.03 %, the free-running-LFSR frame-phase artifact proved in [integration.md](integration.md); `rmii_tx_en` identical |

`rmii_tx_en` toggles 478 times against 118 in the 24 kHz build: the 4x packet
rate, so the stream really is undecimated.

## 2026-10-28 — 24 channels: six ADAU1978s, second I2C bus, ASIC-only

**Decision (owner).** The registered design becomes 24 channels: two more
4-channel ADAU1978s on a third TDM8 line, six parts in all. The 16-channel
layout is **not** filed; only the 24-channel one is.

- **I2C.** The ADAU1978 has four addresses (0x11/0x31/0x51/0x71), so parts 5
  and 6 sit on a **second, full I2C bus**: its own SCL and SDA, split into
  `_i/_o/_oe` like the first (six new pins), its own `i2c_master` instance.
- **Provenance.** ASIC-only. The change is written as patches 0007 onward on
  the vendored VHDL and verified in simulation; the 24-channel design has not
  run on the FPGA board. Recorded so the filing does not claim otherwise.

**As built** (the plan had five patches; the merge needed none, see below).
Detail and verification: [channels24.md](channels24.md).

| Patch | Change |
| --- | --- |
| 0007 | `packet_formatter`: generic `G_AUDIO_BYTES` (48); the top sets 72, a 602-byte packet |
| 0008 | `udp_tx_core`: generics `G_PAYLOAD_BYTES` (410), `G_CNT_MAX` (511); the top sets 602 / 1023 |
| 0009 | `adau_sequencer`: generic `G_LAST_ADC` (3); the second bus's instance sets 1 |
| 0010 | `top_system`: `sdata_in_C`, `u_rx_C`, a second unmodified `tdm16_merge` for line C, FIFO 1024, second I2C bus (master + sequencer, six pins) |

`tdm16_merge` is not patched: line C goes through a second instance, which
keeps it on the same edge-detect chain as A and B. Each module patch is
byte-identical in netlist to the FPGA source at its defaults, so the 16-channel
proofs carry over and only the top's instances are new. Synthesis
(`synth/run_src.sh`): 56 997 cells, 0.472 mm², against 32 227 and 0.279 mm²;
the FIFO's storage doubling is most of it.

## 2026-10-29 — Fence each block; file `full12` instead of `full8`

**Decision (owner).** Asked why the `full8` floorplan looked disorganised,
and offered either a clearer figure of the same layout or a re-placed layout,
the owner chose to fence every block. The filed layout becomes `full12`.

- **Why it looked disorganised.** The flow flattens the design and the placer
  optimises wire length, so blocks interleave wherever they talk. That is
  normal for standard-cell layout and is not a defect; DJKI does not judge
  tidiness. The change is presentational: in the filed layout, the
  architecture can be read off the silicon.
- **How.** OpenLane 2.3.10 has no fence setting; `flow/` adds one
  ([fences.md](fences.md)). Same RTL, same synthesised netlist, same die.
- **Cost.** 67 % more routed wire, 12 % more cells (buffers and diodes), 5 %
  more power. Three flow settings changed to close signoff: hold-repair
  margins 0.25 / 0.2 ns, post-GRT design repair on, post-DRT antenna margin
  50 %. (Correction 2026-11-08: the 0.2 ns routing-stage hold margin had no
  effect, because OpenLane's post-routing hold repair is off unless
  `RUN_POST_GRT_RESIZER_TIMING` is set; only the 0.25 ns placement-stage
  margin acted. Found in `core15`, [runs.md](runs.md).) More electrical-rule warnings ([drc.md](drc.md)). Timing margins came
  out slightly better.
- **Alternatives not taken.** Hardening the FIFO as a separate macro (would
  give one clean rectangle, leave the small blocks mixed); only redrawing the
  figure (no layout change).

Also from this request: the floorplan figure now names every pin at its place
on the die edge.

## 2026-11-07 — Pins in functional groups (`full13`); pad ring with the PDK's I/O cells

**Pins (decision: owner).** The `full12` pins sat wherever the pin placer put
them, nearest their blocks: 25 on the left, none on the right. `full13`
fixes them by function, evenly spread per edge (`pin_order.cfg`): audio on
top, Ethernet on the left, I2C and enables at the bottom, LEDs, reset and
status on the right. Presentational, like the fences; pins far from their
block cost some wire.

**Pad ring (decision: owner).** Offered the PDK's `sky130_fd_io` /
`sky130_ef_io` pad cells or self-drawn bond pads (metal only, no ESD), the
owner chose the PDK cells. **This conflicts with CLAUDE.md rule 2** (no
third-party layout in the output; the reason Caravel is excluded): the pads
are SkyWater's and Efabless's layout. So the padded layout is built as a
separate variant and is not filed unless the owner, after checking with the
IP consultant, decides otherwise; the ownership declaration
([djki_forms.md](djki_forms.md)) is written for the bare core. Plan:
[padring.md](padring.md).

**Approved (owner, same day):** "go pad ring now, i have approved, skywater
is open-source go ahead". The pads are Apache-2.0, so using them is allowed.
Still open for the IP consultant: the ownership declaration should claim the
core and its placement in the ring, not the I/O cells. Built under `chip/`.

Two consequences:
- **The die size is set** for this variant (`DIE_AREA` in `chip/config.json`),
  against the brief's "leave the floorplan automatic". A pad ring is fixed
  geometry: the cells must tile each side exactly. The core inside it is
  still sized automatically.
- **The core is hardened again as `core14`**: the same design and pin order
  as `full13`, with the power grid on met4 only and signal routing up to
  met4 (`FP_PDN_MULTILAYER=false`, `RT_MAX_LAYER=met4`). The chip-level grid
  needs met5 over the core to reach the core's power pins; `full13` uses met5
  for its own grid.

**How it came out (2026-11-08).** Built under `chip/` and signed off as run
`chip5` ([padring.md](padring.md), [runs.md](runs.md)). Three choices made
on the way, each a check method or a flow setting, none a design change:

- **Hold in the met4-only core.** `core14` and `core15` failed hold by 0.025
  and 0.044 ns after routing. OpenLane's post-routing hold repair
  (`RUN_POST_GRT_RESIZER_TIMING`) is off by default, so the routing-stage
  margin set since `full12` never acted. `core16` turns it on: hold +0.18 ns.
  The brief's "relax the constraint" was not needed: the clock uncertainty
  and SDC are unchanged.
- **LVS sees the pads as black boxes**, so the chip netlist describes them
  at their pins: each power pad's bond pad is its own chip pin and the ring
  buses are their own nets. Joined, as they are inside SkyWater's cells,
  LVS cannot see it and fails (75 errors, `dev7`).
- **Magic DRC takes the pads as the PDK's abstract views.** From SkyWater's
  GDS Magic reports 1.29 million errors that are reading artefacts; from the
  PDK's full Magic views, 117 109 that are SkyWater's cells as shipped (none
  of them in KLayout's manufacturing deck, which checks the whole GDSII).
  Neither is about our layout. With abstracts, Magic checks everything we
  drew, and the ring-only comparison shows ours is 0. Alternative not taken:
  waiving the pad errors by count, which cannot tell ours from theirs.
- **Every check runs in the flow** (`chip8`): XOR (two cells that are empty
  in SkyWater's GDS let through), chip-level static timing (core timing
  model, SkyWater's pad models, `chip/chip.sdc` with the libraries'
  electrical limits), and Magic DRC counting only errors the I/O ring alone
  does not have.
- **Port buffers stay next to their pins** (`core17`, `full14`): the fence
  hook had pulled `bclk_out`'s output buffer into its driver's fence, over
  1 mm from its pin (slew 3 ns at the pad, `chip5`).
- **The chip's output budget is 10 % of the period, not 20 %** (`chip8`).
  The brief's "relax the constraint": the core's 20 % covers everything
  outside the core, its output pad included; at chip level the pad is inside
  the analysed path, so 20 % for the board counted it twice (`lrclk_out`,
  −0.36 ns in `chip6`). Inputs keep 20 % (10 % made input hold fail,
  `chip7_inputs10`).

## 2026-11-08 — Accept the 8 Magic `nwell.4` errors of the pad-ring chip

**Decision: owner** ("Accept the 8 nwell.4"). Magic reports 8 `nwell.4`
errors on `chip8`, all inside the abstract views of SkyWater's four 3.3 V
supply pad types, and the I/O ring alone has the same 8; KLayout's
manufacturing deck finds none on the full GDSII. They are waived as W1 in
[drc.md](drc.md). Alternatives not taken: editing SkyWater's cells (rule 2,
and the cells are copied unchanged) or dropping the 3.3 V supply pads.

## 2026-11-08 — Filing figures 3-5 drawn, data-sheet style; figure 5 included

**Decision: owner**, on the figure style and on figure 5.

- Figure 4 (gate level) is drawn from the design's own sky130 netlist.
  Quartus's RTL and technology-map views were considered and not used: they
  show the 16-channel FPGA build, with the vendor PLL and FIFO, not this
  layout.
- Figure 5 (transistor level) is included ("Id rather leave it in"). Its
  circuits are those of SkyWater's `and2b_2` and `mux2_1` cells
  (Apache-2.0); the figure's notes say so, as the ownership declaration
  covers the layout, not the library's cells.
- All filing figures and the timing diagrams follow data-sheet style, after
  the ADAU1978 data sheet ("Figures must look like datasheet in style, do
  not scrap the old ones though"): `figures/datasheet/`. The earlier
  versions stay ([waveforms.md](waveforms.md)).

## 2026-11-09 — File `chip8`, the chip with the I/O ring

**Decision: owner** ("pindah chip8", after "i think we should use chip8" and
"why not use chip8 with pad rings?"). The filing moves from the bare core
(`full12`, then the candidate `full14`) to `chip8`: the core `core17` inside
the ring of SkyWater's pad cells ([padring.md](padring.md)). The 2026-11-07
entry kept it a separate variant until the owner, after checking with the IP
consultant, decided otherwise. The owner has decided; whether the consultant
has been asked is not recorded here.

- **Conflict with CLAUDE.md rule 2 stays, as an exception.** The ring (29
  signal pads, 12 supply pads, 4 corners, fillers) is SkyWater's and
  Efabless's layout, copied unchanged. The uraian's third paragraph says the
  standard cells and the I/O cells are SkyWater's and claims the core and its
  placement in the ring ([filing.md](filing.md)). The ownership statement's
  template wording is not changed. **Open: the IP consultant's view on that
  wording.** The rule in CLAUDE.md is not edited; this entry is the
  exception, as for the pad-ring variant itself.
- **The 8 Magic `nwell.4` errors stay waived** (W1, 2026-11-08): they are in
  SkyWater's 3.3 V pad abstracts, and the uraian's *Kinerja* says so.
- **What changes in the filing:** the die (1 870 × 1 880 µm), figures 1-2
  (`padring_chip8_die_all.png`, `padring_chip8_floorplan_filing.png`), figures 3-5
  drawn for the core `core17` (figure 3 has a note on the ring), the numbers
  in the uraian, and the pad ring named as SkyWater's. The layer plots,
  zooms and five simulation timing diagrams are Gambar 6-22. The text is in
  [filing.md](filing.md); the filled Word copies in `filing_templates/filled/`,
  with the `full14` version kept in `filing_templates/filled/full14/`.
- **Not changed:** the design, `core17`'s routed netlist and the pin order.
  The 24-channel design is still simulation-only on hardware, and the uraian
  says so.

## 2026-11-10 — Second filing: 24-channel decimation, clock monitor, new floorplan

**Decision: owner** ("run 24 with decimator, with ring oscillator clock
monitor, and a new layout/floorplan"; plan `rtl_change_review.md` version 2,
approved "go"). A second DTLST filing that differs from `chip8` in function
and floorplan. Deadline given: 2-3 days. AMS blocks (custom SRAM, POR, crystal
amplifier, ADPLL) were offered and left out: no analog experience on the team
and no time.

- **RTL root is `src/`** (owner: "use newest converted to verilog").
  `src/top_system.v` and `src/decimator.v` are hand-maintained from now on;
  `synth/convert_vhdl.sh` refuses to overwrite them (`FORCE_REGEN=1` rebuilds
  the first-filing design).
- **Decimator as three 8-channel instances**, one macro placed three times
  ([decim24.md](decim24.md)). Alternatives: 16 + 8 (the 16-channel macro did
  not route in 4 h), one 24-channel instance with a second multiplier (new
  scheduling logic, about 900k cells flat).
- **8-channel netlist from GHDL on a scratch copy** of the VHDL, not by
  hand-editing the converted 16-channel file (owner, after being shown the
  roughly 150 edit sites).
- **Gain fix, SH = C_COEF_BITS** (owner, "Fix: shift by 20"). The FPGA source
  has a x4 gain (clips above about -12 dBFS); the ASIC does not. The FPGA's
  decimated build still has it: worth fixing there too, separately.
- **Clock monitor** ([clkmon.md](clkmon.md)): four new pins, all driven by the
  ring-oscillator block (owner: keep all four).
- **Brief conflict:** this build is not behaviourally equivalent to the FPGA
  RTL. Equivalence is replaced by bit-exact checks of the decimator against a
  16-channel conversion and an integer model, and by the full-chip tests.

## 2026-11-13 — Decimator delay lines rebuilt as polyphase shift registers

**Decision: owner** ("Go change", after being told that the decimator's
register-array memory was the root of the chip's size, run time and timing
problems). `src/decimator.v` is now hand-written; details and checks in
[decim24.md](decim24.md).

- **Why:** the VHDL's block-RAM delay lines become 45 kbit of flip-flops per
  instance in standard cells, read through 24-bit 256:1 and 1368:1
  multiplexers. The macro routed only at 30 % utilisation (2760 x 4150 um),
  the chip was 9464 x 5254 um, and every full-chip run took 10 h or more with
  timing failures from long clock and signal wires (runs chip24c to chip24g).
- **What changed:** only the storage. Each channel keeps the two polyphase
  halves of each stage's delay line in shift registers that turn during the
  channel's burst, so every tap is read at a fixed place. Engines, schedule,
  coefficients, rounding and saturation are as in the conversion.
- **Equivalence:** every output word, `valid_out` and `saturated` identical,
  cycle for cycle, to the GHDL conversion (RTL and the routed macro netlist),
  and the existing reference-vector, 16-channel and full-chip tests pass.
  This is a change to the hardware structure of a block that is not on the
  FPGA (the 8-channel decimator never ran there), not to its behaviour.
- **Also changed:** the delay lines are cleared by `rst`. The FPGA's block RAM
  starts at zero; the conversion's arrays had no reset and powered up unknown.
- **Alternatives not taken:** an SRAM macro (OpenRAM is third-party layout,
  CLAUDE.md rule 2); dropping the decimator (the filing's main addition).


## 2026-11-14 to 18 — Chip runs: hold margins, clock leaves, acceptance criterion

- **Hold margins back to 0.25/0.2 ns, clock leaves pulled to their flops
  (owner, 2026-11-14, choosing "Leaf fix, margins 0.25/0.2").** The 1.0 ns
  margins of chip24q made the resizer add 36 883 hold buffers and detailed
  routing stalled; the late clock leaves were the cause of the worst hold
  failures. Run chip24r.
- **Run chip24s and chip24t (owner, 2026-11-17).** chip24s with the
  fencing, power-grid and via-stack fixes found in chip24r; chip24t started
  before chip24s finished, adding the long-wire buffer upsizing.
- **Acceptance criterion for the second-filing chip (owner): "working in
  simulation, except antenna".** chip24t meets it: the routed netlist passes
  the gate-level tests and LVS ties the layout to it; timing is met at the
  typical corner. The slow- and fast-corner misses, the 8 Magic `met2.3b`
  and the 1 antenna net are listed in [drc.md](drc.md) (R1-R3) and not
  fixed, per CLAUDE.md ("relax the constraint rather than fix the design").
  R1 (the `met2.3b`) is waiting for the owner to accept it as W1 was.
