# provenance — the chain from our RTL to the layout

For DTLST this matters more than anything else in `notes/`: it is the recorded
chain showing the layout was derived from our own RTL rather than obtained
elsewhere. Every link is a file with a hash and the exact command that produced
the next one.

Hashes are sha256, shown to 16 characters; the full values are reproducible
with `sha256sum`. Date: 2026-09-20.

## Link 0 — the source RTL

| | |
| --- | --- |
| Repository | `UATR_TDM` (ours, the FPGA design running on hardware) |
| Commit | `c1fc108c68fad7cef11b884a3e889c5dd4281cc6` |
| Vendored copy | `legacy/rtl/`, `legacy/sim/`, byte-identical (`diff -rq`) |
| Read-only | nothing in `legacy/` is ever edited; see `legacy/README.md` |

`legacy/rtl/top_system.vhd` sha256 `60802465b529e30b…`

## Link 1 — the ASIC changes, as patches

The FPGA sources are not edited. The three ASIC-specific changes are unified
diffs applied at build time, so the chain stays *our VHDL + our patches*.

| Patch | What | sha256 |
| --- | --- | --- |
| `patches/0001-top-system-remove-pll.patch` | PLL removed, `clk_24m576` and `rst_n` added, dead LRCLK re-time path dropped | `0975f3136d53966e…` |
| `patches/0002-top-system-split-tristates.patch` | three `inout` ports split into nine unidirectional ones | `cbc0c8f15409efa7…` |
| `patches/0003-top-system-bind-async-fifo.patch` | FIFO bound to `src/async_fifo.v`, with the reset the megafunction lacked | `68751a654208907e…` |
| `patches/0004-top-system-reset-release-sync.patch` | a two-flop reset-release synchroniser per clock domain | `044712fe27609b61…` |
| `patches/0005-top-system-sync-i2c-pads.patch` | two flops on each I2C pad input, in the rmii domain | `8defdd0c03eaead7…` |
| `patches/0006-top-system-remove-decimator.patch` | decimator and `C_DECIMATE` removed, 96 kHz packets | `dc3cee8aaf20ef9e…` |
| `patches/0007-packet-formatter-audio-bytes-generic.patch` | `packet_formatter.vhd`: generic `G_AUDIO_BYTES`, default 48 | `f4c98bbef815060d…` |
| `patches/0008-udp-tx-core-payload-generic.patch` | `udp_tx_core.vhd`: generics `G_PAYLOAD_BYTES` 410, `G_CNT_MAX` 511 | `a16a4766687a9a9e…` |
| `patches/0009-adau-sequencer-last-adc-generic.patch` | `adau_sequencer.vhd`: generic `G_LAST_ADC`, default 3 | `24cb746f0935e3ef…` |
| `patches/0010-top-system-24-channels.patch` | 24 channels: third TDM8 line, 602-byte packet, FIFO 1024, second I2C bus | `8e2484ea37b0df53…` |

Rebuild: `patch -o t1.vhd legacy/rtl/top_system.vhd patches/0001-*.patch`, then
0002 onto `t1.vhd`, and so on through 0006, then 0010, in order; 0007, 0008
and 0009 each apply to their own vendored file. Verified byte-identical to the file the
conversion consumed. Patches 0001-0003 are verified bit-exact against the unpatched design by
simulation ([clocking.md](clocking.md), [ports.md](ports.md)); 0004 and 0005
change reset and sampling timing on purpose and are verified by measurement
([integration.md](integration.md)). 0007-0009 synthesise byte-identical to
the unpatched modules at their default generics, and 0010 is verified by a
full-chip testbench on the converted Verilog ([channels24.md](channels24.md)).

0001-0006 are the 16-channel design (`full1`-`full7`). 0007-0010 make the
24-channel design, which is the one filed (decision of 2026-10-28,
[decisions.md](decisions.md)); it exists only in this repository, not in the
FPGA build.

## Link 2 — conversion to Verilog

