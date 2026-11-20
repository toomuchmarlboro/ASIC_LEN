# RTL Change Review — 24-channel decimation, ring-oscillator clock monitor, new floorplan — plan version 2

Status: Approved (version 2, owner reply "go", 2026-11-10)

Purpose: the layout for a second DTLST filing. It differs from the filed `chip8`
in function (24-channel decimation to 24 kHz, an on-chip clock monitor) and in
floorplan (three hardened decimator macros). Deadline given by the owner:
2–3 days from 2026-11-10.

Revision history:
- v1, 2026-11-10: RTL root was the vendored VHDL plus patches, regenerated through GHDL.
- v2, 2026-11-10: per the owner, the RTL root is the newest converted Verilog in `src/`, edited directly. The 8-channel decimator is derived from the converted 16-channel `decimator.v`. All four monitor pins are kept.

## 1. Design and input summary

| Item | Value |
| --- | --- |
| RTL root | `src/` (Verilog-2005). The owner's instruction (2026-11-10): "use newest converted to verilog". `legacy/rtl/` (VHDL) and `patches/` are not edited and are not used to regenerate this build. |
| Decimator source | `src/decimator.v` as it stood before its removal in `53246a3`, recovered with `git show 53246a3^:src/decimator.v`. That is the GHDL conversion of `legacy/rtl/decimator.vhd`, 16 channels, 5 860 lines, proven against the VHDL in Phase 2. |
| Old specification | Not supplied as a written spec. Baseline behaviour is taken from the RTL and from `notes/channels24.md`, `notes/decisions.md`, `notes/phase1.md`. |
| New requirement source | Owner, in chat, 2026-11-10: "run 24 with decimator, with ring oscillator clock monitor, and a new layout/floorplan"; all four monitor pins kept. |
| Top | `top_system` (core, `src/top_system.v`), wrapped by `chip/chip_top.v` in the SkyWater I/O ring. |
| Baseline build | 24 channels, 96 kHz packets, no decimator. Synthesis 56 997 cells, 0.472 mm². Filed layout `chip8`. |
| Working tree | Clean at plan time (`git status`). |
| Analysis limits | No check was run for this plan (RSC-022). Area and run-time figures below are scaled from measured runs (`notes/phase1.md`, `notes/runs.md`), not measured for this design. |

## 2. Requirement comparison

| ID | New requirement | Current RTL behaviour (source) | Intended behaviour |
| --- | --- | --- | --- |
| R1 | Decimate all 24 channels 96 kHz → 24 kHz with the existing halfband FIR cascade. | No decimator. `src/top_system.v:1447-1449`: `fmt_data = {tdm16_out_int, merge_c_out[383:192]}` at 96 kHz. | Three decimator instances, one per TDM line (A, B, C), 8 channels each, feed the formatter at 24 kHz. |
| R2 | Decimator arithmetic unchanged. | Converted `decimator.v` (16 channels): filter, rounding, saturation, channel order. | Same arithmetic. Bit-exact against `UATR_TDM/sim/decim_ref_vectors.txt` (Python model) on every channel. |
| R3 | 24 channels must fit the cycle budget. | One 16-channel engine 2 uses 16 × 44 = 736 of 1024 cycles (`legacy/rtl/decimator.vhd:455`). 24 channels would need 1056, over budget. | Each 8-channel instance needs 8 × 44 = 352 of 1024 cycles. |
| R4 | On-chip clock monitor driven by a ring oscillator. | None. Three external clocks: `clk_24m576`, `rmii_ref_clk`, `clk_50m_board`. | A ring oscillator built from explicitly instantiated sky130 cells clocks a monitor. All four new output pins come from that block. |
| R5 | New floorplan. | `chip8`: one flat fenced core in the I/O ring. | Hierarchical: one hardened 8-channel decimator macro placed three times in the core, the rest fenced as before, four new pads. |

## 3. Affected modules and files

