# integration — the ASIC top level (Phase 3)

Status: **complete.** The port changes were made in Phase 1 as
`patches/0001..0003`, and the two CDC weaknesses this document found were fixed
in `patches/0004` and `0005` and the top was converted in Phase 2, so this document is
the part of Phase 3 that was outstanding: the port list, the parameters, the
clock-domain map and the CDC inventory. Date: 2026-09-23.

Design under discussion: `src/top_system.v`, generated from
`legacy/rtl/top_system.vhd` with the three patches applied. See
[conversion.md](conversion.md) and [provenance.md](provenance.md).

## Port list

30 ports, **no `inout`**. Everything is one bit unless the width says otherwise.

| Port | Dir | Width | Domain | Notes |
| --- | --- | --- | --- | --- |
| `clk_24m576` | in | 1 | — | audio master clock, replaces the PLL ([clocking.md](clocking.md)) |
| `rst_n` | in | 1 | async | active low, replaces `pll_locked` |
| `clk_50m_board` | in | 1 | — | board oscillator, third clock |
| `rmii_ref_clk` | in | 1 | — | 50 MHz from the PHY |
| `adc_rst_n` | out | 1 | board | ADAU1978 ~PD/~RST, released 100 ms after reset |
| `test_led` | out | 1 | board | heartbeat |
| `debug_led_rx`, `debug_led_tx` | out | 1 each | rmii | packet activity |
| `en_15v` | out | 1 | board | rail enable, 500 ms after reset |
| `en_48v` | out | 1 | mixed | phantom power, see the CDC inventory |
| `i2c_scl_i`, `i2c_sda_i` | in | 1 each | async | pad level read back |
| `i2c_scl_o`, `i2c_sda_o` | out | 1 each | rmii | constant 0; the line is only pulled low |
| `i2c_scl_oe`, `i2c_sda_oe` | out | 1 each | rmii | pull the pad low when 1 ([ports.md](ports.md)) |
| `bclk_out` | out | 1 | audio | `clk_24m576` passed through to the ADCs |
| `lrclk_out` | out | 1 | audio | 96 kHz frame pulse, 4 BCLKs wide |
| `sdata_in_A`, `sdata_in_B` | in | 1 each | audio | serial data, sampled on the falling BCLK edge |
| `phy_rst_n` | out | 1 | board | released 10 ms after reset |
| `rmii_tx_en` | out | 1 | rmii | |
| `rmii_txd` | out | **2** | rmii | |
| `rmii_crs_dv` | in | 1 | rmii | |
| `rmii_rxd` | in | **2** | rmii | |
| `eth_mdc` | out | 1 | — | tied 0, the MAC does not use SMI |
| `eth_mdio_i` | in | 1 | — | never read |
| `eth_mdio_o`, `eth_mdio_oe` | out | 1 each | — | both tied 0, so the pad never drives |
| `buffer_state` | out | 1 | async | clock-buffer enable, follows `rst_n` |

## Parameters — there are none, and that is a deviation

`CLAUDE.md` asks for the build constants to be "carried across as parameters
with the same defaults". **The converted Verilog has no parameters at all.**
They are VHDL `constant`s, and GHDL folds them into logic during conversion, so
their values are correct but not overridable without regenerating.

Accepted deliberately, with the owner's agreement: the values are fixed for
this design, and turning them into parameters would mean patching the read-only
VHDL to make them generics — more moving parts against a source we have
promised not to edit, for an option nobody uses. To change one, edit nothing:
change the constant in a patch and rerun `synth/convert_vhdl.sh`.

Every constant, its value as built, and where it lives:

| Constant | Value | File | Why it matters |
| --- | --- | --- | --- |
| `C_I2C_SWAP` | **true** | `top_system.vhd` | **load-bearing**: compensates a schematic error, SCL and SDA are crossed |
| `C_ENABLE_48V` | true | `top_system.vhd` | permits phantom power |
| `C_BUFFER_EN_ACTIVE_HIGH` | true | `top_system.vhd` | polarity of `buffer_state` |
| `C_SOFT_RESET_FIRST` | true | `adau_sequencer.vhd` | boot order |
| `C_VERIFY_IDX` | 0 | `adau_sequencer.vhd` | which part is read back |
| `C_BIT_ADJ` | **-1** | `tdm8_rx.vhd` | **must not change**, found by measurement |
| `C_DECIMATE` | **removed** | — | the decimator is deleted, patch 0006; packets are 96 kHz ([decisions.md](decisions.md), 2026-10-26) |
| `C_NODE` | 1 | `top_system.vhd` | sets MAC, IP and UDP port |
| `C_LR_PULSE`, `C_LR_PULSE_BCLKS`, `C_FRAME_BCLKS` | true, 4, 256 | `tdm8_master.vhd` | frame shape |
| `C_LRCLK_RETIME`, `C_LRCLK_PHASE_PS` | **removed** | — | deleted with the PLL, patch 0001 |
| `C_PHANTOM_WATCHDOG` | false | `top_system.vhd` | watchdog built but gated off |
| `C_TDM2_FROM_TDM1`, `C_SWAP_SLOTS`, `C_MASTER_TEST`, `C_GAIN_PROBE_IDX`, `C_BCLK_TEST_SLOW`, `C_LRCLK_TEST_50PCT`, `C_RAW_CAPTURE` | false / -1 | various | test and diagnostic paths, all off |

