#!/usr/bin/env python3
"""Pad-ring variant: the pad plan, and everything generated from it.

The core (`top_system`, hardened by run core14) sits in the middle of a ring
of SkyWater sky130 I/O cells from the PDK (`sky130_ef_io`). Why and how:
notes/padring.md. Run from the repository root:

    python3 chip24/pads.py <sky130_ef_io.lef> <core.lef>

Writes, all in chip24/:
  chip_top.v      the chip netlist: core, pads, corners, fill; ties for the
                  pad configuration pins; Verilog-2005
  pad_cells.v     black-box models of the I/O cells used, from the LEF, power
                  pins under USE_POWER_PINS
  placement.json  location and orientation of every ring cell and the core
  pins.json       chip pin -> (pad instance, pad pin) for the pin step
  pad_stubs.lib   pin-only Liberty models of the ring cells the PDK has no
                  timing model for (corner, fillers, tie slice), so static
                  timing can link the chip; they have no signal paths

Ring geometry: every cell's outer edge is on the die edge, so the ring buses
(which the cells draw at fixed distances from their outer edge) join by
abutment. Corners are 200 x 204 um; each side is tiled exactly with pads
and com_bus_slice fill.
"""

import json
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
# Second filing (2026-11-10): die, pad order and macro placement come from the
# floorplan planner, chip24/floorplan.py (notes/floorplan24.md).
import floorplan  # noqa: E402

DIE_W, DIE_H = floorplan.DIE_W, floorplan.DIE_H   # um, integers so the sides tile exactly
CORNER_X, CORNER_Y = 200, 204      # sky130_ef_io__corner_pad
MIN_END_GAP = 12                   # keeps 211 um deep pads clear of the next side

GPIO = "sky130_ef_io__gpiov2_pad_wrapped"
CORNER = "sky130_ef_io__corner_pad"
CONNECT = "sky130_ef_io__connect_vcchib_vccd_and_vswitch_vddio_slice_20um"
FILL = [(20, "sky130_ef_io__com_bus_slice_20um"), (10, "sky130_ef_io__com_bus_slice_10um"),
        (5, "sky130_ef_io__com_bus_slice_5um"), (1, "sky130_ef_io__com_bus_slice_1um")]

# Power pads: cell, and the net its bond pad (and, for the clamped3 pads,
# its core-side VCCD1/VSSD1 tab) belongs to.
POWER = {
    "vccd1": "sky130_ef_io__vccd_lvc_clamped3_pad",   # core 1.8 V, tab to core ring
    "vssd1": "sky130_ef_io__vssd_lvc_clamped3_pad",
    "vccd":  "sky130_ef_io__vccd_lvc_clamped_pad",    # ring 1.8 V (pad logic)
    "vssd":  "sky130_ef_io__vssd_lvc_clamped_pad",
    "vddio": "sky130_ef_io__vddio_hvc_clamped_pad",   # 3.3 V I/O
    "vssio": "sky130_ef_io__vssio_hvc_clamped_pad",
    "vdda":  "sky130_ef_io__vdda_hvc_clamped_pad",
    "vssa":  "sky130_ef_io__vssa_hvc_clamped_pad",
}

