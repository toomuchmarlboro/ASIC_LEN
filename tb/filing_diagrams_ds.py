"""Filing figures 3-5 in data-sheet style (tb/ds_style.py).

Same content as tb/filing_diagrams.py, whose figures stay as they are:
  3  functional block diagram of top_system, every chip pin
  4  gate-level logic of one tdm8_rx output bit, cells and instance names from
     the routed netlist of the filed run
  5  transistor-level circuits of two of those cells (and2b_2, mux2_1), from
     the sky130_fd_sc_hd SPICE netlists of the PDK

Drawn at printed size (165 mm wide). Usage:
  python tb/filing_diagrams_ds.py <outdir> <tag>
"""
import os
import sys

import numpy as np
from matplotlib.patches import Arc, Polygon, Rectangle

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import ds_style as S  # noqa: E402
from ds_style import (box, bubble, bus_slash, dashed, dot, drawing_no, head,  # noqa: E402
                      line, notes, pin, text, wire)

OUT = sys.argv[1] if len(sys.argv) > 1 else "notes/figures/datasheet"
TAG = sys.argv[2] if len(sys.argv) > 2 else "full14"
FB = 6.0          # block and pin labels, pt


# ==========================================================================
# Figure 3: functional block diagram
# ==========================================================================

def pin_l(ax, y, name, x=22):
    pin(ax, x, y)
    text(ax, x - 1.6, y, name, size=FB, ha="right")
    return x + 0.85


def pin_r(ax, y, name, x=143):
    pin(ax, x, y)
    text(ax, x + 1.6, y, name, size=FB, ha="left")
    return x - 0.85


def pin_b(ax, x, name, y=21):
    pin(ax, x, y)
    text(ax, x, y - 1.6, name, size=FB, ha="center", va="top", rotation=90)
    return y + 0.85


def pin_t(ax, x, name, y=110):
    pin(ax, x, y)
    text(ax, x, y + 1.6, name, size=FB, ha="center", va="bottom", rotation=90)
    return y - 0.85