| Module | File | Proposed change | Reason |
| --- | --- | --- | --- |
| `decimator` | new `src/decimator.v`, derived from `53246a3^:src/decimator.v` | 16 → 8 channels, nothing else. Port, `in_reg` and `out_reg` widths become 192. The channel slice offsets based on 383/384 are rebased to 191/192. The last-channel compares on `wr_ch`, `ch1`, `ch2` go from 15 to 7. `ram1_a`/`ram1_b` shrink from 512 to 256 words and `ram2` from 2 736 to 1 368 words, with their address ranges. The `ramstyle` attributes and FPGA initial blocks are dropped, as in the other converted files. The header states the derivation. | R1, R3. The filter, the engine schedule, the addressing (`ch*32 + ptr`, `ch*171 + ptr`) and the rounding are kept as converted. |
| `top_system` | `src/top_system.v` | Four new output ports: `clkmon_audio_ok`, `clkmon_rmii_ok`, `clkmon_board_ok`, `clkmon_rosc_div`. Instances `u_decim_a` (`tdm16_out_int[383:192]`), `u_decim_b` (`tdm16_out_int[191:0]`), `u_decim_c` (`merge_c_out[383:192]`), each with `clk = clk_18m`, `rst = sys_rst_a`, `valid_in` = the current `fmt_valid` source. `fmt_data = {dec_a, dec_b, dec_c}`. `fmt_valid` = `u_decim_a.valid_out`. `saturated` left open, as in the FPGA source, where it was unread. One `clk_monitor` instance. The header changes from "DO NOT EDIT … regenerate" to "hand-maintained from the conversion at `91b9b47`". | R1, R4. All three decimators share reset and strobe, so they run in lockstep and their `valid_out` pulses coincide. |
| `clk_monitor` | new `src/clk_monitor.v` (Verilog-2005) | Ring: one `sky130_fd_sc_hd__nand2_1` (enable = `rst_n`) and an even number of `sky130_fd_sc_hd__dlygate4sd3_1`; the count is chosen from liberty delays for about 25–50 MHz at tt. Each monitored clock drives a divide-by-32 counter in its own domain. The counter MSB passes a 2-flop synchroniser into the ring domain, and edges are counted over a 256-cycle ring window. Two or more edges in a window sets `*_ok`, and a window with fewer clears it. `clkmon_rosc_div` = ring / 256. An `ifdef` behavioural ring is used for RTL simulation only. | R4. Explicit cells, because synthesis removes or breaks an inferred loop. |
| conversion guard | `synth/convert_vhdl.sh` | Stop with a message if `src/top_system.v` is marked hand-maintained, so a regeneration cannot silently overwrite this build. | Protects the edited `src/`. |
| flow | new `config_decim.json`; `config.json`; `top_system.sdc`; `pin_order.cfg`; `flow/fences.py` / `flow/blocks.py` if they fence macro instances | Decimator macro: `DESIGN_NAME decimator`, 40 ns, `SYNTH_STRATEGY "AREA 3"`, about 40 % utilisation. Core: `MACROS` with three placed instances (gds, lef, nl, spef, lib from the macro run); `src/decimator.v` out of the core's `VERILOG_FILES`; a ring clock in the SDC, asynchronous to the other three; ring cells `dont_touch` (`RSZ_DONT_TOUCH_RX`). | R5. |
| chip | `chip/chip_top.v`, `chip/pads.py`, `chip/placement.json`, `chip/pins.json`, `chip/config.json` | Four new output pads; new core size; re-placed ring. | R5. |
| tests | new `tb/tb_decim8.v` + script; new `tb/tb_clk_monitor.v` + script; `tb/tb_top24.v` extended or copied to a decimated variant | See section 7. | Verification. |
| notes | `notes/decisions.md`, new `notes/decim24.md`, new `notes/clkmon.md`, `notes/conversion.md`, `notes/runs.md`, `notes/results.md` | Record decisions, runs and figures. | Project convention. |

Not changed: every other file in `src/`, `legacy/rtl/`, `patches/`, the FPGA repository.

## 4. Design choices