| | |
| --- | --- |
| Command | `ghdl --synth --std=08 --latches --out=verilog top_system`, one pass over the whole hierarchy |
| Wrapper | `synth/convert_vhdl.sh` (applies the patches, converts, splits, adds provenance headers) |
| Tool | GHDL 6.0.0 (mcode), see [environment.md](environment.md) |
| Output | `src/*.v`, 14 generated modules, 16 797 lines with `async_fifo.v` (24 channels; 13 768 for the 16-channel build, 19 539 before patch 0006) |

| File | sha256 |
| --- | --- |
| `src/top_system.v` | `ea9493061534843f…` (16 channels: `029225f80130e6af…`) |
| all of `src/*.v` concatenated | `d86b1ac844f61f15…` (16 channels: `8a6073bbc71bb246…`) |

`src/async_fifo.v` (sha256 `f101cc17cba97dbe…`) is **not** converted: it is
written from scratch to replace the vendor megafunction, which is a legal
requirement, not a technical one. Its design and verification:
[fifo.md](fifo.md).

Equivalence of each converted module to the VHDL it came from is **formally
proven** for 10 of 12 checkable modules, and checked by simulation for the
rest: [conversion.md](conversion.md).

## Link 3 — configuration

| File | Design | sha256 |
| --- | --- | --- |
| `config.json` | `top_system`, the full chip | `e52a1864b476f365…` |
| `top_system.sdc` | three asynchronous clocks, per-domain IO; 24-channel ports | `399e804ee83b5618…` (16 channels, `full1`-`full7`: `82b6b39ecc6fc87f…`) |
| `config_tdm8_rx.json` | `tdm8_rx` alone, Phase 0 | `9f2f5856d3b52450…` |

## Link 4 — layout

### Phase 0, complete

| | |
| --- | --- |
| Input | `phase0/tdm8_rx.v` sha256 `f808ffcb82642f87…` (the hand conversion, kept so this run reproduces) |
| Config | `config_tdm8_rx.json` |
| Flow | OpenLane 2.3.10 commit `a7b0e6db…`, PDK sky130A `0fe599b2…`, run tag `tdm8rx4` |
| Output | `runs/tdm8rx4/final/gds/tdm8_rx.gds` sha256 `ec53171cd29fc461…` |
| Signoff | LVS 0 errors, DRC 0, antenna 0 |

Full record: [runs.md](runs.md). The netlist was simulated against the VHDL,
[phase0.md](phase0.md).

### Full chip

Every full-chip run's GDSII is committed, compressed, in `gds/`, with both
hashes: [../gds/README.md](../gds/README.md). Runs are recorded in
[runs.md](runs.md).

