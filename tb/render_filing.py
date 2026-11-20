# Filing plots for the DTLST: per-layer views, the whole die and a cell-level
# zoom, all with text and pin labels off. See notes/klayout.md, notes/filing.md.
#
#   olrun "GDS=<file.gds> OUT=<dir> TAG=<run> LYP=<sky130A.lyp> \
#          QT_QPA_PLATFORM=offscreen klayout -z -nc -rx -r tb/render_filing.py"
#
# Optional: ZOOM_UM (zoom window edge, default 25), ZX_UM / ZY_UM (zoom centre,
# default the die centre), DIE_ASPECT=1 (whole-die images in the die's own
# proportions instead of square, for a die that is far from square).
#
# Writes into OUT, all prefixed filing_<TAG>_:
#   die_all.png        every drawn layer, no labels
#   die_<layer>.png    one conductor alone: poly li1 met1 met2 met3 met4 met5
#   die_cells.png      the device layers: wells, diffusion, poly, implants
#   zoom_all.png       ZOOM_UM square, every drawn layer: cells and wires visible
#   zoom_cells.png     the same window, device layers and li1 only

import os
import pya

gds = os.environ["GDS"]
out = os.environ["OUT"]
tag = os.environ["TAG"]
lyp = os.environ["LYP"]
zoom = float(os.environ.get("ZOOM_UM", "25"))

# sky130 GDS layer numbers, drawing datatypes
CONDUCTORS = {"poly": (66, 20), "li1": (67, 20), "met1": (68, 20), "met2": (69, 20),
              "met3": (70, 20), "met4": (71, 20), "met5": (72, 20)}
VIAS = [(66, 44), (67, 44), (68, 44), (69, 44), (70, 44), (71, 44)]   # licon1 mcon via via2 via3 via4
DEVICES = [(64, 20), (65, 20), (65, 44), (66, 20), (93, 44), (94, 20), (78, 44)]  # nwell diff tap poly nsdm psdm hvtp
# Everything that is a drawn shape of the circuit. Labels (dt 5), pins (dt 16),
# text, area markers and cell boundaries are excluded from every image.
DRAWN = set(CONDUCTORS.values()) | set(VIAS) | set(DEVICES) | {(95, 20)}

lv = pya.LayoutView()
lv.load_layout(gds, True)
lv.load_layer_props(lyp)
lv.max_hier()
for k, v in (("background-color", "#000000"), ("grid-visible", "false"),
             ("text-visible", "false"), ("cell-box-visible", "false"),
             ("no-stipple", "false")):
    lv.set_config(k, v)


def show(keep):
    it = lv.begin_layers()
    while not it.at_end():
        node = it.current()
        if not node.has_children():
            node.visible = (node.source_layer, node.source_datatype) in keep
        it.next()


bb = lv.active_cellview().cell.dbbox()
cx = float(os.environ.get("ZX_UM", bb.center().x))
cy = float(os.environ.get("ZY_UM", bb.center().y))
print("die bbox, um:", bb, " zoom centre:", cx, cy)


def save(name, w=2400, h=None):
    path = os.path.join(out, "filing_%s_%s.png" % (tag, name))
    lv.save_image(path, w, h or w)
    print("wrote", path)


DIE_W, DIE_H = 2400, 2400
if os.environ.get("DIE_ASPECT") == "1":
    DIE_W, DIE_H = 3600, int(round(3600 * bb.height() / bb.width()))
    lv.zoom_box(bb)
else:
    lv.zoom_fit()
show(DRAWN)
save("die_all", DIE_W, DIE_H)
for name, ld in CONDUCTORS.items():
    show({ld})
    save("die_" + name, DIE_W, DIE_H)
show(set(DEVICES))
save("die_cells", DIE_W, DIE_H)

h = zoom / 2.0
lv.zoom_box(pya.DBox(cx - h, cy - h, cx + h, cy + h))
show(DRAWN)
save("zoom_all", 2000)
show(set(DEVICES) | {CONDUCTORS["li1"], (66, 44), (67, 44)})
save("zoom_cells", 2000)