| Rank | Strategy | Functional coverage | Change size | Compatibility | Complexity | Risk |
| --- | --- | --- | --- | --- | --- | --- |
| **1 (recommended)** | Three 8-channel instances. The 8-channel `decimator.v` is derived from the converted 16-channel file; one macro is hardened and placed three times. | R1–R5 | Width, compare and depth edits in a GHDL netlist; top wiring | Packet layout unchanged; rate 24 kHz, as in the FPGA's `C_DECIMATE true` build | Hierarchical flow: macro, core, chip | Edits sit in machine-written code with generated names; the per-channel bit-exact test is what catches a slip. The macro is about 300k cells and expected to take hours to route |
| 2 | As 1, but a new hand-written, parameterised Verilog decimator written from the VHDL | R1–R5 | About 250 new lines | Same | Same | Readable, but a rewrite instead of a derivation of the converted code; more new logic to verify |
| 3 | The converted 16-channel `decimator.v` unchanged for A+B, plus an 8-channel copy for C | R1–R5 | Smaller edit (C only) | Same | Two different macros | The 16-channel macro is the block that did not finish routing in 4 h at 19 GB |

## 5. Minimal-change rationale

- The decimator edit changes the channel count only. The filter, the schedule, the memories' addressing and the rounding stay as converted. That is why bit-exact checking against the Python vectors is meaningful.
- Splitting by TDM line keeps the existing `fmt_data` channel order (A 1–8, B 9–16, C 17–24) with no remapping.
- The monitor only reports. It does not reset or gate any domain, so the datapath does not depend on the ring's uncertain frequency.
- Excluded: latch-based or custom memory for the decimator (no time to verify), routing `saturated` to a pin, any change to the packet format, hosts or FIFO depth. The FIFO margin improves 4× at 24 kHz.

## 6. Open questions, assumptions, conflicts, risks

1. **Regeneration**: from this build on, `src/top_system.v` and `src/decimator.v` are maintained by hand. `synth/convert_vhdl.sh` can no longer reproduce `src/` and is guarded against overwriting it.
2. **Schedule risk**: the decimator macro P&R is the critical path. If it has not completed by midday on day 2, the fallback is to file the clock monitor and new floorplan without the decimator.
3. **Memory**: 46 GB on the server, shared by 5 users. The 8-channel macro is expected at about half the 19 GB measured for 16 channels. This is an estimate.
4. **Ring frequency** is known only from STA across corners, not from SPICE or silicon. The filing must say "estimated".
5. **Provenance**: the 24-channel decimated build has never run on the FPGA. The 16-channel decimator did, as the frozen firmware default. The filing must not claim hardware proof for this configuration.
6. **Hosts**: packets arrive at 24 kHz sample rate. The layout is unchanged.
7. **Brief conflict**: the brief requires behavioural equivalence with the FPGA RTL. This build is deliberately not equivalent: it is a new design. Equivalence is replaced by bit-exactness per channel against the decimator's golden model and against the converted 16-channel file, plus the existing checks for every unchanged module.

## 7. Proposed validation

All under `tbrun` / `olrun` (notes/environment.md). None has been run.

| Check | Command | Expected evidence | Status |
| --- | --- | --- | --- |
| V1 golden vectors | new `tb/run_decim8.sh`: 8-channel `src/decimator.v`, the 7 cases of `decim_ref_vectors.txt`, a different case per channel | OUT matched exactly on all 8 channels after group delay, 0 mismatches. The same harness on the converted 16-channel file also passes, which validates the harness | not run |
| V2 against the converted 16-channel file | same script, second mode: identical random input on channels 1–8 of both files | Every output sample equal per channel, 0 mismatches | not run |
| V3 integration | `tb/run_top24.sh` variant on `src/*.v` | Ethernet framing passes; packet rate 1/4 of the 96 kHz build; each of 24 channels' payload equals a reference decimator fed that channel's input | not run |
| V4 clock monitor | new `tb/run_clk_monitor.sh` (behavioural ring) and gate level with sky130 models | Each `*_ok` rises within 2 windows of start, falls within 2 windows of its clock stopping, and recovers on restart; no false loss at nominal | not run |
| V5 lint and synthesis | `bash synth/run_src.sh` | Cell count, area, `check` clean, no new latches | not run |
| V6 macro | `olrun "python3 flow/uatr_flow.py config_decim.json decim8a"` | GDS; DRC, LVS and antenna 0; setup and hold met | not run |
| V7 core | `olrun "python3 flow/uatr_flow.py config.json core24d"` | Same, with three macros | not run |
| V8 chip | `olrun "python3 chip/chip_flow.py chip/config.json chip24d"` | Same, in the I/O ring | not run |
| V9 ring STA | OpenSTA path report through the ring at ss/tt/ff | Ring period per corner | not run |

