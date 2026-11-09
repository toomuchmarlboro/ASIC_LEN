# channels24 — the 24-channel build

The registered design has 24 channels: six ADAU1978s, two on each of three
TDM8 lines. The decision and why only this design is filed:
[decisions.md](decisions.md), 2026-10-28. This is **ASIC-only**: the FPGA
build stays 16 channels, and the 24-channel design has run in simulation only.

## What changed

Four patches on top of 0001-0006, applied by `synth/convert_vhdl.sh`:

| Patch | File | Change |
| --- | --- | --- |
| `0007-packet-formatter-audio-bytes-generic.patch` | `packet_formatter.vhd` | generic `G_AUDIO_BYTES`, default 48: input width, shift register, frame length, counter range |
| `0008-udp-tx-core-payload-generic.patch` | `udp_tx_core.vhd` | generics `G_PAYLOAD_BYTES` (410) and `G_CNT_MAX` (511): payload, IP and UDP lengths, byte counter |
| `0009-adau-sequencer-last-adc-generic.patch` | `adau_sequencer.vhd` | generic `G_LAST_ADC`, default 3: where the boot loop and the runtime poll stop |
| `0010-top-system-24-channels.patch` | `top_system.vhd` | the new ports and instances, below |

**The defaults are the FPGA build, exactly.** For each of 0007-0009, GHDL
synthesises the patched entity at its default generics to a netlist that is
byte-identical to the unpatched one (source-line comments removed). So the
Phase 2 equivalence proofs for these modules still stand, and in the
regenerated `src/`, `adau1978_sequencer.v` (bus 1) is identical to the
16-channel build once GHDL's net numbering is normalised. The 0009 wrap of
`poll_idx` is written as `G_LAST_ADC /= 3 and ...` for exactly that reason:
the unconditional form gave a different, equivalent, netlist.

What 0010 adds to the top:

- **Ports**: `sdata_in_C`; `i2c2_scl_i/_o/_oe`, `i2c2_sda_i/_o/_oe`. 37 ports
  in all, 39 bits.
- **Line C**: `u_rx_C`, a third `tdm8_rx`, on the same BCLK and LRCLK.
- **Alignment**: line C is latched by a second, unmodified `tdm16_merge`
  (`u_merge_C`, B input tied to zero). tdm16_merge's comment explains that
  the A/B halves stay aligned only because both pass through the same
  two-stage edge detect on the same clock; a second instance gives C that
  same chain, rather than a new piece of logic that would need its own
  argument. The 192 zero bits are constant flops and synthesis removes them.
- **Formatter**: `G_AUDIO_BYTES => 72`, fed channels 1-16 then 17-24.
  Payload 10 + 8 x (2 + 72) = **602 bytes** (was 410).
- **UDP**: `G_PAYLOAD_BYTES => 602`, `G_CNT_MAX => 1023`. IP total length 630
  (0x0276), UDP length 610 (0x0262). The IP checksum is computed by
  `net_pkg.ipv4_checksum` from the length, so it follows.
- **FIFO**: `ADDR_WIDTH => 10`, 1024 deep. See *FIFO* below.
- **Second I2C bus**: `u_i2c_master_2` and `u_adau_sequencer_2`
  (`G_LAST_ADC => 1`), parts 5 and 6 at 0x11 and 0x31. Same bus speed (50 kHz)
  and boot delay as bus 1. Pads split and synchronised as bus 1 (patches
  0002, 0005), **without** the `C_I2C_SWAP` crossover, which compensates a
  schematic error on bus 1 only.

## Line timing

A frame is 256 audio clocks. The formatter needs 2 + 72 = 74 clocks per frame
(was 50), and the header 10 more once per packet: 84 of 256, fine.
On the wire a packet is 644 bytes + FCS + preamble, about 53 µs at 100 Mb/s,
against 83.3 µs per packet (8 frames at 96 kHz): 64 % line occupancy, up
from 46 %.

## Limits, deliberately not changed

- **Runtime gain** commands from the network carry a 2-bit part select
  (`udp_rx_core`), so they reach parts 1-4. Parts 5 and 6 run at the boot
  gain. Widening it changes the host protocol.
- **Diagnostics** of the second bus (fault, scan, PLL lock, overtemperature)
  have nowhere to go: the 10-byte packet header and the eight per-frame
  status bytes are all used. Those outputs are left open and synthesis
  removes the logic behind them; the boot and poll themselves remain.