## Clock domains — three, not two

`CLAUDE.md` and the original `config.json` assumed two. `config.json` now names
all three.

| Domain | Frequency | What runs on it |
| --- | --- | --- |
| **audio**, `clk_24m576` (internally `clk_18m`) | 24.576 MHz | `u_master`, `u_rx_A`, `u_rx_B`, `u_merge`, `u_fmt`, the FIFO **write** side, the SDATA activity counters, the LRCLK divider, and the debug-byte synchronisers |
| **rmii**, `rmii_ref_clk` | 50 MHz | `u_rmii_rx`, `u_rmii`, `u_udp`, `u_udp_rx`, `u_arp`, `u_i2c_master`, `u_adau_sequencer`, the FIFO **read** side, the TX arbiter, the phantom watchdog, the packet LEDs |
| **board**, `clk_50m_board` | 50 MHz, separate oscillator | heartbeat, PHY reset delay, ADC reset delay, rail sequencing, the reset and fault counters |

`rmii_ref_clk` and `clk_50m_board` are both nominally 50 MHz but come from
different oscillators, so they are unrelated domains and must not be declared
as one in the SDC.

## CDC inventory

Complete, from reading the top level. **`CLAUDE.md` says the FIFO "should be
the only crossing between them" and that anything else is "a real bug worth
reporting". That is not the case** — there are six more. None of them is a bug
introduced by this port; they are all in the FPGA design, which has run on
hardware for months. They are listed because silicon is less forgiving than an
FPGA and because Phase 4 needs to know where to cut timing paths.

| # | Crossing | From | To | Mechanism | Assessment |
| --- | --- | --- | --- | --- | --- |
| 1 | Packet payload, 8 bits | audio | rmii | `src/async_fifo.v`: Gray pointers, two-flop synchronisers each way | **Safe by construction.** Verified, [fifo.md](fifo.md) |
| 2 | `packet_ready` handshake | audio | rmii | toggle, three flops then edge detect inside `udp_tx_core` | **Safe.** A toggle is one bit and needs no coherency |
| 3 | Debug and status bytes, 10 bytes | rmii **and** board | audio | two flops per bit, in the audio domain, no handshake | **Safe against metastability, not against skew.** See below |
| 4 | `rst_n` to the fault counters | async input | board | two flops (`pll_lock_s1/s2`) then edge detect | **Safe** |
| 5 | Reset distribution, `sys_rst` | async input | all three | asserted asynchronously, **released through a two-flop synchroniser in each domain** (patch 0004) | **Fixed.** See below |
| 6 | `en_48v` enable | rmii (`udp_flags_int`, `ph_wd_gate`) combined with board (`en_48v_int`) | output pin | combinational AND, straight to the pad | **No metastability**: the destination is a pin, not a flop. A glitch is possible; the load is a power switch |
| 7 | I2C bus level, `scl_i` / `sda_i` | asynchronous pads | rmii | **two flops in the rmii domain** before `i2c_master` sees them (patch 0005) | **Fixed.** See below |

### 3 — the debug bytes are multi-bit without coherency

Ten status bytes produced in the rmii and board domains are sampled into
the audio domain by two flops per bit and then written into the packet. Each
bit is safe on its own, but the bits are not sampled coherently: a byte that
changes while it is being sampled can be seen half-old and half-new for one
frame. They are diagnostics — `pll_lost`, `cfg_bad`, scan masks, the phantom
readback — and a one-frame wrong value in a 96 kHz stream is harmless. Worth
knowing before anyone builds logic on them.

### 5 — reset release, fixed in patch 0004

`sys_rst` comes from the `rst_n` pin and reaches all three domains. Assertion
was always asynchronous and safe. The **release** was not synchronised, so
flops could leave reset on different clock edges. On the FPGA it came from the
PLL's `locked`, which rises long before anything matters; on silicon it is a
recovery/removal question STA would raise.

`patches/0004-top-system-reset-release-sync.patch` gives each domain its own
reset: two flops clocked by that domain, cleared asynchronously by `sys_rst`
and shifting in `'1'` on release.