def fig3():
    ring = TAG.startswith(("core", "chip"))     # the core of the padded chip: one more note
    fig, ax = S.page(135 if ring else 126)
    if ring:
        ax.set_ylim(-9, 126)                    # room below the drawing for the note
    X0, X1, Y0, Y1 = 22, 143, 21, 110
    ax.add_patch(Rectangle((X0, Y0), X1 - X0, Y1 - Y0, fc="none", ec=S.INK, lw=S.LW_CHIP, zorder=4))
    text(ax, 62, 102.5, "TOP_SYSTEM", size=8.5)

    # clock domains, dashed
    for seg in ([(23.5, 108.5), (141.5, 108.5), (141.5, 22.5), (61.5, 22.5), (61.5, 57)],
                [(23.5, 57), (84, 57), (84, 108.5)], [(23.5, 57), (23.5, 108.5)],
                [(23.5, 22.5), (59.5, 22.5), (59.5, 55), (23.5, 55), (23.5, 22.5)]):
        dashed(ax, seg)
    text(ax, 25, 58.3, "AUDIO CLOCK DOMAIN\nCLK_24M576", size=5, va="bottom", linespacing=1.15)
    text(ax, 140.5, 107.8, "ETHERNET CLOCK DOMAIN\nRMII_REF_CLK", size=5, ha="right", va="top",
         linespacing=1.15)
    text(ax, 25, 54.2, "BOARD CLOCK DOMAIN\nCLK_50M_BOARD", size=5, va="top", linespacing=1.15)

    # ---- audio path
    box(ax, 30, 95, 48, 104, "TDM8\nMASTER", size=FB)
    rx = {"A": 83, "B": 73, "C": 63}                      # bottom of each receiver
    for k, y in rx.items():
        box(ax, 32, y, 48, y + 7, f"TDM8 RX {k}", size=FB)
    box(ax, 53, 73, 66, 90, "TDM16\nMERGE", size=FB)
    box(ax, 53, 63, 66, 70, "TDM16\nMERGE C", size=FB)
    box(ax, 70, 63, 77, 90, "PACKET FORMATTER", size=FB, rotate=True)
    box(ax, 80, 70, 88, 88)
    text(ax, 83, 79, "ASYNC FIFO", size=FB, ha="center", rotation=90)
    text(ax, 85.6, 79, "1024 × 8", size=5, ha="center", rotation=90)
    text(ax, 81.9, 69.2, "WR", size=4.5, ha="center", va="top")
    text(ax, 86.1, 69.2, "RD", size=4.5, ha="center", va="top")

    # clock in, BCLK out, LRCLK out
    x = pin_l(ax, 99.5, "CLK_24M576")
    wire(ax, [(x, 99.5), (30, 99.5)], end=True)
    dot(ax, 26, 99.5)
    line(ax, [(26, 99.5), (26, 106), (57, 106)])
    y = pin_t(ax, 57, "BCLK_OUT")
    wire(ax, [(57, 106), (57, y)], end=True)
    y = pin_t(ax, 39, "LRCLK_OUT")
    wire(ax, [(39, 104), (39, y)], end=True)
    # LRCLK to the three receivers
    line(ax, [(39, 95), (39, 93), (29, 93), (29, 65)])
    text(ax, 39.8, 92.4, "LRCLK", size=4.5, va="top")
    for k, y0 in rx.items():
        if k != "C":
            dot(ax, 29, y0 + 2)
        wire(ax, [(29, y0 + 2), (32, y0 + 2)], end=True)
        xp = pin_l(ax, y0 + 5, f"SDATA_IN_{k}")
        wire(ax, [(xp, y0 + 5), (32, y0 + 5)], end=True)
    # data path
    for k, y0 in rx.items():
        yy = y0 + 3.5
        wire(ax, [(48, yy), (53, yy)], end=True)
        bus_slash(ax, 50.5, yy, 192)
    wire(ax, [(66, 81.5), (70, 81.5)], end=True); bus_slash(ax, 68, 81.5, 384)
    wire(ax, [(66, 66.5), (70, 66.5)], end=True); bus_slash(ax, 68, 66.5, 192)
    wire(ax, [(77, 79), (80, 79)], end=True); bus_slash(ax, 78.4, 79, 8)

    # ---- Ethernet
    box(ax, 93, 78, 108, 87, "UDP/IP\nTRANSMIT", size=FB)
    box(ax, 93, 66, 108, 75, "ARP\nRESPONDER", size=FB)
    box(ax, 112, 66, 118, 87, "TX ARBITER", size=FB, rotate=True)
    box(ax, 123, 78, 138, 87, "RMII\nTRANSMIT", size=FB)
    box(ax, 123, 57.5, 138, 66.5, "RMII\nRECEIVE", size=FB)
    box(ax, 125, 93.5, 138, 102.5, "MDIO", size=FB)
    box(ax, 93, 44, 108, 52, "UDP\nRECEIVE", size=FB)
    wire(ax, [(88, 82.5), (93, 82.5)], end=True); bus_slash(ax, 90.5, 82.5, 8)
    wire(ax, [(108, 82.5), (112, 82.5)], end=True); bus_slash(ax, 110, 82.5, 8)
    wire(ax, [(108, 70.5), (112, 70.5)], end=True); bus_slash(ax, 110, 70.5, 8)
    wire(ax, [(118, 82.5), (123, 82.5)], end=True); bus_slash(ax, 120.5, 82.5, 8)
    # received frames to ARP and UDP receive
    line(ax, [(130.5, 57.5), (130.5, 55.5), (100.5, 55.5)])
    bus_slash(ax, 130.5, 56.6, 8, vertical=True)
    dot(ax, 100.5, 55.5)
    wire(ax, [(100.5, 55.5), (100.5, 66)], end=True)
    wire(ax, [(100.5, 55.5), (100.5, 52)], end=True)
    # Ethernet pins
    for y, n in ((101, "ETH_MDC"), (98, "ETH_MDIO_O"), (95, "ETH_MDIO_OE")):
        xp = pin_r(ax, y, n)
        wire(ax, [(138, y), (xp, y)], end=True)
    pin_r(ax, 92, "ETH_MDIO_I")
    xp = pin_r(ax, 89, "RMII_REF_CLK")
    wire(ax, [(xp, 89), (133, 89), (133, 87)], end=True)
    for y, n, w in ((84.5, "RMII_TX_EN", None), (80.5, "RMII_TXD[1:0]", 2)):
        xp = pin_r(ax, y, n)
        wire(ax, [(138, y), (xp, y)], end=True)
        if w:
            bus_slash(ax, 140, y, w)
    for y, n, w in ((64.5, "RMII_CRS_DV", None), (60.5, "RMII_RXD[1:0]", 2)):
        xp = pin_r(ax, y, n)
        wire(ax, [(xp, y), (138, y)], end=True)
        if w:
            bus_slash(ax, 140.5, y, w)

    # ---- ADC configuration
    box(ax, 63, 44, 83, 52, "ADAU1978\nSEQUENCER 1", size=FB)
    box(ax, 63, 31, 83, 38, "I²C MASTER 1", size=FB)
    box(ax, 113, 44, 133, 52, "ADAU1978\nSEQUENCER 2", size=FB)
    box(ax, 113, 31, 133, 38, "I²C MASTER 2", size=FB)
    wire(ax, [(93, 48), (83, 48)], end=True)
    wire(ax, [(73, 44), (73, 38)], end=True)
    wire(ax, [(123, 44), (123, 38)], end=True)
    for x0, bus in ((64.8, "I2C"), (114.8, "I2C2")):
        for i, (n, d) in enumerate((("SCL_I", "in"), ("SCL_O", "out"), ("SCL_OE", "out"),
                                    ("SDA_I", "in"), ("SDA_O", "out"), ("SDA_OE", "out"))):
            x = x0 + 3.4 * i
            yp = pin_b(ax, x, f"{bus}_{n}")
            if d == "in":
                wire(ax, [(x, yp), (x, 31)], end=True)
            else:
                wire(ax, [(x, 31), (x, yp)], end=True)

    # ---- reset, power sequencing and status
    box(ax, 26, 30, 57, 49, "RESET, POWER\nSEQUENCING\nAND STATUS", size=FB)
    for y, n in ((44, "RST_N"), (36, "CLK_50M_BOARD")):
        xp = pin_l(ax, y, n)
        wire(ax, [(xp, y), (26, y)], end=True)
    for i, n in enumerate(("ADC_RST_N", "PHY_RST_N", "EN_15V", "EN_48V", "TEST_LED",
                           "DEBUG_LED_RX", "DEBUG_LED_TX", "BUFFER_STATE")):
        x = 28.5 + 3.7 * i
        yp = pin_b(ax, x, n)
        wire(ax, [(x, 30), (x, yp)], end=True)

    items = ["BUS WIDTHS IN BITS.",
             "ETH_MDIO_I IS NOT CONNECTED; MDIO IS HELD IDLE.",
             "DASHED LINES: CLOCK DOMAINS."]
    if ring:
        items.append("IN THE CHIP THE PINS ARE PADS OF AN I/O RING; EACH _I/_O/_OE "
                     "TRIPLE IS ONE BIDIRECTIONAL PAD.")
    notes(ax, 136, 19.5, items, width_chars=24, size=4.8)
    drawing_no(ax, 163.6, 1.0, "UATR-F3")
    S.save(fig, f"{OUT}/filing_{TAG}_block.png")


