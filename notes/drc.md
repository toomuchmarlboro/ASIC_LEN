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