## 8. Approval

Do you approve plan version 2, including the listed RTL files, proposed behavior, and validation commands? Reply APPROVE, REVISE, or STOP.

## 8a. Physical plan change after approval (2026-11-10, owner request)

Not an RTL change. On the owner's request for a better, realistic floorplan,
the hierarchy became two levels (I/O ring + three hard decimator macros +
flat standard-cell logic, `chip24/config.json`) instead of macro-in-core-in-
ring, which could not be powered. The decimator macro is re-hardened tall
(1680 x 3700 um, pins on the top edge, `config_decim_lane.json`, run
decim8l); `config_core24.json` is superseded. Geometry: `chip24/floorplan.py`,
notes/floorplan24.md. V7-V9 become: decim8l (macro), then one chip24 run.

## 9. Final implementation report

2026-11-18. Layout: run `chip24t` (notes/runs.md, notes/results.md,
notes/drc.md).

What was built differs from section 3 in two places, both recorded in
notes/decisions.md:
- `src/decimator.v` is hand-written since 2026-11-13: the delay lines are
  polyphase shift registers instead of block-RAM arrays; engines, schedule,
  coefficients, rounding and saturation are those of the GHDL conversion,
  which remains the reference (notes/decim24.md). Also the gain fix
  (shift 20, owner 2026-11-10).
- Hierarchy: I/O ring, three hard decimator macros (`decimpoly1`,
  1500 x 2000 um) and flat logic in one chip run (`chip24/`), instead of a
  core macro (section 8a).

| Check | Result |
| --- | --- |
| V1 golden vectors | `tb/run_decim8.sh vec 400`: 100 outputs x 8 channels, 0 mismatches; integer model of the RTL, 0 mismatches in all 7 cases; model vs the Python vector file max 11 LSB (notes/decim24.md) |
| V2 against the 16-channel conversion | `tb/run_decim8.sh rand 2000`: 500 outputs x 8 channels, 0 mismatches. Polyphase RTL against the GHDL conversion, every cycle: `tb/run_decim_poly.sh 3000`, 750 outputs, 0 mismatches |
| V3 integration | `tb/run_top24.sh` on `src/*.v`: tests 1-4 pass, 17 packets each |
| V4 clock monitor | `tb/run_clk_monitor.sh rtl` (behavioural ring): pass, ring 40.00 MHz. Gate mode does not run (zero-delay ring, notes/clkmon.md); at chip level the ring is driven as a 40 MHz clock and test 1 sees all three clocks flagged ok |
| V5 lint and synthesis | through the chip run: synthesis and LVS of `chip24t` |
| V6 macro | `decimpoly1`: routing 0, Magic and KLayout DRC 0, LVS clean, antenna 0, setup +22.9 ns, hold +0.28 ns. Routed netlist against the GHDL conversion: 150 outputs, 0 mismatches |
| V7 core | replaced by the one chip run (section 8a) |
| V8 chip | `chip24t`: LVS 0, KLayout DRC 0, XOR 0, Magic 8 `met2.3b` (ours, open), antenna 1 net (deferred); timing met at `nom_tt` (setup +5.81, hold +0.02 ns), not at ss (setup -6.18 ns) and ff (hold -0.30 ns). Routed netlist: `tb/run_chip24_gate.sh` tests 1-4 pass |
| V9 ring STA | not run: the ring period is still the liberty estimate, about 40 MHz at tt (notes/clkmon.md) |