# ==========================================================================
# Figure 4: gate level, one tdm8_rx output bit (u_rx_a, ch_data_out[0])
# ==========================================================================

def ff(ax, x, y, typ, inst, net, reset=True, w=17, h=18):
    """Flip-flop, lower-left corner (x, y). D, Q at y + h - 4; CLK at y + 4."""
    box(ax, x, y, x + w, y + h)
    line(ax, [(x, y + 2.8), (x + 1.8, y + 4), (x, y + 5.2)])
    text(ax, x + 0.8, y + h - 4, "D", size=5.5)
    text(ax, x + w - 0.8, y + h - 4, "Q", size=5.5, ha="right")
    text(ax, x + 2.4, y + 4, "CLK", size=4.8)
    text(ax, x + w / 2, y + h / 2 + 1.6, typ, size=6.5, ha="center")
    text(ax, x + w / 2, y + h / 2 - 1.2, inst, size=5.5, ha="center", weight="normal")
    text(ax, x + w / 2, y + h + 0.7, net, size=6, ha="center", va="bottom")
    pins = {"D": (x, y + h - 4), "Q": (x + w, y + h - 4), "CLK": (x, y + 4)}
    if reset:
        text(ax, x + w / 2, y + 1.7, "RESET_B", size=4.5, ha="center")
        bubble(ax, x + w / 2, y - 0.55)
        pins["R"] = (x + w / 2, y - 1.1)
    return pins


