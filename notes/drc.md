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
