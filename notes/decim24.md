# decim24 — 24-channel decimation for the second filing

Started 2026-11-10. Plan and approval: `rtl_change_review.md` (plan version 2,
approved by the owner). Decisions: [decisions.md](decisions.md), 2026-11-10.

## What is built

Three instances of one 8-channel decimator, `u_decim_a`, `u_decim_b`,
`u_decim_c` in `src/top_system.v`, one per TDM line, between the tdm16_merge
outputs and `packet_formatter`. 24 channels x 24 bit at 24 kHz; the packet
layout is unchanged (602-byte payload, 8 audio frames per packet), packets come
at 3000/s instead of 12000/s.

Why three 8-channel instances and not one 24-channel one: one 16-channel
engine 2 already uses 16 x 44 = 736 of the 1024 cycles between its outputs;
24 channels would need 1056, over budget. 8 channels need 352. The three
instances share reset and strobe (`tdm16_val_int`), so they run in lockstep and
`u_decim_a`'s `valid_out` marks all three outputs. One macro is hardened once
(`config_decim_poly.json`, run `decimpoly1`) and placed three times.

## How `src/decimator.v` is made

Since 2026-11-13 `src/decimator.v` is hand-written: the same engines, schedule,
arithmetic and rounding as the GHDL conversion, cycle for cycle, with the
delay lines rebuilt. The conversion is still made, and is the reference it is
checked against.

### The reference: the GHDL conversion

`bash synth/make_decimator.sh 8 <out.v>` (inside `tbrun`, needs ghdl).
It copies `legacy/rtl/decimator.vhd` to a temporary directory, changes eight
lines there, and converts with `ghdl --synth`. `legacy/rtl` is not modified.
The eight lines:

- `constant CH` 16 -> 8, and the 384-bit `data_in`, `data_out`, `in_reg`,
  `out_reg` and the two channel-slice offsets that follow from it (7 lines);
- `constant SH := C_COEF_BITS` instead of `C_COEF_BITS - 1` (1 line): the gain
  fix below.

The owner chose this over hand-editing the 16-channel netlist (about 150 sites
in generated code) on 2026-11-10. Until 2026-11-13 this conversion was
`src/decimator.v` itself.

### Why the delay lines were rebuilt

The VHDL keeps each stage's delay line as a block-RAM array, read at any
address: `ram1_a` and `ram1_b` (two identical copies, 8 x 32 words each, for a
second read port) and `ram2` (8 x 171 words). On the FPGA those are M9K
blocks. In standard cells they are 45 kbit of flip-flops per instance, read
through 24-bit 256:1 and 1368:1 multiplexers. The multiplexers are what
failed global routing at 54 % and 37 % utilisation (GRT-0118); the macro
routed only at 30 % (2760 x 4150 um, run decim8l30b), which made the chip
9464 x 5254 um, its wires millimetres long and every run 10 h or more.

### The polyphase delay lines

A halfband filter decimating by 2 needs, for each output, the samples of one
parity at its even taps and a single sample of the other parity at the centre
tap. So each channel and stage keeps (`decim_line` in `src/decimator.v`):

| Line | Holds | Stage 1 | Stage 2 |
| --- | --- | --- | --- |
| E (h1, h2) | x[n], x[n-2], ... | 2 x 7 | 2 x 43 |
| O | x[n-1], x[n-3], ... | 7 | 43 |

Folded tap j needs x[n-2j] and x[n-(N-1)+2j]: E element j and E element
(N-1)/2 - j. During a channel's burst h1 turns one place toward its read end
and h2 one place the other way per tap, so both samples of tap j are at the
two fixed read points; after the last pair both halves are back in place. The
centre-tap sample is the far end of O. A sample goes into E or O by the phase
the engine reads it on (`wr1_par`, `wr2_par`). The engines read a line only
between the bursts that write it (the original schedule), so a write and a
turn never coincide.

| | GHDL conversion | Polyphase lines |
| --- | --- | --- |
| Storage per instance | 45 kbit | 28.8 kbit |
| Read multiplexers | 256:1 and 1368:1, 24 bit | 8:1 channel select |
| Cell area, Yosys + ABC, tt | 1.87 mm2 | 1.30 mm2 |
| Macro | 2760 x 4150 um, 30 %, GRT_ALLOW_CONGESTION | 1500 x 2000 um, no relaxation (run decimpoly1) |
| Power-up | lines unknown (no reset) | lines cleared by `rst`, as the FPGA's block RAM starts at zero |

Owner decision, 2026-11-13 ("Go change"): [decisions.md](decisions.md).

## The gain fix

The Python design (`UATR_TDM/python/design_decimator.py`) quantises the
coefficients so that the largest, the halfband centre tap (0.5), is full
scale: the scale is about 2^20 and its model divides by it. The VHDL shifts by
`C_COEF_BITS - 1` = 19. So each stage has a gain of 2, the cascade 4 (+12 dB):
a half-scale DC input (4194303) comes out saturated at 8388607, and anything
above about -12 dBFS clips. Found by `tb/run_decim8.sh`; the FPGA repository
has no decimator testbench, and its reference vector file was never compared
with the RTL. **The FPGA's `C_DECIMATE true` build has the same bug.** The
ASIC shifts by 20 (owner, 2026-11-10).

The Python model divides by a float scale just under 2^20, which no shift
reproduces exactly; with the shift of 20 the difference is at most 11 LSB at
about 4.3 M full scale, a gain error of about 2.6 ppm.

## Verification

| Check | Command | Result |
| --- | --- | --- |
| Polyphase `src/decimator.v` vs the GHDL conversion, every cycle (`valid_out`, `saturated`) and every output word; full-scale random, held extremes (saturation), small random | `tb/run_decim_poly.sh 3000` | 750 outputs, 0 mismatches. A coefficient changed by 1 gives 46 mismatches in 100 outputs, so the bench sees a 1-LSB error |
| Routed macro netlist (decimpoly1) vs the GHDL conversion, zero delay | `NETLIST=runs/decimpoly1/final/nl/decimator.nl.v tb/run_decim_poly.sh 600` | 150 outputs, 0 mismatches, no X from the first output |
| 8 ch vs a 16-ch conversion with the same fix, reference vectors on 8 channels | `tb/run_decim8.sh vec 400` | 100 outputs x 8 channels, 0 mismatches |
| 8 ch vs the integer model of the RTL (from `decim_coef_pkg.vhd`) | same | 0 mismatches, all 7 cases |
| integer model vs the Python vector file | same | max 11 LSB (tolerance 16) |
| 8 ch vs 16 ch, full-scale random on every channel | `tb/run_decim8.sh rand 2000` | 500 outputs x 8 channels, 0 mismatches; both saturate on the same samples |
| Whole chip, channel map, framing | `tb/run_top24.sh` (6 ms per test) | tests 1-4 pass, 17 packets each |

The RTL decimates on odd input indices at both stages after reset (the model
in the check uses phase 1, 1); the Python model keeps index 0. Either phase is
a valid decimation.

Not hardware-proven: the 24-channel decimated build has never run on the FPGA.
