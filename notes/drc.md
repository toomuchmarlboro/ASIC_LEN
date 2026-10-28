# drc — physical verification of the filed layout

Run `full8`, the 24-channel design. **No violations remain**, so nothing is
enumerated here as an exception. Each check below is the OpenLane step that
produced it, in `runs/full8/` (the run directory is not in git; its GDSII is,
`gds/top_system_full8.gds.gz`).

| Check | Tool | Step | Result |
| --- | --- | --- | --- |
| Design rules | Magic, sky130A deck | `63-magic-drc`, `65-checker-magicdrc` | **0** |
| Design rules | KLayout, sky130A deck | `64-klayout-drc`, `66-checker-klayoutdrc` | **0** |
| Routing rules | OpenROAD detailed router | `47-checker-trdrc` | **0** |
| Layout vs schematic | Netgen | `69-netgen-lvs`, `70-checker-lvs` | **0 errors** |
| Stream-out consistency | KLayout XOR, Magic GDS against KLayout GDS | `61-klayout-xor`, `62-checker-xor` | **0 differences** |
| Antenna | OpenROAD `check_antennas` | `46-openroad-checkantennas-1` | **0 nets, 0 pins** |

## Antenna: how it got to zero

OpenLane 2.3.10 repairs antennas only after global routing. On this design
violations appear after detailed routing, when the real wires exist: the
16-channel runs `full1`-`full4` all ended with 7 to 51 violating nets
([runs.md](runs.md)). `flow/` adds a step straight after detailed routing:
check, insert diodes, reroute incrementally, up to five passes.

| Run | Before pass 1 | Pass 2 | Pass 3 | Pass 4 | Final |
| --- | --- | --- | --- | --- | --- |
| `full7` (16 channels) | 20 | 1 | 0 | | **0** |
| `full8` (24 channels, filed) | 69 | 2 | 1 | 0 | **0** |

Diodes are standard `sky130_fd_sc_hd__diode_2` cells. They are in the layout
and in the LVS netlist.

## Not failures, recorded for completeness

The static timing step reports electrical-rule warnings that do not fail
signoff: max slew 130, max capacitance 1, max fanout 460 (`metrics.json`,
`design__max_*_violation__count`). They bound how a fabricated part would
behave at the edges; this layout is for registration and is not fabricated.
Timing itself passes in every corner (setup +5.47 ns, hold +0.09 ns).
