#!/usr/bin/env python3
"""Floorplan of the second-filing chip (chip24): the one place its geometry is decided.

    python3 chip24/floorplan.py            writes chip24/floorplan.json

Read by chip24/pads.py (die, pad plan, macro placement), flow/fences.py
(--plan: the block fences) and tb/floorplan_chip24.py (the figures). Why this
arrangement: notes/floorplan24.md.

Two levels of physical hierarchy: the I/O ring, three hard decimator macros,
and the rest of the logic as flat standard cells around them. The floorplan
follows the data:

    N pads   sdata_in_A        sdata_in_B  clk_24m576        sdata_in_C
            +--------------------------------------------------------+
            | |  rx_a  merge |   rx_b  fmt  master | rx_c ... clkmon | <- band
    W pads  |C|--------------+---------------------+-----------------|
    Ethernet|O|              |                     |                 |
            |L|   decimator  |     decimator       |    decimator    |
            |U|   lane A     |     lane B          |    lane C       |
            |M|   ch 1-8     |     ch 9-16         |    ch 17-24     |
            |N|              |                     |                 |
            +--------------------------------------------------------+
    S pads      vccd1 vssd1         vccd1 vssd1         vccd1 vssd1

- Lanes: one 8-channel decimator macro per TDM line, all pins on its top
  edge, facing the band.
- Band (front end): each lane's tdm8_rx right above it and under its own
  sdata_in pad; fmt over the centre lane, where the 3 x 192 output bits meet;
  the clock pad over the centre lane too, so the clock tree reaches the three
  lanes evenly.
- Column (back end): the CDC FIFO at the top, next to fmt (it is written in
  the audio domain and read in the RMII domain, so it sits between the two),
  then the top-level glue, then the Ethernet blocks down the side facing the
  Ethernet pads.
- Supply: a vccd1/vssd1 pad pair under each lane, the macros being most of
  the current; one more pair on N for the band and column.
"""

import json
import os

HERE = os.path.dirname(os.path.abspath(__file__))

# ---- macro ---------------------------------------------------------------------
# Hardened by config_decim_poly.json (run decimpoly1): 1500 x 2000 um, every
# pin on the top edge (pin_order_decim.cfg). The decimator's delay lines are
# shift registers (src/decimator.v, 2026-11-13), so the macro routes without
# GRT_ALLOW_CONGESTION. The earlier conversion, read through 24-bit 1368:1
# multiplexers, needed 2760 x 4150 (30 %): 1680 x 3700 and 2300 x 4150 failed
# global routing with GRT-0118.
MACRO_W, MACRO_H = 1500, 2000

# ---- geometry, um ------------------------------------------------------------------
INSET = 242          # die edge to CORE_AREA: room for the 211 um pads and the core ring
MARGIN = 20          # CORE_AREA edge to macros and logic regions
GAP = 60             # between lanes, and lane to column: PDN straps and a routing channel
COLUMN_W = 480       # back-end column
BAND_H = 480         # front-end band; 280 failed chip global routing (GRT-0118, run chip24a_fail)
BAND_GAP = 100       # lanes to band: the macros' 391 pins each are on this edge

x0 = INSET + MARGIN
COLUMN = (x0, INSET + MARGIN)                      # lower-left; height set below
LANE_X = [x0 + COLUMN_W + GAP + k * (MACRO_W + GAP) for k in range(3)]
LANE_Y = INSET + MARGIN
# East of lane C, a full GAP, not MARGIN: a 20 um strip there got no tap
# cells (rows too short for tapcell), so its endcaps, fill decaps and the east
# pad ties had floating n-wells (run chip24p: LVS 5396, Magic nwell.4 and
# LU.2/LU.3). The 60 um gaps between lanes get taps.
CORE_X1 = LANE_X[2] + MACRO_W + GAP
BAND_Y0 = LANE_Y + MACRO_H + BAND_GAP
BAND_Y1 = BAND_Y0 + BAND_H
CORE_Y1 = BAND_Y1 + MARGIN
DIE_W, DIE_H = CORE_X1 + INSET, CORE_Y1 + INSET
CORE_AREA = [INSET, INSET, CORE_X1, CORE_Y1]