# Signal pads: chip pin -> (kind, core ports). Kinds: in, out, bidir.
# The I2C and MDIO lines were split into _i/_o/_oe at the core boundary
# (notes/ports.md); here each line is one bidirectional pad again.
SIGNALS = {
    "sdata_in_A": ("in", "sdata_in_A"), "sdata_in_B": ("in", "sdata_in_B"),
    "sdata_in_C": ("in", "sdata_in_C"), "clk_24m576": ("in", "clk_24m576"),
    "clk_50m_board": ("in", "clk_50m_board"), "rmii_ref_clk": ("in", "rmii_ref_clk"),
    "rmii_rxd0": ("in", "rmii_rxd[0]"), "rmii_rxd1": ("in", "rmii_rxd[1]"),
    "rmii_crs_dv": ("in", "rmii_crs_dv"), "rst_n": ("in", "rst_n"),
    "bclk_out": ("out", "bclk_out"), "lrclk_out": ("out", "lrclk_out"),
    "adc_rst_n": ("out", "adc_rst_n"), "rmii_txd0": ("out", "rmii_txd[0]"),
    "rmii_txd1": ("out", "rmii_txd[1]"), "rmii_tx_en": ("out", "rmii_tx_en"),
    "eth_mdc": ("out", "eth_mdc"), "phy_rst_n": ("out", "phy_rst_n"),
    "en_15v": ("out", "en_15v"), "en_48v": ("out", "en_48v"),
    "buffer_state": ("out", "buffer_state"), "debug_led_rx": ("out", "debug_led_rx"),
    "debug_led_tx": ("out", "debug_led_tx"), "test_led": ("out", "test_led"),
    "eth_mdio": ("bidir", "eth_mdio"), "i2c_scl": ("bidir", "i2c_scl"),
    "i2c_sda": ("bidir", "i2c_sda"), "i2c2_scl": ("bidir", "i2c2_scl"),
    "i2c2_sda": ("bidir", "i2c2_sda"),
    # second filing: the clock monitor's four outputs (notes/clkmon.md)
    "clkmon_audio_ok": ("out", "clkmon_audio_ok"), "clkmon_rmii_ok": ("out", "clkmon_rmii_ok"),
    "clkmon_board_ok": ("out", "clkmon_board_ok"), "clkmon_rosc_div": ("out", "clkmon_rosc_div"),
}

# Order along each side, low to high coordinate (N/S left to right, E/W
# bottom to top): floorplan.SIDES. "@net" is a power pad, "+connect" the
# VCCHIB/VSWITCH slice, and "<item>@<c>" pins the item's centre to c um along
# the side; items between two anchors are spread evenly.
SIDES = floorplan.SIDES

# Ring buses every I/O cell carries, and the net each is on. VCCHIB is tied
# to VCCD and VSWITCH to VDDIO by the connect slice, so they share a net.
#
# The netlist describes each I/O cell at its pins, as LVS sees it: the cells
# are compared as black boxes, so a bond pad and the ring bus it feeds inside
# the cell (VDDIO_PAD and VDDIO, say) are different nets here, and every
# power pad's bond pad is its own chip pin (the package bonds same-supply
# pins together). The connection inside the cell is SkyWater's layout and is
# not rechecked. Found in run dev7, notes/padring.md.
RING = {"VCCD": "ring_vccd", "VCCHIB": "ring_vccd", "VSSD": "ring_vssd",
        "VDDIO": "ring_vddio", "VSWITCH": "ring_vddio", "VSSIO": "ring_vssio",
        "VDDA": "ring_vdda", "VSSA": "ring_vssa", "VDDIO_Q": "ring_vddio_q",
        "VSSIO_Q": "ring_vssio_q"}


def read_lef(path):
    """{macro: {"size": (w, h), "pins": {name: (direction, use)}}}"""
    text = open(path).read()
    cells = {}
    for m in re.finditer(r"^MACRO (\S+)\n(.*?)^END \1\b", text, re.S | re.M):
        body = m[2]
        size = re.search(r"SIZE\s+(\S+)\s+BY\s+(\S+)", body)
        pins = {}
        for p in re.finditer(r"^\s+PIN (\S+)\n(.*?)^\s+END \1(?=\s)", body, re.S | re.M):
            d = re.search(r"DIRECTION (\S+)", p[2])
            u = re.search(r"USE (\S+)", p[2])
            pins[p[1]] = (d[1] if d else "INOUT", u[1] if u else "SIGNAL")
        cells[m[1]] = {"size": (float(size[1]), float(size[2])), "pins": pins}
    return cells


def width_of(item, lef):
    if item.startswith("@"):
        return lef[POWER[item[1:]]]["size"][0]
    if item == "+connect":
        return lef[CONNECT]["size"][0]
    return lef[GPIO]["size"][0]