def fig4():
    fig, ax = S.page(100)
    # ---- row 1: serial input sampler, shift register, capture mux, output flop
    y1 = 60
    pin(ax, 4, 74)
    text(ax, 2.5, 75.6, "SDATA_IN_A", size=6, va="bottom")
    f0 = ff(ax, 27, y1, "DFXTP_2", "_54039_", "SDATA_F", reset=False)
    line(ax, [(4.85, 74), f0["D"]])
    # BCLK inverter: the input is sampled on the falling edge
    ax.add_patch(Polygon([(18, 61.8), (18, 66.2), (22, 64)], closed=True, fc="white",
                         ec=S.INK, lw=S.LW, zorder=4))
    bubble(ax, 22.55, 64)
    line(ax, [(23.1, 64), f0["CLK"]])
    text(ax, 17.2, 58.6, "INV_2", size=5.5, va="top")
    text(ax, 17.2, 56.2, "_53047__9", size=5, va="top", weight="normal")

    s0 = ff(ax, 51, y1, "DFRTP_1", "_53752_", "SHIFT_REG[0]")
    s7 = ff(ax, 80, y1, "DFRTP_1", "_53759_", "SHIFT_REG[7]")
    line(ax, [f0["Q"], s0["D"]])
    line(ax, [s0["Q"], (70.5, 74)])
    text(ax, 74, 74, "· · ·", size=9, ha="center")
    text(ax, 74, 71.6, "[1]…[6]", size=5, ha="center", va="top")
    line(ax, [(77.5, 74), s7["D"]])
    # shift_reg[7]: on down the chain, and into the capture mux
    line(ax, [s7["Q"], (101, 74)])
    dot(ax, 101, 74)
    wire(ax, [(101, 74), (101, 95), (104, 95)], end=True)
    text(ax, 105, 95, "TO SHIFT_REG[8] … [263]", size=6)
    line(ax, [(101, 74), (101, 69), (107, 69)])
    # capture mux
    ax.add_patch(Polygon([(107, 56), (107, 80), (115, 76.5), (115, 59.5)], closed=True,
                         fc="white", ec=S.INK, lw=S.LW_BOX, zorder=4))
    text(ax, 108, 77, "0", size=5.5)
    text(ax, 108, 69, "1", size=5.5)
    text(ax, 111, 59.3, "S", size=5, ha="center")
    text(ax, 111, 84.4, "MUX2_1", size=6, ha="center")
    text(ax, 111, 81.8, "_28355_", size=5.5, ha="center", weight="normal")
    fo = ff(ax, 123, 54, "DFRTP_4", "_54303_", "CH_DATA_OUT[0]")
    line(ax, [(115, 68), fo["D"]])
    line(ax, [fo["Q"], (144, 68)])
    dot(ax, 144, 68)
    wire(ax, [(144, 68), (148, 68)], end=True)
    text(ax, 149, 68, "TO TDM16\nMERGE", size=6, linespacing=1.1)
    # hold: the flop keeps its value between frames
    line(ax, [(144, 68), (144, 88), (104, 88), (104, 77), (107, 77)])
    text(ax, 124, 88.6, "HOLD", size=5.5, ha="center", va="bottom")
    # row 1 clock and reset
    text(ax, 15.3, 52, "CLK_24M576", size=5.5, ha="right")
    line(ax, [(120, 52), (16, 52), (16, 64), (18, 64)])
    for xb, p in ((48, s0), (77, s7)):
        dot(ax, xb, 52)
        line(ax, [(xb, 52), (xb, p["CLK"][1]), p["CLK"]])
    line(ax, [(120, 52), (120, fo["CLK"][1]), fo["CLK"]])
    text(ax, 15.3, 46.5, "RST_A", size=5.5, ha="right")
    line(ax, [(16, 46.5), (fo["R"][0], 46.5), fo["R"]])
    for p in (s0, s7):
        dot(ax, p["R"][0], 46.5)
        line(ax, [(p["R"][0], 46.5), p["R"]])

    # ---- row 2: LRCLK edge detector
    y2 = 18
    text(ax, 15.3, 32, "LRCLK", size=6, ha="right")
    d1 = ff(ax, 26, y2, "DFRTP_1", "_54968_", "LRCLK_D1")
    d2 = ff(ax, 52, y2, "DFRTP_1", "_54970_", "LRCLK_D2")
    line(ax, [(16, 32), d1["D"]])
    line(ax, [d1["Q"], d2["D"]])
    dot(ax, 47.5, 32)
    # and2b: X = B & ~A_N, B = lrclk_d1, A_N = lrclk_d2
    gx, gy, r = 82, 28, 5
    th = np.linspace(-np.pi / 2, np.pi / 2, 50)
    pts = [(gx, gy - r), (gx + 5, gy - r)] + \
          [(gx + 5 + r * np.cos(t), gy + r * np.sin(t)) for t in th[1:]] + [(gx, gy + r)]
    ax.add_patch(Polygon(pts, closed=True, fc="white", ec=S.INK, lw=S.LW_BOX, zorder=4))
    bubble(ax, gx - 0.55, gy - 2.5)
    text(ax, gx + 0.7, gy + 2.5, "B", size=4.5)
    text(ax, gx + 0.7, gy - 2.5, "A_N", size=4.5)
    text(ax, gx + 5, gy - r - 0.8, "AND2B_2", size=6, ha="center", va="top")
    text(ax, gx + 5, gy - r - 3.2, "_27043_", size=5.5, ha="center", va="top", weight="normal")
    line(ax, [(47.5, 32), (47.5, 41.5), (79, 41.5), (79, gy + 2.5), (gx, gy + 2.5)])
    line(ax, [d2["Q"], (74, 32), (74, gy - 2.5), (gx - 1.1, gy - 2.5)])
    line(ax, [(gx + 10, gy), (111, gy), (111, 57.75)])
    text(ax, 94, gy - 1.0, "CAPTURE STROBE", size=5.5, va="top")
    dot(ax, 111, 40)
    wire(ax, [(111, 40), (115, 40)], end=True)
    text(ax, 116, 40, "TO OTHER CAPTURE MUXES", size=5.5)
    # row 2 clock and reset
    text(ax, 15.3, 12.5, "CLK_24M576", size=5.5, ha="right")
    line(ax, [(16, 12.5), (49, 12.5), (49, d2["CLK"][1]), d2["CLK"]])
    dot(ax, 23, 12.5)
    line(ax, [(23, 12.5), (23, d1["CLK"][1]), d1["CLK"]])
    text(ax, 15.3, 7.5, "RST_A", size=5.5, ha="right")
    line(ax, [(16, 7.5), (d2["R"][0], 7.5), d2["R"]])
    dot(ax, d1["R"][0], 7.5)
    line(ax, [(d1["R"][0], 7.5), d1["R"]])

    notes(ax, 96, 22.0, [
        "CLK_24M576 IS THE TDM BIT CLOCK (BCLK). LRCLK COMES FROM THE TDM8 MASTER BLOCK.",
        "RST_A IS THE AUDIO-DOMAIN RESET FROM THE RESET SYNCHRONIZER.",
        f"CELL TYPES AND INSTANCE NAMES FROM THE ROUTED NETLIST OF RUN {TAG.upper()}. "
        "CLOCK-TREE, HOLD-DELAY AND FAN-OUT BUFFERS ADDED BY THE FLOW ARE NOT SHOWN."],
        width_chars=55)
    drawing_no(ax, 163.6, 1.0, "UATR-F4")
    S.save(fig, f"{OUT}/filing_{TAG}_logic.png")