REGIONS = {
    "column": (x0, LANE_Y, x0 + COLUMN_W, BAND_Y1),
    "band": (LANE_X[0], BAND_Y0, LANE_X[2] + MACRO_W, BAND_Y1),
}
MACROS = [{"inst": "u_core.u_decim_%s" % l, "cell": "decimator", "x": LANE_X[k], "y": LANE_Y,
           "w": MACRO_W, "h": MACRO_H, "orient": "R0", "lane": l.upper()}
          for k, l in enumerate("abc")]
LANE_CX = [x + MACRO_W // 2 for x in LANE_X]

# ---- fences ----------------------------------------------------------------------
# Synthesised cell area per block, um2 (run core24fp, UATR.CreateFences report).
CELL_AREA = {
    "u_fifo": 375135, "u_fmt": 32957, "glue": 20971, "u_rx_b": 14561, "u_rx_a": 14096,
    "u_rx_c": 13932, "u_adau_sequencer": 9666, "u_adau_sequencer_2": 7358,
    "u_merge_c": 7207, "u_arp": 6491, "u_rmii": 6271, "u_i2c_master": 5846,
    "u_rmii_rx": 5485, "u_merge": 4415, "u_i2c_master_2": 4245, "u_udp": 2147,
    "u_clkmon": 1981, "u_udp_rx": 1315, "u_master": 611,
}
MIN_WEIGHT = 30000   # small blocks get equal fences, so each row reads as even cells
FENCE_GAP = 8        # empty channel between neighbouring fences

# The band is cut into one segment per lane, so each lane's front end sits
# right above it; the column top to bottom follows the FIFO -> UDP -> RMII path.
# I2C bus 1 configures the ADCs of lines A and B, bus 2 those of line C, so
# each bus's master and sequencer sit over the lane(s) they serve.
BAND_SEGMENTS = [
    ["u_rx_a", "u_merge", "u_i2c_master", "u_adau_sequencer"],   # over lane A
    ["u_rx_b", "u_fmt", "u_master"],                # over lane B: fmt at the chip's data centre
    ["u_rx_c", "u_merge_c", "u_i2c_master_2", "u_adau_sequencer_2",
     "u_clkmon"],                                   # over lane C, toward the E pads
]
# glue sits in the column under the FIFO: most of it is in the RMII domain
# (the learned MAC address, pc_mac_r, read by ARP, UDP and RMII) and it holds
# the reset synchronisers. At the east end of the band (run chip24c) its
# paths to the column were 8-9 mm long: setup -40 ns at signoff.
COLUMN_ORDER = ["u_fifo", "glue", "u_udp", "u_arp", "u_udp_rx", "u_rmii", "u_rmii_rx"]


def weight(b):
    return max(CELL_AREA[b], MIN_WEIGHT)


def split(lo, hi, blocks, gap):
    """Cut [lo, hi] among blocks in proportion to weight, with gap between."""
    free = hi - lo - gap * (len(blocks) - 1)
    total = sum(weight(b) for b in blocks)
    out, pos = [], lo
    for b in blocks:
        size = free * weight(b) / total
        out.append((b, pos, pos + size))
        pos += size + gap
    return out


def fences():
    out = []
    bx0, by0, bx1, by1 = REGIONS["band"]
    # segment k spans lane k plus half of each neighbouring gap
    edges = [bx0] + [LANE_X[k] + MACRO_W + GAP / 2 for k in range(2)] + [bx1]
    for k, blocks in enumerate(BAND_SEGMENTS):
        lo = edges[k] + (FENCE_GAP / 2 if k else 0)
        hi = edges[k + 1] - (FENCE_GAP / 2 if k < 2 else 0)
        for b, a, z in split(lo, hi, blocks, FENCE_GAP):
            out.append({"block": b, "x0": a, "y0": by0, "x1": z, "y1": by1})
    cx0, cy0, cx1, cy1 = REGIONS["column"]
    for b, a, z in split(cy0, cy1, list(reversed(COLUMN_ORDER)), FENCE_GAP):
        out.append({"block": b, "x0": cx0, "y0": a, "x1": cx1, "y1": z})
    for f in out:
        f["cell_area_um2"] = CELL_AREA[f["block"]]
        f["utilisation"] = round(CELL_AREA[f["block"]] / ((f["x1"] - f["x0"]) * (f["y1"] - f["y0"])), 3)
        for k in ("x0", "y0", "x1", "y1"):
            f[k] = round(f[k], 3)
    return out


# ---- pads ------------------------------------------------------------------------
# Order along each side, low to high coordinate (N/S left to right, E/W bottom
# to top). "name@c" pins the pad's centre to coordinate c (um along the side);
# pads between two anchors are spread evenly. "@net" is a power pad,
# "+connect" the VCCHIB/VSWITCH slice. 13/13/14/9 pads N/W/E/S: S holds the
# lanes' supply pairs, and its signals moved to the sides their logic faces.
A, B, C = LANE_CX
SIDES = {
    "N": ["@vccd1", "@vssd1", "sdata_in_A@%d" % A, "i2c_scl", "i2c_sda", "adc_rst_n",
          "sdata_in_B@%d" % (B - 150), "clk_24m576@%d" % (B + 150), "bclk_out", "lrclk_out",
          "@vddio", "sdata_in_C@%d" % C, "@vssio"],
    "W": ["@vssd", "rmii_tx_en", "rmii_txd0", "rmii_txd1", "eth_mdc", "eth_mdio", "phy_rst_n",
          "rmii_crs_dv", "rmii_rxd0", "rmii_rxd1", "@vccd", "rmii_ref_clk", "clk_50m_board"],
    "E": ["@vddio", "test_led", "debug_led_tx", "+connect", "debug_led_rx", "buffer_state",
          "rst_n", "en_15v", "en_48v", "i2c2_scl", "i2c2_sda", "clkmon_audio_ok",
          "clkmon_rmii_ok", "clkmon_board_ok", "clkmon_rosc_div"],
    # Lane B's vccd1 pad sits 160 um west of the lane centre, not 100: at 100
    # its core-side tab (met3) lay under a vssd1 met4 strap of the core grid,
    # which blocked the via up to the core ring, and the pad was left
    # unconnected (PSM-0039, run chip24p). At 160 the tab is between straps.
    "S": ["@vssa", "@vccd1@%d" % (A - 100), "@vssd1@%d" % (A + 100), "@vdda",
          "@vccd1@%d" % (B - 160), "@vssd1@%d" % (B + 100), "@vssio",
          "@vccd1@%d" % (C - 100), "@vssd1@%d" % (C + 100)],
}


def plan():
    return {
        "die": [DIE_W, DIE_H], "core_area": CORE_AREA, "regions": REGIONS,
        "macros": MACROS, "fences": fences(), "sides": SIDES,
    }


if __name__ == "__main__":
    p = plan()
    json.dump(p, open(os.path.join(HERE, "floorplan.json"), "w"), indent=1)
    print("die %d x %d um, core area %s" % (DIE_W, DIE_H, CORE_AREA))
    for m in MACROS:
        print("  %-18s lane %s at (%d, %d), %d x %d" % (m["inst"], m["lane"], m["x"], m["y"], m["w"], m["h"]))
    for f in p["fences"]:
        print("  fence %-20s (%7.1f %7.1f)-(%7.1f %7.1f) util %.2f"
              % (f["block"], f["x0"], f["y0"], f["x1"], f["y1"], f["utilisation"]))
