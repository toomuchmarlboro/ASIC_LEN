"""Filing figures 3-5 of the second filing (chip24), data-sheet style.

The second-filing counterparts of tb/filing_diagrams_ds.py (whose chip8
figures stay as they are), in the same style (tb/ds_style.py):
  3  functional block diagram of chip_top: the I/O ring's pins, the blocks,
     the three decimator hard macros, the clock monitor and the clock domains
  4  gate-level logic of the clock monitor: the ring oscillator and the
     loss-of-clock path of the audio clock, cell types and instance names
     from the routed netlist of the run
  5  transistor-level circuits of the two ring cells (nand2_1,
     dlygate4sd3_1), from the sky130_fd_sc_hd SPICE netlists of the PDK

Drawn at printed size (165 mm wide). Usage:
  python tb/filing_diagrams24_ds.py <outdir> <tag>
Writes <outdir>/filing_<tag>_{block,logic,schematic}.png.
"""
import os
import sys

import numpy as np
from matplotlib.patches import Polygon, Rectangle

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import ds_style as S  # noqa: E402
from ds_style import (box, bubble, bus_slash, dashed, dot, drawing_no, line,  # noqa: E402
                      notes, pin, text, wire)
from filing_diagrams_ds import ff, inverter, mosfet, rails, stub_pin, truth_table  # noqa: E402

OUT = sys.argv[1] if len(sys.argv) > 1 else "notes/figures/datasheet"
TAG = sys.argv[2] if len(sys.argv) > 2 else "chip24t"
FB = 6.0          # block and pin labels, pt
X0, X1, Y0, Y1 = 22, 143, 21, 112      # chip outline


# ==========================================================================
# Figure 3: functional block diagram
# ==========================================================================

def pin_l(ax, y, name, x=X0):
    pin(ax, x, y)
    text(ax, x - 1.6, y, name, size=FB, ha="right")
    return x + 0.85


def pin_r(ax, y, name, x=X1):
    pin(ax, x, y)
    text(ax, x + 1.6, y, name, size=FB, ha="left")
    return x - 0.85


def pin_b(ax, x, name, y=Y0):
    pin(ax, x, y)
    text(ax, x, y - 1.6, name, size=FB, ha="center", va="top", rotation=90)
    return y + 0.85


def pin_t(ax, x, name, y=Y1):
    pin(ax, x, y)
    text(ax, x, y + 1.6, name, size=FB, ha="center", va="bottom", rotation=90)
    return y - 0.85


def macro(ax, x0, y0, x1, y1, name, sub):
    """Hard macro: double outline."""
    box(ax, x0, y0, x1, y1)
    ax.add_patch(Rectangle((x0 + 0.6, y0 + 0.6), x1 - x0 - 1.2, y1 - y0 - 1.2, fc="none",
                           ec=S.INK, lw=S.LW, zorder=4))
    text(ax, (x0 + x1) / 2, (y0 + y1) / 2 + 1.1, name, size=5.3, ha="center")
    text(ax, (x0 + x1) / 2, (y0 + y1) / 2 - 1.5, sub, size=4.5, ha="center")