# ==========================================================================
# Figure 5: transistor level of and2b_2 _27043_ and mux2_1 _28355_
# ==========================================================================

def mosfet(ax, c, yc, kind, gate=None, name="", size=""):
    """Enhancement MOSFET, drain/source leads on x = c, ending at yc +/- 5.
    The arrow on the source shows the type: n out of the channel (source at
    the bottom), p into it (source at the top)."""
    line(ax, [(c - 2.2, yc - 3), (c - 2.2, yc + 3)], lw=1.3)
    line(ax, [(c - 3.4, yc - 3), (c - 3.4, yc + 3)], lw=0.9)
    line(ax, [(c - 3.4, yc), (c - 7.5, yc)])
    line(ax, [(c - 2.2, yc + 2.2), (c, yc + 2.2), (c, yc + 5)])
    line(ax, [(c - 2.2, yc - 2.2), (c, yc - 2.2), (c, yc - 5)])
    if kind == "n":
        head(ax, (c - 0.25, yc - 2.2), "r", length=1.2, width=0.9)
    else:
        head(ax, (c - 1.95, yc + 2.2), "l", length=1.2, width=0.9)
    if gate:
        text(ax, c - 8, yc, gate, size=6.5, ha="right")
    text(ax, c + 0.9, yc + 1.3, name, size=5.5)
    text(ax, c + 0.9, yc - 1.3, size, size=5, weight="normal")