| Domain | Reset used by | Signal |
| --- | --- | --- |
| audio | `u_master`, `u_rx_A`, `u_rx_B`, `u_merge`, `u_fmt` (and `u_decim` until patch 0006 removed it) | `sys_rst_a` |
| rmii | `u_rmii_rx`, `u_rmii`, `u_udp`, `u_udp_rx`, `u_arp`, `u_i2c_master`, `u_adau_sequencer`, the TX arbiter, the phantom watchdog | `sys_rst_r`, `sys_rst_r_n` |
| board | PHY reset delay, ADC reset delay, rail sequencing | `sys_rst_b` |

The board processes previously tested `pll_locked` - that is, the raw
asynchronous pin - inside `process(clk_50m_board)`, which was the same exposure
in a different shape. They now test `sys_rst_b`.

The raw `sys_rst_n` survives in one place only: the FIFO, which synchronises
the release into each of its own two domains ([fifo.md](fifo.md)). Feeding it
the unsynchronised reset is correct by design.

### 7 — I2C pads, fixed in patch 0005

`i2c_master` read `scl_i` and `sda_i` directly inside its clocked processes
(`legacy/rtl/i2c_master.vhd`, the `if scl_i = '0'` tests). Those pins are the
open-drain bus, driven by four ADCs through a pull-up, genuinely asynchronous
and slow-edged. The 250-clock bit time hides the metastability window on an
FPGA; on silicon it is a real exposure.

`patches/0005-top-system-sync-i2c-pads.patch` puts two flops in the rmii domain
on each pad input, in the **top level** rather than inside `i2c_master`, so the
vendored module is untouched. They reset to `'1'`, the idle level of an
open-drain bus, so the master never sees a false "line stuck low" coming out of
reset. `C_I2C_SWAP` still selects which synchronised pad feeds which input.

## Verifying the two fixes

Both change behaviour on purpose - a reset release two clocks later, an I2C
level two clocks later - so bit-exact equality with the unpatched design is
**not** the right test and `tb_top_port` now takes `G_EXPECT_EQUAL` to say so.
What was measured instead, over 20 ms with the boot counters scaled:

**The shift is exactly what the synchronisers should produce, and nothing more.**

| Measurement | Result |
| --- | --- |
| First `lrclk_out` edge | 81.38 ns later = **exactly 2 audio clocks** (2 x 40.69 ns) |
| `adc_rst_n` release | 40 ns later = **exactly 2 board clocks** (2 x 20 ns) |

**Activity is unchanged.** Toggle counts on both designs over the run: 15 of 17
outputs identical, including `lrclk_out` 3 836, `i2c_scl` 1 796, `i2c_sda`
5 270, `bclk_out` 982 993, `rmii_tx_en` 118, and all four reset and rail
releases.

The two that differed were the RMII data bits, by 0.5 %. That is a **testbench
artifact, and it was proved rather than assumed**: `tb_top_port` drives SDATA
from a free-running LFSR that is not slaved to the frame the chip emits, so
shifting the frame by two BCLKs changes which bits land in which slot. Re-run
with `G_SDATA_LFSR=false`, which holds SDATA at `'0'` and makes the payload
independent of frame phase, the RMII data toggles match **exactly**: 5 224 and
6 374 on both sides. In the real system the ADC is slaved to our LRCLK, so the
situation does not arise.

**Cost.** Whole chip, synthesised from `src/*.v`: 637 096 to 637 127 cells,
4 212 978 to 4 213 163 µm². **+31 cells, +185 µm², 0.004 %.**

**Not covered.** The synchroniser nets do not survive into the netlist by name,
so the flops were confirmed in the RTL and by the measured two-clock shift, not
by finding them in the gate netlist. A formal proof was not attempted: the
design is deliberately not equivalent to its predecessor.

## What Phase 4 needs from this

- `CLOCK_PORT` lists three clocks. Already set in `config.json`.
- **Done 2026-10-26:** `top_system.sdc`, three clocks at their real periods
  declared as asynchronous groups, each port timed in its own domain, the
  asynchronous inputs false-pathed. OpenLane's fallback SDC would have
  constrained only the first clock in `CLOCK_PORT` (its own warning: "Multi-clock
  files are not currently supported by the base SDC file").
- The crossings above are the paths that must not be timed across domains. With
  OpenLane's generic fallback SDC there is no `set_false_path`, so the tool will
  try to time them and may report violations that are not real. A written SDC
  naming the three clocks as asynchronous groups is the clean answer, and is the
  first thing to prepare for the full-chip run.
- With patch 0004 in place, reset recovery and removal are now real, checkable
  timing paths within each domain rather than an unconstrained asynchronous
  release. That is the point of the change, and STA should be allowed to check
  them.
- Hold slack: the Phase 0 setting of `PL_/GRT_RESIZER_HOLD_SLACK_MARGIN = 0`
  is in `config_tdm8_rx.json` only. `config.json` still has OpenLane's default,
  which is the safer starting point for a design with real CDC.
