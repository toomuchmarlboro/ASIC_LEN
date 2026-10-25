# Render a GDSII to PNG with KLayout, no display needed. See notes/klayout.md.
#
# Run inside the OpenLane shell (KLayout lives there), headless:
#
#   olrun "GDS=<file.gds> OUT=<dir> TAG=<name> LYP=<sky130A.lyp> \
#          QT_QPA_PLATFORM=offscreen klayout -z -nc -rx -r tb/render_layout.py"
#
# Writes <OUT>/layout_<TAG>_die.png (whole die, all layers),
# layout_<TAG>_zoom150um.png and layout_<TAG>_zoom30um.png (centred on the die).
# LYP is the PDK's layer properties file, which gives the sky130 layer colours.

import os
import pya

gds = os.environ["GDS"]
out = os.environ["OUT"]
tag = os.environ.get("TAG", "layout")
lyp = os.environ["LYP"]

lv = pya.LayoutView()
lv.load_layout(gds, True)
lv.load_layer_props(lyp)
lv.max_hier()
lv.set_config("background-color", "#000000")
lv.set_config("grid-visible", "false")

bb = lv.active_cellview().cell.dbbox()
c = bb.center()
print("die bbox, um:", bb)

lv.zoom_fit()
lv.save_image(os.path.join(out, "layout_%s_die.png" % tag), 2400, 2400)

for span, name in ((150, "zoom150um"), (30, "zoom30um")):
    h = span / 2.0
    lv.zoom_box(pya.DBox(c.x - h, c.y - h, c.x + h, c.y + h))
    lv.save_image(os.path.join(out, "layout_%s_%s.png" % (tag, name)), 2000, 2000)