def fill_for(gap):
    out = []
    for w, cell in FILL:
        while gap >= w:
            out.append((w, cell))
            gap -= w
    return out


def place(lef):
    """Return [(instance, cell, x, y, orient, item)] for the ring and the macros."""
    insts = []
    counters = {}

    def name(prefix):
        counters[prefix] = counters.get(prefix, 0) + 1
        return "%s_%d" % (prefix, counters[prefix] - 1)

    for x, y, orient, n in [(DIE_W - CORNER_X, DIE_H - CORNER_Y, "R0", "corner_ne"),
                            (0, DIE_H - CORNER_Y, "MY", "corner_nw"),
                            (0, 0, "R180", "corner_sw"),
                            (DIE_W - CORNER_X, 0, "MX", "corner_se")]:
        insts.append((n, CORNER, x, y, orient, None))

    for side, raw in SIDES.items():
        start = CORNER_X if side in "NS" else CORNER_Y
        length = (DIE_W if side in "NS" else DIE_H) - 2 * start
        # "<item>@<c>": centre pinned to die coordinate c along the side
        items, anchor = [], []
        for r in raw:
            m = re.fullmatch(r"(@?[^@]+)@(\d+)", r)
            items.append(m[1] if m else r)
            anchor.append(int(m[2]) if m else None)
        widths = [int(width_of(i, lef)) for i in items]
        # left edge of each anchored item; the side's two ends are fixed too
        fixed = {k: anchor[k] - widths[k] // 2 for k in range(len(items)) if anchor[k] is not None}
        gaps = [0] * (len(items) + 1)
        bounds = [-1] + sorted(fixed) + [len(items)]
        for a, b in zip(bounds, bounds[1:]):
            left = start if a < 0 else fixed[a] + widths[a]
            right = start + length if b == len(items) else fixed[b]
            run = range(a + 1, b)
            free = right - left - sum(widths[k] for k in run)
            n = len(run) + 1
            for i, k in enumerate(range(a + 1, b + 1)):   # gap k sits before item k
                gaps[k] = free // n + (1 if i < free % n else 0)
            need = MIN_END_GAP if (a < 0 or b == len(items)) else 0
            assert min(gaps[a + 1:b + 1]) >= 0 and (a >= 0 or gaps[0] >= need) and \
                (b < len(items) or gaps[-1] >= need), (side, items[a] if a >= 0 else "start",
                                                         items[b] if b < len(items) else "end")
        orient = {"N": "R0", "S": "R180", "W": "R90", "E": "R270"}[side]
        pos = start

        def put(cell, w, item, inst_name):
            depth = lef[cell]["size"][1]
            if side == "N":
                xy = (pos, DIE_H - depth)
            elif side == "S":
                xy = (pos, 0)
            elif side == "W":
                xy = (0, pos)
            else:
                xy = (DIE_W - depth, pos)
            insts.append((inst_name, cell, xy[0], xy[1], orient, item))

        for k, item in enumerate(items + [None]):
            for w, cell in fill_for(int(gaps[k])):
                put(cell, w, None, name("fill_%s" % side.lower()))
                pos += w
            if item is None:
                break
            if k in fixed:
                assert pos == fixed[k], (side, item, pos, fixed[k])
            if item.startswith("@"):
                net = item[1:]
                # a second (third) pad of one net on a side is <name>2 (<name>3)
                pn, n = "pad_%s_%s" % (net, side.lower()), 1
                while any(i[0] == (pn if n == 1 else pn + str(n)) for i in insts):
                    n += 1
                put(POWER[net], widths[k], item, pn if n == 1 else pn + str(n))
            elif item == "+connect":
                put(CONNECT, widths[k], item, name("connect"))
            else:
                put(GPIO, widths[k], item, "pad_" + item)
            pos += widths[k]
        assert pos == start + length, (side, pos)

    # second filing: no core block; the three decimator macros are placed here
    # (the rest of the logic is flat standard cells, placed by the flow)
    for m in floorplan.MACROS:
        insts.append((m["inst"], m["cell"], m["x"], m["y"], m["orient"], None))
    return insts


def ring_conns(cell, lef):
    """Connections of the ring-bus pins and AMUXBUS of an I/O cell."""
    conns = []
    for pin, (_, use) in lef[cell]["pins"].items():
        if pin in RING:
            conns.append((pin, RING[pin], True))
        elif pin in ("AMUXBUS_A", "AMUXBUS_B"):
            conns.append((pin, pin.lower(), False))
    return conns


def write_netlist(insts, lef, path):
    # second filing: the decimator macros are inside u_core, not chip_top cells
    insts = [i for i in insts if i[1] != "decimator"]
    pins = list(SIGNALS)
    L = []
    w = L.append
    w("// Pad-ring variant of the UATR_TDM chip. Generated by chip24/pads.py; do")
    w("// not edit. The core is unchanged; this module adds only the I/O ring")
    w("// and the ties of the pad configuration pins. notes/padring.md")
    w("module chip_top (")
    ports = []
    ports.append("`ifdef USE_POWER_PINS")
    for inst, cell, x, y, orient, item in insts:
        if item and item.startswith("@"):
            ports.append("    inout %s," % inst[len("pad_"):])
    ports.append("`endif")
    for p in pins:
        ports.append("    inout %s%s" % (p, "," if p != pins[-1] else ""))
    L.extend(ports)
    w(");")
    w("")
    w("`ifdef USE_POWER_PINS")
    w("    // core supply (grid, core, power-pad tabs) and the ring buses")
    w("    wire vccd1, vssd1;")
    w("    wire %s;" % ", ".join(sorted(set(RING.values()))))
    w("`endif")
    w("    wire amuxbus_a, amuxbus_b;")
    w("")
    w("    // Core side of each pad")
    for p, (kind, port) in SIGNALS.items():
        if kind == "in":
            w("    wire c_%s;" % p)
        elif kind == "out":
            w("    wire c_%s;" % p)
        else:
            w("    wire c_%s_i, c_%s_o, c_%s_oe;" % (p, p, p))
    w("")
    # Core instance
    core_conn = []
    for p, (kind, port) in SIGNALS.items():
        if kind in ("in", "out"):
            core_conn.append((port, "c_%s" % p))
        else:
            core_conn.append((port + "_i", "c_%s_i" % p))
            core_conn.append((port + "_o", "c_%s_o" % p))
            core_conn.append((port + "_oe", "c_%s_oe" % p))
    buses = {}
    for port, net in core_conn:
        m = re.match(r"(\w+)\[(\d+)\]$", port)
        if m:
            buses.setdefault(m[1], {})[int(m[2])] = net
    w("    top_system u_core (")
    items = []
    done = set()
    for port, net in core_conn:
        m = re.match(r"(\w+)\[(\d+)\]$", port)
        if m:
            if m[1] in done:
                continue
            done.add(m[1])
            bits = buses[m[1]]
            items.append(".%s({%s})" % (m[1], ", ".join(bits[i] for i in sorted(bits, reverse=True))))
        else:
            items.append(".%s(%s)" % (port, net))
    for k, it in enumerate(items):
        w("        %s%s" % (it, "," if k < len(items) - 1 else ""))
    w("    );")
    w("")

    for inst, cell, x, y, orient, item in insts:
        if cell == "top_system":
            continue
        conns = []
        pg = []
        for pin, net, is_pg in ring_conns(cell, lef):
            (pg if is_pg else conns).append((pin, net))
        if cell == GPIO:
            p = item
            kind = SIGNALS[p][0]
            w("    wire %s_hi, %s_lo;" % (inst, inst))
            dm = {"in": "3'b001", "out": "3'b110", "bidir": "3'b110"}[kind]
            out = {"in": "1'b0", "out": "c_%s" % p, "bidir": "c_%s_o" % p}[kind]
            oe_n = {"in": "1'b1", "out": "1'b0", "bidir": "~c_%s_oe" % p}[kind]
            inp_dis = {"in": "1'b0", "out": "1'b1", "bidir": "1'b0"}[kind]
            in_net = {"in": "c_%s" % p, "out": "", "bidir": "c_%s_i" % p}[kind]
            conns += [("PAD", p), ("IN", in_net), ("OUT", out), ("OE_N", oe_n), ("DM", dm),
                      ("INP_DIS", inp_dis), ("IN_H", ""), ("PAD_A_NOESD_H", ""),
                      ("PAD_A_ESD_0_H", ""), ("PAD_A_ESD_1_H", ""),
                      # 1.8 V configuration: fixed
                      ("ENABLE_VDDIO", "1'b1"), ("HLD_OVR", "1'b0"), ("IB_MODE_SEL", "1'b0"),
                      ("VTRIP_SEL", "1'b0"), ("SLOW", "1'b0"), ("ANALOG_EN", "1'b0"),
                      ("ANALOG_SEL", "1'b0"), ("ANALOG_POL", "1'b0"),
                      # 3.3 V configuration: from the pad's own ESD-protected ties,
                      # never from core tie cells (wrong voltage)
                      ("TIE_HI_ESD", "%s_hi" % inst), ("TIE_LO_ESD", "%s_lo" % inst),
                      ("ENABLE_H", "%s_hi" % inst), ("HLD_H_N", "%s_hi" % inst),
                      ("ENABLE_VDDA_H", "%s_hi" % inst), ("ENABLE_INP_H", "%s_lo" % inst),
                      ("ENABLE_VSWITCH_H", "%s_lo" % inst)]
        elif item and item.startswith("@"):
            net = item[1:]
            padpin = [n for n in lef[cell]["pins"] if n.endswith("_PAD")][0]
            pg.append((padpin, inst[len("pad_"):]))
            for extra in ("VCCD1", "VSSD1"):
                if extra in lef[cell]["pins"]:
                    pg.append((extra, extra.lower()))
            if cell == POWER["vssa"] and "VSSIO" in lef[cell]["pins"]:
                pass  # already in RING
        w("    (* keep *)")
        w("    %s %s (" % (cell, inst))
        rows = [".%s(%s)" % (a, b) for a, b in conns]
        pgrows = [".%s(%s)" % (a, b) for a, b in pg]
        body = []
        if pgrows:
            body.append("`ifdef USE_POWER_PINS")
            body.extend("        %s," % r for r in pgrows)
            body.append("`endif")
        body.extend("        %s%s" % (r, "," if k < len(rows) - 1 else "") for k, r in enumerate(rows))
        if not rows and pgrows:
            # A cell with power pins only: drop the trailing comma inside the ifdef.
            body[-2] = body[-2].rstrip(",")
        L.extend(body)
        w("    );")
    w("")
    w("endmodule")
    open(path, "w").write("\n".join(L) + "\n")


def write_models(lef, cells, path):
    L = ["// Black-box models of the sky130_ef_io cells used by chip_top.v.",
         "// Generated by chip24/pads.py from the PDK LEF; pins only, no behaviour.", ""]
    for cell in sorted(cells):
        pins = lef[cell]["pins"]
        bus = {}
        scalar = []
        for n in pins:
            m = re.match(r"(\w+)\[(\d+)\]$", n)
            if m:
                bus.setdefault(m[1], []).append(int(m[2]))
            else:
                scalar.append(n)
        decl_pg, decl = [], []
        for n in scalar:
            d, use = pins[n]
            kw = {"INPUT": "input", "OUTPUT": "output"}.get(d, "inout")
            (decl_pg if use in ("POWER", "GROUND") else decl).append("%s %s" % (kw, n))
        for b, idx in bus.items():
            d, _ = pins["%s[%d]" % (b, idx[0])]
            kw = {"INPUT": "input", "OUTPUT": "output"}.get(d, "inout")
            decl.append("%s [%d:%d] %s" % (kw, max(idx), min(idx), b))
        L.append("(* blackbox *)")
        L.append("module %s (" % cell)
        if decl_pg:
            L.append("`ifdef USE_POWER_PINS")
            for k, dcl in enumerate(decl_pg):
                L.append("    %s%s" % (dcl, "," if (k < len(decl_pg) - 1 or decl) else ""))
            L.append("`endif")
        for k, dcl in enumerate(decl):
            L.append("    %s%s" % (dcl, "," if k < len(decl) - 1 else ""))
        L.append(");")
        L.append("endmodule")
        L.append("")
    open(path, "w").write("\n".join(L))


# Ring cells with no Liberty model in the PDK (sky130_fd_io/lib): only supply
# buses and the two analogue buses run through them.
NO_LIB = [CORNER, CONNECT] + [cell for _, cell in FILL]


def write_stub_lib(lef, path):
    L = ["/* Pin-only Liberty models of SkyWater ring cells that have no timing",
         "   model in the PDK. Generated by chip24/pads.py from the PDK LEF. No",
         "   timing arcs: the cells carry only supply and analogue buses. */",
         "library (uatr_io_ring_stubs) {",
         "  delay_model : table_lookup;",
         '  time_unit : "1ns";', '  voltage_unit : "1V";', '  current_unit : "1mA";',
         '  pulling_resistance_unit : "1kohm";', '  leakage_power_unit : "1nW";',
         "  capacitive_load_unit (1, pf);",
         "  nom_process : 1.0;", "  nom_temperature : 25.0;", "  nom_voltage : 1.8;",
         # Measurement thresholds, as in the sky130 libraries: OpenSTA
         # requires them even in a library without timing arcs.
         "  input_threshold_pct_rise : 50.0;", "  input_threshold_pct_fall : 50.0;",
         "  output_threshold_pct_rise : 50.0;", "  output_threshold_pct_fall : 50.0;",
         "  slew_lower_threshold_pct_rise : 20.0;", "  slew_lower_threshold_pct_fall : 20.0;",
         "  slew_upper_threshold_pct_rise : 80.0;", "  slew_upper_threshold_pct_fall : 80.0;"]
    for cell in NO_LIB:
        w, h = lef[cell]["size"]
        L.append("  cell (%s) {" % cell)
        L.append("    area : %.3f;" % (w * h))
        L.append("    dont_touch : true;")
        L.append("    dont_use : true;")
        for pin, (d, use) in sorted(lef[cell]["pins"].items()):
            if use in ("POWER", "GROUND"):
                continue
            L.append("    pin (%s) { direction : inout; capacitance : 0; }" % pin)
        L.append("  }")
    L.append("}")
    open(path, "w").write("\n".join(L) + "\n")


def main():
    lef = read_lef(sys.argv[1])
    insts = place(lef)
    write_netlist(insts, lef, os.path.join(HERE, "chip_top.v"))
    write_models(lef, {c for _, c, *_ in insts if c not in ("top_system", "decimator")},
                 os.path.join(HERE, "pad_cells.v"))
    write_stub_lib(lef, os.path.join(HERE, "pad_stubs.lib"))
    json.dump([{"inst": i, "cell": c, "x": x, "y": y, "orient": o} for i, c, x, y, o, _ in insts],
              open(os.path.join(HERE, "placement.json"), "w"), indent=0)
    pins = {}
    for i, c, x, y, o, item in insts:
        if c == GPIO:
            pins[item] = [[i, "PAD"]]
        elif item and item.startswith("@"):
            padpin = [n for n in lef[c]["pins"] if n.endswith("_PAD")][0]
            pins[i[len("pad_"):]] = [[i, padpin]]
    json.dump(pins, open(os.path.join(HERE, "pins.json"), "w"), indent=1)
    n_pads = sum(1 for _, c, *_ in insts if c == GPIO or c in POWER.values())
    n_mac = len(floorplan.MACROS)
    print("die %d x %d um, %d pads, %d ring cells, %d macros"
          % (DIE_W, DIE_H, n_pads, len(insts) - n_mac, n_mac))


if __name__ == "__main__":
    main()