def fig3():
    fig, ax = S.page(156)
    ax.set_ylim(-22, 134)
    ax.add_patch(Rectangle((X0, Y0), X1 - X0, Y1 - Y0, fc="none", ec=S.INK, lw=S.LW_CHIP, zorder=4))
    text(ax, 64, 107.5, "CHIP_TOP", size=8.5)

    # clock domains, dashed
    dashed(ax, [(23.5, 110.5), (92.5, 110.5), (92.5, 58.5), (23.5, 58.5), (23.5, 110.5)])
    dashed(ax, [(92.5, 110.5), (141.5, 110.5), (141.5, 22.5), (53.5, 22.5), (53.5, 58.5)])
    dashed(ax, [(23.5, 22.5), (51.5, 22.5), (51.5, 56.5), (23.5, 56.5), (23.5, 22.5)])
    dashed(ax, [(75.5, 23.5), (111.5, 23.5), (111.5, 50), (75.5, 50), (75.5, 23.5)])
    text(ax, 25, 59.6, "AUDIO CLOCK DOMAIN\nCLK_24M576", size=5, va="bottom", linespacing=1.15)
    text(ax, 140.5, 109.8, "ETHERNET CLOCK DOMAIN\nRMII_REF_CLK", size=5, ha="right", va="top",
         linespacing=1.15)
    text(ax, 25, 55.7, "BOARD CLOCK DOMAIN\nCLK_50M_BOARD", size=5, va="top", linespacing=1.15)
    text(ax, 76.5, 49.3, "RING OSCILLATOR CLOCK DOMAIN", size=5, va="top")

    # ---- audio path
    box(ax, 27, 97, 39, 105, "TDM8\nMASTER", size=FB)
    rx = {"A": 84, "B": 74, "C": 64}                      # bottom of each receiver / decimator
    for k, y in rx.items():
        box(ax, 27, y, 38, y + 7, f"TDM8\nRX {k}", size=5.5)
    box(ax, 42, 74, 50.5, 91, "TDM16\nMERGE", size=5.5)
    box(ax, 42, 64, 50.5, 71, "TDM16\nMERGE C", size=4.9)
    for k, (y, ch) in zip("ABC", ((84, "CH 1-8"), (74, "CH 9-16"), (64, "CH 17-24"))):
        macro(ax, 55, y, 71, y + 7, f"DECIMATOR {k}", ch)
    box(ax, 75, 64, 81, 91, "PACKET FORMATTER", size=FB, rotate=True)
    box(ax, 84.5, 70, 92, 88)
    text(ax, 87.3, 79, "ASYNC FIFO", size=FB, ha="center", rotation=90)
    text(ax, 89.8, 79, "1024 × 8", size=5, ha="center", rotation=90)
    text(ax, 86.2, 69.2, "WR", size=4.5, ha="center", va="top")
    text(ax, 90.3, 69.2, "RD", size=4.5, ha="center", va="top")

    # clock in, BCLK out, LRCLK out
    x = pin_l(ax, 101, "CLK_24M576")
    wire(ax, [(x, 101), (27, 101)], end=True)
    dot(ax, 25, 101)
    line(ax, [(25, 101), (25, 107.5), (52, 107.5)])
    y = pin_t(ax, 52, "BCLK_OUT")
    wire(ax, [(52, 107.5), (52, y)], end=True)
    y = pin_t(ax, 33, "LRCLK_OUT")
    wire(ax, [(33, 105), (33, y)], end=True)
    # LRCLK to the three receivers
    line(ax, [(33, 97), (33, 94.5), (25.8, 94.5), (25.8, 66)])
    text(ax, 33.8, 94.0, "LRCLK", size=4.5, va="top")
    for k, y0 in rx.items():
        if k != "C":
            dot(ax, 25.8, y0 + 2)
        wire(ax, [(25.8, y0 + 2), (27, y0 + 2)], end=True)
        xp = pin_l(ax, y0 + 5, f"SDATA_IN_{k}")
        wire(ax, [(xp, y0 + 5), (27, y0 + 5)], end=True)
    # receivers to the merges
    for k, y0 in rx.items():
        yy = y0 + 3.5
        wire(ax, [(38, yy), (42, yy)], end=True)
        bus_slash(ax, 40, yy, 192)
    # merges to the decimators, decimators to the formatter
    for yy in (87.5, 77.5, 67.5):
        wire(ax, [(50.5, yy), (55, yy)], end=True)
        bus_slash(ax, 52.75, yy, 192)
        wire(ax, [(71, yy), (75, yy)], end=True)
        bus_slash(ax, 73, yy, 192)
    wire(ax, [(81, 79), (84.5, 79)], end=True)
    bus_slash(ax, 82.7, 79, 8)

    # ---- Ethernet
    box(ax, 96, 79, 109, 88, "UDP/IP\nTRANSMIT", size=FB)
    box(ax, 96, 67, 109, 76, "ARP\nRESPONDER", size=5.2)
    box(ax, 112, 67, 117, 88, "TX ARBITER", size=FB, rotate=True)
    box(ax, 121, 79, 134, 88, "RMII\nTRANSMIT", size=FB)
    box(ax, 121, 59.5, 134, 68, "RMII\nRECEIVE", size=FB)
    box(ax, 123, 95, 134, 104, "MDIO", size=FB)
    box(ax, 96, 51, 109, 58, "UDP\nRECEIVE", size=FB)
    wire(ax, [(92, 83.5), (96, 83.5)], end=True); bus_slash(ax, 94, 83.5, 8)
    wire(ax, [(109, 83.5), (112, 83.5)], end=True); bus_slash(ax, 110.5, 83.5, 8)
    wire(ax, [(109, 71.5), (112, 71.5)], end=True); bus_slash(ax, 110.5, 71.5, 8)
    wire(ax, [(117, 83.5), (121, 83.5)], end=True); bus_slash(ax, 119, 83.5, 8)
    # received frames to ARP and UDP receive
    line(ax, [(127.5, 59.5), (127.5, 62.0 - 3.0), (127.5, 58.8), (102.5, 58.8)])
    bus_slash(ax, 120, 58.8, 8)
    dot(ax, 102.5, 58.8)
    wire(ax, [(102.5, 58.8), (102.5, 67)], end=True)
    wire(ax, [(102.5, 58.8), (102.5, 58)], end=True)
    # Ethernet pins
    xp = pin_r(ax, 102, "ETH_MDC")
    wire(ax, [(134, 102), (xp, 102)], end=True)
    xp = pin_r(ax, 97.5, "ETH_MDIO")
    wire(ax, [(134, 97.5), (xp, 97.5)], end=True, start=True)
    xp = pin_r(ax, 92, "RMII_REF_CLK")
    wire(ax, [(xp, 92), (127.5, 92), (127.5, 88)], end=True)
    for y, n in ((86, "RMII_TX_EN"), (83, "RMII_TXD0"), (80, "RMII_TXD1")):
        xp = pin_r(ax, y, n)
        wire(ax, [(134, y), (xp, y)], end=True)
    for y, n in ((66.5, "RMII_CRS_DV"), (63.75, "RMII_RXD0"), (61, "RMII_RXD1")):
        xp = pin_r(ax, y, n)
        wire(ax, [(xp, y), (134, y)], end=True)

    # ---- ADC configuration
    box(ax, 56, 44, 73, 52, "ADAU1978\nSEQUENCER 1", size=FB)
    box(ax, 56, 30, 73, 37, "I²C MASTER 1", size=FB)
    box(ax, 114, 44, 131, 52, "ADAU1978\nSEQUENCER 2", size=FB)
    box(ax, 114, 30, 131, 37, "I²C MASTER 2", size=FB)
    line(ax, [(96, 54.5), (74.5, 54.5), (74.5, 50)])
    wire(ax, [(74.5, 50), (73, 50)], end=True)
    wire(ax, [(64.5, 44), (64.5, 37)], end=True)
    wire(ax, [(122.5, 44), (122.5, 37)], end=True)
    for xs, bus in (((61, 68), "I2C"), ((119, 126), "I2C2")):
        for x, n in zip(xs, ("SCL", "SDA")):
            yp = pin_b(ax, x, f"{bus}_{n}")
            wire(ax, [(x, 30), (x, yp)], end=True, start=True)

    # ---- clock monitor: ring oscillator and loss-of-clock monitor
    box(ax, 77.5, 26, 109.5, 47)
    text(ax, 93.5, 45.6, "CLOCK MONITOR", size=FB, ha="center", va="center")
    box(ax, 79.5, 28.5, 88.5, 36.5, "RING\nOSCIL-\nLATOR", size=5.0)
    box(ax, 92.5, 28.5, 107.5, 36.5, "LOSS-OF-CLOCK\nMONITOR", size=4.5)
    wire(ax, [(88.5, 32.5), (92.5, 32.5)], end=True)
    text(ax, 90.5, 33.1, "CLK", size=4.0, ha="center", va="bottom")
    for i, (n, xa) in enumerate((("CLK_24M576", 96.5), ("RMII_REF_CLK", 100.5),
                                 ("CLK_50M_BOARD", 104.5))):
        yy = 43.6 - 1.6 * i
        text(ax, 94.6, yy, n, size=4.3, ha="right")
        line(ax, [(95.0, yy), (xa, yy)])
        wire(ax, [(xa, yy), (xa, 36.5)], end=True)
    text(ax, 79.3, 38.4, "RST_N", size=4.3, ha="left")
    line(ax, [(83.6, 38.4), (84, 38.4)])
    wire(ax, [(84, 38.4), (84, 36.5)], end=True)
    for i, n in enumerate(("CLKMON_AUDIO_OK", "CLKMON_RMII_OK", "CLKMON_BOARD_OK",
                           "CLKMON_ROSC_DIV")):
        x = 94.5 + 3.6 * i
        yp = pin_b(ax, x, n)
        wire(ax, [(x, 28.5), (x, yp)], end=True)

    # ---- reset, power sequencing and status
    box(ax, 26, 30, 50, 47, "RESET, POWER\nSEQUENCING\nAND STATUS", size=FB)
    for y, n in ((43, "RST_N"), (35, "CLK_50M_BOARD")):
        xp = pin_l(ax, y, n)
        wire(ax, [(xp, y), (26, y)], end=True)
    for i, n in enumerate(("ADC_RST_N", "PHY_RST_N", "EN_15V", "EN_48V", "TEST_LED",
                           "DEBUG_LED_RX", "DEBUG_LED_TX", "BUFFER_STATE")):
        x = 27.5 + 3.0 * i
        yp = pin_b(ax, x, n)
        wire(ax, [(x, 30), (x, yp)], end=True)

    notes(ax, 4, -3.0, [
        "BUS WIDTHS IN BITS.",
        "DOUBLE OUTLINE: HARD MACRO. THE THREE DECIMATORS ARE ONE LAYOUT, PLACED THREE TIMES.",
        "DASHED LINES: CLOCK DOMAINS. THE RING OSCILLATOR IS A FOURTH CLOCK, MADE ON THE CHIP; "
        "CLKMON_ROSC_DIV IS ITS FREQUENCY DIVIDED BY 256.",
        "DECIMATORS: 8 CHANNELS EACH, 24 BIT, 96 kHz IN, 24 kHz OUT.",
        "EVERY PIN IS A PAD OF THE I/O RING. I2C_*, I2C2_* AND ETH_MDIO ARE BIDIRECTIONAL; "
        "MDIO IS HELD IDLE AND ITS INPUT IS NOT USED."], width_chars=150, size=4.6)
    drawing_no(ax, 163.6, -21.0, "UATR24-F3")
    S.save(fig, f"{OUT}/filing_{TAG}_block.png")