def rails(ax, T, B, x1):
    for y, n in ((T, "VPWR"), (B, "VGND")):
        pin(ax, 14, y)
        text(ax, 12.4, y, n, size=6, ha="right")
        line(ax, [(14.85, y), (x1, y)])


def inverter(ax, c, T, B, M, pname, nname, psize, nsize):
    """p over n on column c, gates tied on x = c - 7.5, output node at (c, M)."""
    mosfet(ax, c, T - 7, "p", None, pname, psize)
    mosfet(ax, c, B + 7, "n", None, nname, nsize)
    line(ax, [(c, T - 2), (c, T)])
    line(ax, [(c, B + 2), (c, B)])
    line(ax, [(c, T - 12), (c, B + 12)])
    line(ax, [(c - 7.5, T - 7), (c - 7.5, B + 7)])
    dot(ax, c, M)


def stub_pin(ax, y, name):
    pin(ax, 10, y)
    text(ax, 8.4, y, name, size=6.5, ha="right")
    line(ax, [(10.85, y), (13.5, y)])


def truth_table(ax, x0, ytop, header, rows, cw=7.0, rh=3.6):
    ncol, nrow = len(header), len(rows) + 1
    text(ax, x0 + cw * ncol / 2, ytop + 1.0, "TRUTH TABLE", size=5.5, ha="center", va="bottom")
    ax.add_patch(Rectangle((x0, ytop - rh * nrow), cw * ncol, rh * nrow, fc="none", ec=S.INK,
                           lw=S.LW, zorder=4))
    line(ax, [(x0, ytop - rh), (x0 + cw * ncol, ytop - rh)])
    for i in range(1, ncol):
        line(ax, [(x0 + cw * i, ytop), (x0 + cw * i, ytop - rh * nrow)])
    for i, h in enumerate(header):
        text(ax, x0 + cw * (i + 0.5), ytop - rh / 2, h, size=5.5, ha="center")
    for r, row in enumerate(rows, 1):
        for i, v in enumerate(row):
            text(ax, x0 + cw * (i + 0.5), ytop - rh * (r + 0.5), v, size=5.5, ha="center",
                 weight="normal")


