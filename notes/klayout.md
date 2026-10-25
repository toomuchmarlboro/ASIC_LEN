# klayout — viewing and plotting the layout

Step by step, at the GUI. Everything below was checked on this machine on
2026-09-25: KLayout 0.29.4, sky130A PDK `0fe599b2`, layout
`runs/tdm8rx4/final/gds/tdm8_rx.gds` (the Phase 0 signed-off `tdm8_rx`).

Paths used throughout:

```
PDK=/mnt/Data1/Peoples/faiz836b/.volare/volare/sky130/versions/0fe599b2afb6708d281543108caf8310912f54af
TECH=$PDK/sky130A/libs.tech/klayout/tech/sky130A.lyt
LYP=$PDK/sky130A/libs.tech/klayout/tech/sky130A.lyp
GDS=~/ASIC_UATR/runs/tdm8rx4/final/gds/tdm8_rx.gds
```

## 1. Get a display

KLayout lives inside the OpenLane nix-shell, and that shell has no display of
its own. Pick one:

| How | What to do | Notes |
| --- | --- | --- |
| At the machine, or AnyDesk to its desktop | open a terminal there, `export DISPLAY=:0` | best for layout work |
| SSH with X forwarding | `ssh -X user@server` from the laptop | works, sluggish on big layouts |

Check it before launching anything: `echo $DISPLAY` must print something
(`:0`, `localhost:10.0`). If it is empty, KLayout will start and immediately
fail with "cannot connect to X server".

## 2. Launch KLayout on the layout

```bash
source ~/tools/olenv.sh
olrun "klayout -nn $TECH $GDS"
```

`-nn` loads the **sky130A technology**, which is what makes the layers come up
in the right colours and names. Without it every layer is grey and numbered,
and nothing below will make sense. If you already have KLayout open with the
wrong colours: **File > Load Layer Properties**, pick `$LYP`, and tick
"Apply to all layouts".

Expect a window with a small rectangle in the middle. That is the whole chip:
**211.03 x 221.75 µm**.

## 3. First look

| Action | How |
| --- | --- |
| Fit the layout to the window | **View > Zoom Fit**, or press `F2` |
| Zoom | mouse wheel, or drag a rectangle with the right button |
| Pan | hold the middle button and drag |
| Undo a zoom | **View > Zoom Back**, `Shift+F2` |

The panel on the right is the **layer list**. Click a layer's checkbox to hide
or show it. The tree on the left is the **cell hierarchy**: `tdm8_rx` is the
top, everything under it is a standard cell instance.

## 4. What you are looking at

Turn layers off one at a time to see the design in pieces. Start from the top
of the stack:

| Layer | What it is | What you should see |
| --- | --- | --- |
| `met5`, `met4` | top metals | the **power grid**: wide vertical and horizontal straps, evenly spaced |
| `met3`, `met2` | routing | signal wires crossing the core |
| `met1` | routing and cell rails | dense horizontal lines, one pair per **standard cell row** |
| `li1` | local interconnect | short connections inside and between cells |
| `poly` | transistor gates | vertical stripes inside every cell |
| `diff`, `nwell` | devices and wells | the transistors themselves |

Two things worth finding by eye, because they are what a reviewer looks for:

1. **Standard cell rows.** Zoom into any part of the core and the cells sit in
   neat horizontal rows, alternating orientation, with the power rails shared
   between rows. That is what "standard-cell digital layout" means and it is
   the visual evidence for the uraian.
2. **The power grid reaching everywhere.** With only `met4`/`met5` visible you
   should see a regular mesh over the whole core, not gaps. Gaps are what an
   LVS or IR-drop problem looks like. This layout passed both.

## 5. Check the numbers you already have

Use the **ruler** (toolbar, or **Tools > Ruler**) and drag across the die.

| Measure | Expected |
| --- | --- |
| Die width | 211.03 µm |
| Die height | 221.75 µm |
| Core (the area filled with cell rows) | about 205 x 210 µm |

Cell count: **Tools > Statistics**, or right-click `tdm8_rx` in the cell tree
and read the instance count. Expect **1 822 instances** (including 562 tap
cells; fill and decap are separate). These are the numbers in
[results.md](results.md), and matching them by hand is a good five-minute check
that you are looking at what you think you are looking at.

## 6. The four Phase 5 plots

WORKFLOW.md asks for four images. All of them are made the same way: set the
layer visibility, frame the view, then **File > Save As Image** (or
`Ctrl+Shift+P`). In the dialog set the width to at least **2000 px** and tick
"monochrome" only if you want a line drawing.

| # | Plot | Layers to show | Framing |
| --- | --- | --- | --- |
| 1 | Full die, all layers | everything | **Zoom Fit** |
| 2 | Per layer | one metal at a time: met1, then met2 … met5, then the cell layer (`diff`+`poly`) | Zoom Fit each time, same framing for all |
| 3 | Routed region zoom | all | zoom until individual cells and wires are separable, roughly a 20 x 20 µm window |
| 4 | **Annotated floorplan** | all, or met1 only for clarity | Zoom Fit, then add labels |

For plot 4 the labels are added by hand: **Tools > Ruler** properties can place
text, but the easier route is to save plot 1 and annotate it in any image
editor. WORKFLOW.md calls this the most valuable image, because it is what
turns a picture into evidence that the layout implements the described system.

For `tdm8_rx` alone there is not much to label. **Plot 4 is worth doing
properly only on the full chip**, where the blocks are separable: the two
`tdm8_rx` instances, `tdm16_merge`, the decimator, `packet_formatter`, the
FIFO, the MAC and the sequencer.

## 7. Optional: run the DRC deck from the GUI

**Tools > DRC > sky130A** runs the PDK deck. It is slow — minutes on this
small block, much longer on the full chip — and OpenLane already ran both
Magic and KLayout DRC on this layout with **0 violations**
([results.md](results.md)). Useful as an independent confirmation, not as a
routine step.

## 8. Saving your setup

**File > Save Layer Properties** writes a `.lyp` you can reload later, so the
per-layer plots come out consistent between sessions. Keep it next to the
plots; Phase 5's `filing.md` has to record the exact recipe for each image.

## If something looks wrong

| Symptom | Cause |
| --- | --- |
| Everything grey, layers named by number | the technology was not loaded; redo step 2 with `-nn` |
| Window opens then dies, "cannot connect to X server" | `DISPLAY` is unset or forwarding is off; step 1 |
| Empty window after Zoom Fit | wrong cell selected in the tree; double-click `tdm8_rx` |
| Very slow panning over X forwarding | expected; use AnyDesk or the machine itself |