# ==========================================================================
# Figure 4: gate level of the clock monitor (ring oscillator, audio-clock path)
# ==========================================================================

NL_RING = "U_CORE.U_CLKMON."


def buf(ax, x, y, typ, inst, w=7.0, h=6.0):
    """Non-inverting buffer, input at (x, y); returns the output point."""
    ax.add_patch(Polygon([(x, y - h / 2), (x, y + h / 2), (x + w, y)], closed=True, fc="white",
                         ec=S.INK, lw=S.LW_BOX, zorder=4))
    text(ax, x + w / 2, y - h / 2 - 0.8, typ, size=4.6, ha="center", va="top")
    text(ax, x + w / 2, y - h / 2 - 2.9, inst, size=4.3, ha="center", va="top", weight="normal")
    return (x + w, y)


def and_shape(ax, gx, gy, r=4.0, flat=3.0):
    th = np.linspace(-np.pi / 2, np.pi / 2, 50)
    pts = [(gx, gy - r), (gx + flat, gy - r)] + \
          [(gx + flat + r * np.cos(t), gy + r * np.sin(t)) for t in th[1:]] + [(gx, gy + r)]
    ax.add_patch(Polygon(pts, closed=True, fc="white", ec=S.INK, lw=S.LW_BOX, zorder=4))
    return gx + flat + r