def fig5():
    fig, ax = S.page(182)

    # (a) and2b_2: inverter on A_N, NAND2 of A' and B, output inverter (two fingers)
    B = 107
    T, M = B + 58, B + 29
    text(ax, 4, T + 11, "AND2B_2 (_27043_): LRCLK EDGE DETECTOR", size=7.5)
    text(ax, 4, T + 6.8, "X = B · ¬A_N", size=6.5, weight="normal")
    rails(ax, T, B, 110)
    inverter(ax, 28, T, B, M, "X6", "X7", "0.42/0.15", "0.42/0.15")
    pin(ax, 10, M)
    text(ax, 8.4, M, "A_N", size=6.5, ha="right")
    line(ax, [(10.85, M), (20.5, M)])
    dot(ax, 20.5, M)
    line(ax, [(28, M), (35, M)])
    text(ax, 35.6, M, "A'", size=6.5)
    stub_pin(ax, M - 10, "B")
    mosfet(ax, 58, T - 7, "p", "A'", "X0", "0.42/0.15")
    mosfet(ax, 78, T - 7, "p", "B", "X5", "0.42/0.15")
    for c in (58, 78):
        line(ax, [(c, T - 2), (c, T)])
    line(ax, [(58, T - 12), (58, T - 14), (78, T - 14), (78, T - 12)])
    dot(ax, 68, T - 14)
    mosfet(ax, 68, B + 19, "n", "A'", "X1", "0.42/0.15")
    mosfet(ax, 68, B + 7, "n", "B", "X8", "0.42/0.15")
    line(ax, [(68, T - 14), (68, B + 24)])
    line(ax, [(68, B + 14), (68, B + 12)])
    line(ax, [(68, B + 2), (68, B)])
    dot(ax, 68, M)
    line(ax, [(68, M), (96.5, M)])
    dot(ax, 96.5, M)
    text(ax, 82, M + 0.8, "N1", size=6, ha="center", va="bottom")
    inverter(ax, 104, T, B, M, "X2, X4", "X3, X9", "2 × 1.00/0.15", "2 × 0.65/0.15")
    line(ax, [(104, M), (124.15, M)])
    pin(ax, 125, M)
    text(ax, 126.6, M, "X", size=6.5)
    truth_table(ax, 141, M + 9, ["A_N", "B", "X"],
                [["0", "0", "0"], ["0", "1", "1"], ["1", "0", "0"], ["1", "1", "0"]])

    # (b) mux2_1: inverter on S, two-stack selector, output inverter
    B = 30
    T, M = B + 58, B + 29
    text(ax, 4, T + 11, "MUX2_1 (_28355_): CAPTURE MULTIPLEXER", size=7.5)
    text(ax, 4, T + 6.8, "X = A0 WHEN S = 0;  X = A1 WHEN S = 1", size=6.5, weight="normal")
    rails(ax, T, B, 118)
    inverter(ax, 28, T, B, M, "X3", "X10", "0.42/0.15", "0.42/0.15")
    pin(ax, 10, M)
    text(ax, 8.4, M, "S", size=6.5, ha="right")
    line(ax, [(10.85, M), (20.5, M)])
    dot(ax, 20.5, M)
    line(ax, [(28, M), (35, M)])
    text(ax, 35.6, M, "S'", size=6.5)
    stub_pin(ax, M + 10, "A0")
    stub_pin(ax, M - 10, "A1")
    for c, gt, nt, gb, nb in ((60, "S", "X0", "A0", "X6"), (84, "S'", "X2", "A1", "X4")):
        mosfet(ax, c, T - 7, "p", gt, nt, "0.42/0.15")
        mosfet(ax, c, T - 19, "p", gb, nb, "0.42/0.15")
        line(ax, [(c, T - 2), (c, T)])
        line(ax, [(c, T - 12), (c, T - 14)])
    for c, gt, nt, gb, nb in ((60, "A0", "X1", "S'", "X11"), (84, "A1", "X5", "S", "X9")):
        mosfet(ax, c, B + 19, "n", gt, nt, "0.42/0.15")
        mosfet(ax, c, B + 7, "n", gb, nb, "0.42/0.15")
        line(ax, [(c, B + 2), (c, B)])
        line(ax, [(c, B + 12), (c, B + 14)])
    line(ax, [(60, T - 24), (60, T - 26), (84, T - 26), (84, T - 24)])
    line(ax, [(60, B + 24), (60, B + 26), (84, B + 26), (84, B + 24)])
    line(ax, [(72, T - 26), (72, B + 26)])
    for y in (T - 26, B + 26, M):
        dot(ax, 72, y)
    line(ax, [(72, M), (104.5, M)])
    dot(ax, 104.5, M)
    text(ax, 88, M + 0.8, "Y", size=6, ha="center", va="bottom")
    inverter(ax, 112, T, B, M, "X8", "X7", "1.00/0.15", "0.65/0.15")
    line(ax, [(112, M), (132.15, M)])
    pin(ax, 133, M)
    text(ax, 134.6, M, "X", size=6.5)
    truth_table(ax, 143, M + 5.4, ["S", "X"], [["0", "A0"], ["1", "A1"]], cw=8)

    notes(ax, 4, 18.5, [
        "TRANSISTOR CIRCUITS OF THE SKY130_FD_SC_HD CELLS AND2B_2 AND MUX2_1, FROM THE SPICE "
        "NETLISTS OF THE SKYWATER SKY130 PDK (APACHE-2.0); INSTANCES _27043_ AND _28355_ OF "
        f"RUN {TAG.upper()} (SEE THE LOGIC DIAGRAM).",
        "P-CHANNEL DEVICES: PFET_01V8_HVT, BODY TO VPWR. N-CHANNEL DEVICES: NFET_01V8, BODY TO VGND.",
        "Xn: DEVICE NAME IN THE PDK NETLIST. W/L IN µm. X2, X4 AND X3, X9: TWO DEVICES IN PARALLEL.",
        "GATES ARE LABELLED WITH THEIR NET; NETS WITH THE SAME NAME ARE CONNECTED. "
        "A', N1, S' AND Y ARE INTERNAL NODES."], width_chars=118)
    drawing_no(ax, 163.6, 1.0, "UATR-F5")
    S.save(fig, f"{OUT}/filing_{TAG}_schematic.png")


if __name__ == "__main__":
    os.makedirs(OUT, exist_ok=True)
    fig3()
    fig4()
    fig5()