- **SDATA activity** bytes (`dbg_byte0/1`) cover lines A and B, as before.

## FIFO

The FIFO must hold one whole packet while the previous one is still being
sent, so 602 bytes do not fit in 512. `tb/run_fifo_system.sh` with `CH24=1`
runs the patched formatter and UDP core at the 24-channel generics through
`src/async_fifo.v`:

| Depth | Case | Peak occupancy | Result |
| --- | --- | --- | --- |
| 1024 | 96 kHz, no stall | 602 | pass, 24 080 bytes checked |
| 1024 | 96 kHz, 7 µs stall (one ARP reply ahead) | 680 | pass |
| 1024 | 24 kHz, no stall / 7 µs / 40 µs stall | 602 / 602 / 686 | pass |
| 512 | 96 kHz, no stall / 7 µs stall | 512 | **fail**, 90 / 169 bytes dropped |

1024 is the original megafunction's depth, which [fifo.md](fifo.md) had
halved to 512 for 16 channels.

## Verification

1. **Defaults unchanged**: the byte-identical netlists above.
2. **FIFO system**: the table above.
3. **Full chip**, `tb/run_top24.sh`, on the converted `src/*.v`
   (`tb/tb_top24.v`). Every Ethernet frame is captured off RMII and checked:
   preamble and SFD, length 644 + FCS, the FCS itself (CRC-32), EtherType,
   IP length 630 and header checksum, UDP length 610, magic, sequence number
   +1 per packet, frame index 0-7. Then the channel map, with the three SDATA
   lines driven from free-running LFSRs, held at zero or wired together:

   | Test | Lines | Must hold | 3 ms run |
   | --- | --- | --- | --- |
   | 1 | C = A | channels 17-24 equal 1-8 in every frame | 35 frames, 280/280 equal: pass |
   | 2 | A = B = 0 | 1-16 all zero, 17-24 carry data | pass |
   | 3 | C = 0 | 17-24 all zero, 1-16 carry data | pass |
   | 4 | C = B | 17-24 equal 9-16 in every frame | 280/280 equal: pass |

   Wiring C to A tests the new path without an ADC model: whatever `tdm8_rx`
   makes of a line, `u_rx_C` must make of the same line, in the same frame.
   The tests also discriminate: in test 1, C equals B in 1 frame of 280 (the
   reset frame), and in test 4 C equals A in 1 of 280.

4. **I2C**, test 5 (`tb/run_top24.sh --i2c`): register-file slaves stand in
   for the six parts, four on bus 1 (with its SCL/SDA swap) and two on bus 2,
   plus listeners at 0x51/0x71 on bus 2. 400 ms of chip time, past the
   150 ms boot delay, the scan, the soft reset, both PLL settles and verify:

   | | Bus 1 | Bus 2 |
   | --- | --- | --- |
   | Data writes per part | 0x11, 0x31, 0x51, 0x71: 13 each | 0x11, 0x31: 13 each |
   | Data writes to 0x51 / 0x71 | | **0 / 0** |
   | Part 5 after boot | | 0x00 = 01 (PWUP), 0x05 = 5B, 0x06 = 08, slot map 0x07/0x08 = 10/32, as part 1 |
   | Part 6 after boot | | slot map 54/76, as part 2 |

   13 writes = soft reset + 11 boot registers + PWUP: one boot, no retries.
   The same run checked all 4 799 Ethernet frames sent in those 400 ms, with
   no error. **Pass.**

5. **Post-route netlist**, runs `full8`, `full12` (filed), `full13`,
   `full14`, `core16` and `core17` (`core17` is the core of the pad-ring
   chip, [padring.md](padring.md)):
   `NETLIST=runs/full12/final/nl/top_system.nl.v bash tb/run_top24.sh`
   simulates the routed netlist (timing-repair buffers, clock tree and
   antenna diodes included) with the PDK's `sky130_fd_sc_hd` models, zero
   delay. On each of these netlists tests 1-4 give the same counts as on `src/*.v`
   (35 frames, 280/280 equal in tests 1 and 4) and every frame passes its
   checks: **pass** (logs `.sim/top24_*.log`, not in git). So
   on the audio-to-Ethernet path the filed layout, which LVS ties to this
   netlist, computes what the RTL computes. Test 5 (I2C, 400 ms of chip time, 130 times a 3 ms test) was
   not repeated at gate level; the I2C blocks are covered by LVS and STA on
   the same netlist and by test 5 on `src/*.v`.
