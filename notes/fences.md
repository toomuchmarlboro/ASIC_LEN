# fences — one rectangle per RTL block

From run `full9` on, each RTL block is placed inside its own rectangle
("fence") of the core, so the layout shows the architecture: three TDM
receivers, two merges, the formatter, the FIFO, the Ethernet blocks, the two
I2C buses and the top-level glue, each as a block. `full8` let the placer mix
the blocks freely, and its floorplan figure read as noise
([filing.md](filing.md)). Decision: [decisions.md](decisions.md), 2026-10-29.

Turned on by `"UATR_FENCES": true` in `config.json`. With it false the flow
is the `full8` flow (the dpl hook below finds no fences and does nothing).

## How

OpenLane 2.3.10 has no setting for this, so `flow/` adds it:

| Stage | What happens | Where |
| --- | --- | --- |
| first global placement | unfenced, I/O pins ignored, as in every earlier run | `OpenROAD.GlobalPlacementSkipIO` |
| fence | each standard cell is attributed to its block; the core is sliced into one rectangle per block, area in proportion to the block's synthesised cell area; one region + group per block; each block's cells are moved into its rectangle by recursive bisection of the placer's positions, so neighbours stay neighbours and the fence fills evenly | `UATR.CreateFences`, `flow/fences.py`, `flow/blocks.py` |
| pins | placed against the fenced cells, so each pin sits near its block | `OpenROAD.IOPlacement` |
| second global placement | skipped | `UATR.GlobalPlacement` |
| buffering, detailed placement, CTS, post-CTS timing repair, global routing | every new buffer is put into the fence of the cells it connects to (majority), then the detailed placer legalises each fence; from `full14`/`core17` on, buffers on a net with a top-level pin (the port buffers) stay unfenced, next to their pin | `flow/fence_dpl.tcl` |
| antenna repair onward | fences removed; cells stay where they are | `UATR.RemoveFences` |

The block attribution is the one the floorplan figure always used, moved
into `flow/blocks.py` so the fences and the figure share it: a cell belongs to
the block whose registers it drives (hierarchical net names survive
flattening), or whose registers it feeds.

The slicing plan (`LAYOUT` in `flow/fences.py`) puts talkers next to each
other: receivers above the merges, merges above the formatter, the formatter
along the FIFO's whole left edge, Ethernet and glue under it, the two I2C
buses at the bottom. 8 µm empty channels separate the fences.

### Why fences come off before antenna repair

OpenROAD's `repair_antennas` inserts diodes and legalises them inside its own
C++ code (`RepairAntennas::legalizePlacedCells`), with no hook to put a new
diode in a fence first. The detailed placer keeps cells that are in no fence
out of every fence, so a diode next to its gate would be pushed to the fence
edge, away from the gate it protects. With the fences lifted, diodes and the
last timing buffers are legalised next to where they are inserted, moving
neighbours by a few sites.

### What did not work

| Run | Tried | Result |
| --- | --- | --- |
| `fencetest1` | create the regions with a fence type | the Python binding has no `dbRegionType`; failed at once. The placers ignore the type anyway |
| `fencetest2` | fences before global placement, each tied to a power domain (the global placer honours only power-domain fences) | did not converge: after 1 900 iterations the formatter and FIFO regions were still at overflow 0.999, all cells in a clump. Stopped |
| `fencetest3` | place unfenced, then move each block's cells in by rank in x and in y | legal, but cells bunched into clumps and holes inside the fences |
| `fencetest4` | the same, moved in by recursive bisection | even fill, average legalisation move 2.8 µm: adopted |

All four run directories are kept.

### Full runs on the way to the filed layout

| Run | Change | Result |
| --- | --- | --- |
| `full9` | fences as above | **failed** global routing (GRT-0118): 3 routing cells over capacity by one track each, at the bottom-left corner of `merge_c`. New buffers inserted next to a pin in a neighbouring block were pulled by the legaliser to the nearest point of their own fence, so dozens piled into one corner |
| `full10` | `fence_dpl.tcl` moves such a buffer to the centre of the cells it connects to in its fence before legalising (average legalisation move 3.0 → 1.6 µm) | routed: DRC 0, LVS 0, but 1 antenna net left after five post-DRT passes (ratio 1.25, `net3297`), hold −0.12 ns at the fast corner (`ff_n40C_1v95`, audio clock, reg-to-reg in `u_rx_c`), 4 804 max-slew and 212 max-cap warnings |
| `anttest10` | post-DRT antenna repair resumed from `full10`'s routing with margin 50 % and 8 passes | 0 antenna nets after pass 8; stopped there |
| `full11` | `UATR_DRT_ANTENNA_MARGIN` 50, `UATR_DRT_ANTENNA_PASSES` 8 | stopped during synthesis: it would have repeated `full10`'s hold failure |
| `full12` | also `PL_RESIZER_HOLD_SLACK_MARGIN` 0.25, `GRT_RESIZER_HOLD_SLACK_MARGIN` 0.2 (OpenLane defaults 0.1, 0.05: the hold repair over-fixes more, for the longer clock tree across fences; correction 2026-11-08: only the first acted, the routing-stage margin needs `RUN_POST_GRT_RESIZER_TIMING`, which is off by default, found in `core15`, [runs.md](runs.md)) and `RUN_POST_GRT_DESIGN_REPAIR` (fixes slew and capacitance on the longer wires) | see [runs.md](runs.md) |

All are flow settings; the design is unchanged.

**Port buffers (2026-11-08).** With the pins in functional groups (`full13`),
the fence hook pulled `bclk_out`'s output buffer into its driver's fence,
over 1 mm from its pin on the top edge: 3 ns slew at the pin, flagged at
the pad in the pad-ring chip (`chip5`). From `full14`/`core17` on, cells on
a net with a top-level pin stay out of the fences, where the resizer put
them next to the pin (35 cells). [runs.md](runs.md).