def xor_shape(ax, gx, gy, r=4.0, L=8.0):
    """XOR outline: curved back at gx, pointed front at gx + L."""
    t = np.linspace(-1, 1, 40)
    back = [(gx + 1.4 * (1 - t_ ** 2), gy + r * t_) for t_ in t]
    top = [(gx + 1.4 + (L - 1.4) * u, gy + r - r * u ** 2) for u in np.linspace(0, 1, 30)]
    bot = [(gx + 1.4 + (L - 1.4) * u, gy - r + r * u ** 2) for u in np.linspace(1, 0, 30)]
    pts = back[::-1][:1] + top + bot[1:] + [(gx, gy - r)]
    ax.add_patch(Polygon([(gx, gy + r)] + top + bot + back[1:-1], closed=True, fc="white",
                         ec=S.INK, lw=S.LW_BOX, zorder=4))
    xs = [gx - 1.2 + 1.4 * (1 - t_ ** 2) for t_ in t]
    ax.plot(xs, [gy + r * t_ for t_ in t], color=S.INK, lw=S.LW_BOX, zorder=4)
    return gx + L


def fig4():
    fig, ax = S.page(128)
    ax.set_ylim(-10, 118)

    # ---- (a) ring oscillator: NAND2 enable and 24 delay cells
    yr = 101
    text(ax, 4, 113, "RING OSCILLATOR", size=7)
    pin(ax, 10, yr + 2)
    text(ax, 8.4, yr + 2, "RST_N", size=6, ha="right")
    gx = 20
    xo = and_shape(ax, gx, yr)
    bubble(ax, xo + 0.55, yr)
    line(ax, [(10.85, yr + 2), (gx, yr + 2)])
    text(ax, gx + 0.5, yr + 2, "A", size=4.3)
    text(ax, gx + 0.5, yr - 2, "B", size=4.3)
    text(ax, gx + 3.5, yr - 4.8, "NAND2_1", size=4.6, ha="center", va="top")
    text(ax, gx + 3.5, yr - 6.9, "RING_NAND", size=4.3, ha="center", va="top", weight="normal")
    x = xo + 1.1
    nets = {}
    for i, xb in ((0, 38), (1, 56), (22, 102), (23, 120)):
        line(ax, [(x, yr), (xb, yr)])
        text(ax, xb - 1.0, yr + 0.6, f"RING[{i}]", size=4.3, ha="right", va="bottom")
        x, _ = buf(ax, xb, yr, "DLYGATE4SD3_1", f"RING_DLY[{i}].U_DLY")
        if i == 1:
            line(ax, [(x, yr), (73, yr)])
            text(ax, 79, yr, "· · ·", size=9, ha="center")
            text(ax, 79, yr - 2.4, "RING_DLY[2] … [21]", size=4.3, ha="center", va="top",
                 weight="normal")
            x = 85
    line(ax, [(x, yr), (140, yr)])
    text(ax, 132, yr + 0.6, "RING[24]", size=4.3, ha="center", va="bottom")
    dot(ax, 136, yr)
    # the loop back to the NAND's B input
    line(ax, [(136, yr), (136, yr - 12), (15, yr - 12), (15, yr - 2), (gx, yr - 2)])
    wire(ax, [(140, yr), (145, yr)], end=True)
    text(ax, 146, yr, "CLK_ROSC", size=5.5)
    text(ax, 146, yr - 2.6, "(CLOCK TREE)", size=4.5, weight="normal")

    # ---- (b) loss-of-clock path of the audio clock
    text(ax, 4, 80, "LOSS-OF-CLOCK DETECTION, AUDIO CLOCK (ONE OF THREE)", size=7)
    W, H = 15, 16
    yb = 50
    def ffs(x, typ, inst, net, y=yb):
        return ff(ax, x, y, typ, inst, net, w=W, h=H)
    d4 = ffs(22, "DFRTP_1", "_63473_", "DIV_AUDIO[4]")
    s0 = ffs(54, "DFRTP_1", "_63488_", "S_AUDIO[0]")
    s1 = ffs(80, "DFRTP_1", "_63489_", "S_AUDIO[1]")
    s2 = ffs(106, "DFRTP_1", "_63490_", "S_AUDIO[2]")
    yd = d4["D"][1]
    wire(ax, [(8, yd), d4["D"]], end=True)
    text(ax, 8, yd + 0.8, "DIVIDE-BY-32", size=4.5, va="bottom")
    text(ax, 8, yd - 0.8, "COUNTER", size=4.5, va="top")
    line(ax, [d4["Q"], s0["D"]])
    text(ax, 45, yd + 0.8, "F / 32", size=4.5, ha="center", va="bottom", weight="normal")
    line(ax, [s0["Q"], s1["D"]])
    line(ax, [s1["Q"], s2["D"]])
    dot(ax, 100, yd)
    pin(ax, 18, 54)
    text(ax, 16.4, 54, "CLK_24M576", size=5.5, ha="right")
    line(ax, [(18.85, 54), d4["CLK"]])
    # ring clock to the synchronisers
    text(ax, 46, 45.4, "CLK_ROSC", size=5, ha="center", va="bottom")
    line(ax, [(50, 44), (s2["CLK"][0] - 2.5, 44)])
    for p in (s0, s1, s2):
        xc = p["CLK"][0] - 2.5
        dot(ax, xc, 44)
        line(ax, [(xc, 44), (xc, p["CLK"][1]), p["CLK"]])
    text(ax, 46, 40.4, "RRST_N", size=5, ha="center", va="bottom")
    line(ax, [(50, 39), (s2["R"][0], 39), s2["R"]])
    for p in (s0, s1):
        dot(ax, p["R"][0], 39)
        line(ax, [(p["R"][0], 39), p["R"]])
    text(ax, 16, 39, "RST_N", size=5, ha="right")
    line(ax, [(17, 39), (d4["R"][0], 39), d4["R"]])

    # edge detector: XNOR of S_AUDIO[1] and S_AUDIO[2] (low on an edge)
    gy = 22
    xg = 30
    xo = xor_shape(ax, xg, gy)
    bubble(ax, xo + 0.55, gy)
    text(ax, xg + 4, gy - 5, "XNOR2_1", size=4.6, ha="center", va="top")
    text(ax, xg + 4, gy - 7.1, "_52066_", size=4.3, ha="center", va="top", weight="normal")
    line(ax, [(100, yd), (100, 35.5), (24, 35.5), (24, gy + 2), (xg + 0.9, gy + 2)])
    line(ax, [s2["Q"], (126, yd), (126, 32.5), (27, 32.5), (27, gy - 2), (xg + 0.9, gy - 2)])
    text(ax, 60, 36.1, "S_AUDIO[1]", size=4.5, va="bottom")
    text(ax, 60, 33.1, "S_AUDIO[2]", size=4.5, va="bottom")
    wire(ax, [(xo + 1.1, gy), (52, gy)], end=True)
    text(ax, 45, gy + 0.8, "EDGE_N", size=4.5, ha="center", va="bottom")
    box(ax, 52, 14, 81, 30)
    text(ax, 66.5, 26.5, "EDGE COUNTER", size=5.5, ha="center")
    text(ax, 66.5, 22.5, "N_AUDIO, 2 BIT, SATURATING;", size=4.5, ha="center", weight="normal")
    text(ax, 66.5, 20.0, "WINDOW WIN, 256 RING CYCLES", size=4.5, ha="center", weight="normal")
    text(ax, 66.5, 17.0, "(ADDERS AND MUXES NOT DRAWN)", size=4.5, ha="center", weight="normal")
    ok = ff(ax, 100, 10, "DFRTP_4", "_63481_", "OK_AUDIO", w=W, h=H)
    wire(ax, [(81, ok["D"][1]), ok["D"]], end=True)
    text(ax, 90.5, ok["D"][1] + 0.8, "N ≥ 2", size=4.5, ha="center", va="bottom")
    line(ax, [ok["Q"], (149.15, ok["Q"][1])])
    pin(ax, 150, ok["Q"][1])
    text(ax, 151.6, ok["Q"][1], "CLKMON_\nAUDIO_OK", size=5.5, linespacing=1.1)
    text(ax, 91, ok["CLK"][1], "CLK_ROSC", size=4.5, ha="right")
    line(ax, [(91.5, ok["CLK"][1]), ok["CLK"]])
    line(ax, [ok["R"], (ok["R"][0], 6.5), (91.5, 6.5)])
    text(ax, 91, 6.5, "RRST_N", size=4.5, ha="right")

    notes(ax, 4, 2.0, [
        "THE RING IS ONE NAND2_1 AND 24 DLYGATE4SD3_1, PLACED BY NAME SO SYNTHESIS KEEPS THE LOOP. "
        "RST_N LOW STOPS IT WITH RING[0] HIGH. FREQUENCY ABOUT 40 MHz, ESTIMATED FROM THE TYPICAL-CORNER "
        "TIMING LIBRARY, NOT MEASURED.",
        "THE RMII_REF_CLK AND CLK_50M_BOARD PATHS ARE THE SAME. CLKMON_ROSC_DIV IS THE WINDOW COUNTER'S MSB.",
        f"CELL TYPES AND INSTANCE NAMES FROM THE ROUTED NETLIST OF RUN {TAG.upper()}, WITHOUT THE "
        f"PREFIX {NL_RING[:-1]}. CLOCK-TREE AND HOLD-DELAY BUFFERS ADDED BY THE FLOW ARE NOT SHOWN."],
        width_chars=150, size=4.6)
    drawing_no(ax, 163.6, -9.5, "UATR24-F4")
    S.save(fig, f"{OUT}/filing_{TAG}_logic.png")