| Run | Input | Config | GDSII sha256 | Signoff |
| --- | --- | --- | --- | --- |
| `full1` | `src/*.v` `8a6073bbc71bb246…` (patches 0001-0006) | `config.json` `e52a1864b476f365…`, `top_system.sdc` `82b6b39ecc6fc87f…` | `6275b5aa3561a7da…`, in git as `gds/top_system_full1.gds.gz` | DRC 0, LVS 0, antenna 18 nets: **not the filing candidate** |
| `full2` | same | `config.json` `56b4076c23f8385f…` (antenna repair, CTS 8), same SDC | `6a6ca148ddf73ee2…`, in git as `gds/top_system_full2.gds.gz` | DRC 0, LVS 0, antenna 7 nets: **not the filing candidate** |
| `full3` | same | `config.json` `1c127d37cec5baa1…` (wire-length repair 400 µm), same SDC | `b7669b6fadae42a6…`, in git as `gds/top_system_full3.gds.gz` | DRC 0, LVS 0, antenna 20 nets |
| `full4` | same | `config.json` `7672023a0ff1ca2e…` (antenna margin 100 %), same SDC | `71ef7c85a45f2fd1…`, in git as `gds/top_system_full4.gds.gz` | DRC 0, LVS 0, antenna 51 nets |
| `full7` | same | `config.json` `1c127d37cec5baa1…` as `full3`, same SDC; flow `flow/uatr_flow.py` `299e8671ee8473a1…` + `flow/drt_antenna_repair.tcl` `3d75071360add37e…` | `e12d166c22d156a5…`, in git as `gds/top_system_full7.gds.gz` | DRC 0, LVS 0, antenna 0: **passes signoff**; 16-channel, not filed (2026-10-28 decision) |
| `full8` | `src/*.v` `d86b1ac844f61f15…` (patches 0001-0010, **24 channels**) | `config.json` `1c127d37cec5baa1…`, `top_system.sdc` `399e804ee83b5618…`; flow as `full7` | `0e2d83b3ed1cade7…`, in git as `gds/top_system_full8.gds.gz` | DRC 0, LVS 0, antenna 0: unfenced; superseded by `full12` (2026-10-29 decision) |
| `full12` | same as `full8` | `config.json` `7032b4f34ddd081f…` (block fences, antenna margin 50 %, hold margins, post-GRT repair), same SDC; flow `flow/uatr_flow.py` `ebbf059c3a2a7e2d…`, `fences.py` `82b25c2ad8e66b4b…`, `blocks.py` `add218628f659550…`, `fence_dpl.tcl` `773d338dc9417ba4…`, `drt_antenna_repair.tcl` `3d75071360add37e…` | `4e748585acc2f9aa…`, in git as `gds/top_system_full12.gds.gz` | DRC 0, LVS 0, antenna 0: **the filed layout** |
| `full14` | same as `full8` | `config.json` `6cb4e5b4a6837a8f…` (`full12`'s plus the pin order) and `RUN_POST_GRT_RESIZER_TIMING` true, `pin_order.cfg` `cb4e7342702cd2a4…`, same SDC; flow as `full12` with `fence_dpl.tcl` `06e30b5747d64253…` | `1f16b61541c699ad…`, in git as `gds/top_system_full14.gds.gz` | DRC 0, LVS 0, antenna 0, XOR 0, gate-level tests pass: **filing candidate** (owner to choose against `full12`) |
| `core17` | same as `full8` | as `full14`, with `FP_PDN_MULTILAYER` false, `RT_MAX_LAYER` met4, hold margins 0.35/0.3 (command line, [runs.md](runs.md)) | `b6e5ac2d4c5bc8fd…`, in git as `gds/top_system_core17.gds.gz` | DRC 0, LVS 0, antenna 0, XOR 0, gate-level tests pass: the core of `chip8` |
| `chip8` | `core17`'s layout + SkyWater's I/O cells (`sky130A/libs.ref/sky130_fd_io`, copied unchanged) | `chip/config.json`, `chip/` files as in [runs.md](runs.md) | `8949b5ed53763930…`, in git as `gds/chip_top_chip8.gds.gz` | KLayout DRC 0, Magic DRC 0, XOR 0, LVS 0, antenna 0, timing met: pad-ring variant, **not filed**: contains third-party layout ([padring.md](padring.md)) |

Flow: OpenLane 2.3.10 commit `a7b0e6db…`, PDK sky130A `0fe599b2…`, as Phase 0.
From `full5` on, OpenLane's Classic flow with one added step, the antenna
repair after detailed routing in `flow/` ([runs.md](runs.md), `full5`). From
`full9` on, `flow/` also fences each block ([fences.md](fences.md)): it adds
steps and swaps OpenLane's `common/dpl.tcl` for `flow/fence_dpl.tcl` through
a symlinked copy of OpenLane's scripts made at each start
(`runs/.uatr_scripts`); OpenLane's own files are not modified. `full9`-`full11`
failed or were stopped and have no archived GDSII.

## What this chain does not cover

- The **FPGA sources themselves** are covered by their own repository history,
  not here.
- `legacy/ip/` is deliberately absent: the vendor megafunctions are not
  vendored into the repository that carries the ownership declaration.
- The Phase 0 GDSII is of `tdm8_rx` alone, not the registered design. The
  artifact for filing is a full-chip GDSII, from the first run that passes
  signoff (see *Full chip* above).