# ==========================================================================
# Figure 5: transistor level of nand2_1 and dlygate4sd3_1
# ==========================================================================

def fig5():
    fig, ax = S.page(178)

    # (a) nand2_1: two p in parallel, two n in series
    B = 110
    T, M = B + 50, B + 25
    text(ax, 4, T + 11, "NAND2_1 (RING_NAND): RING ENABLE AND INVERSION", size=7.5)
    text(ax, 4, T + 6.8, "Y = ¬(A · B)", size=6.5, weight="normal")
    rails(ax, T, B, 92)
    stub_pin(ax, M + 6, "A")
    stub_pin(ax, M - 6, "B")
    mosfet(ax, 44, T - 7, "p", "A", "X0", "1.00/0.15")
    mosfet(ax, 68, T - 7, "p", "B", "X1", "1.00/0.15")
    for c in (44, 68):
        line(ax, [(c, T - 2), (c, T)])
    line(ax, [(44, T - 12), (44, T - 14), (68, T - 14), (68, T - 12)])
    dot(ax, 56, T - 14)
    mosfet(ax, 56, B + 19, "n", "A", "X3", "0.65/0.15")
    mosfet(ax, 56, B + 7, "n", "B", "X2", "0.65/0.15")
    line(ax, [(56, T - 14), (56, B + 24)])
    line(ax, [(56, B + 14), (56, B + 12)])
    line(ax, [(56, B + 2), (56, B)])
    text(ax, 57, B + 13, "N1", size=5.5)
    dot(ax, 56, M)
    line(ax, [(56, M), (101.15, M)])
    pin(ax, 102, M)
    text(ax, 103.6, M, "Y", size=6.5)
    truth_table(ax, 128, M + 9, ["A", "B", "Y"],
                [["0", "0", "1"], ["0", "1", "1"], ["1", "0", "1"], ["1", "1", "0"]])

    # (b) dlygate4sd3_1: four inverters, the middle two with long channels
    B = 34
    T, M = B + 50, B + 25
    text(ax, 4, T + 11, "DLYGATE4SD3_1 (RING_DLY[0] … [23]): DELAY STAGE", size=7.5)
    text(ax, 4, T + 6.8, "X = A, DELAYED", size=6.5, weight="normal")
    rails(ax, T, B, 150)
    pin(ax, 10, M)
    text(ax, 8.4, M, "A", size=6.5, ha="right")
    cols = [(32, "X7", "X2", "0.42/0.15", "0.42/0.15", "N1"),
            (66, "X1", "X5", "0.42/0.50", "0.42/0.50", "N2"),
            (100, "X6", "X0", "0.42/0.50", "0.42/0.50", "N3"),
            (134, "X3", "X4", "1.00/0.15", "0.65/0.15", None)]
    xin = 10.85
    for c, pn, nn, ps, ns, node in cols:
        inverter(ax, c, T, B, M, pn, nn, ps, ns)
        line(ax, [(xin, M), (c - 7.5, M)])
        dot(ax, c - 7.5, M)
        if node:
            text(ax, c + 8, M + 0.8, node, size=6, ha="center", va="bottom")
        xin = c
    line(ax, [(134, M), (152.15, M)])
    pin(ax, 153, M)
    text(ax, 154.6, M, "X", size=6.5)

    notes(ax, 4, 22.5, [
        "TRANSISTOR CIRCUITS OF THE SKY130_FD_SC_HD CELLS NAND2_1 AND DLYGATE4SD3_1, FROM THE SPICE "
        "NETLISTS OF THE SKYWATER SKY130 PDK (APACHE-2.0); THE CELLS OF THE RING OSCILLATOR OF RUN "
        f"{TAG.upper()} (SEE THE LOGIC DIAGRAM).",
        "P-CHANNEL DEVICES: PFET_01V8_HVT, BODY TO VPWR. N-CHANNEL DEVICES: NFET_01V8, BODY TO VGND.",
        "Xn: DEVICE NAME IN THE PDK NETLIST. W/L IN µm. THE 0.50 µm CHANNELS OF THE SECOND AND THIRD "
        "INVERTERS SET THE DELAY.",
        "GATES ARE LABELLED WITH THEIR NET; NETS WITH THE SAME NAME ARE CONNECTED. "
        "N1, N2 AND N3 ARE INTERNAL NODES."], width_chars=150, size=5.0)
    drawing_no(ax, 163.6, 1.0, "UATR24-F5")
    S.save(fig, f"{OUT}/filing_{TAG}_schematic.png")


if __name__ == "__main__":
    os.makedirs(OUT, exist_ok=True)
    which = sys.argv[3:] or ["3", "4", "5"]
    if "3" in which:
        fig3()
    if "4" in which:
        fig4()
    if "5" in which:
        fig5()
