"""Filing figures 3-5 for the DTLST Gambar template (notes/filing.md).

  3  block diagram, datasheet style: blocks, clock domains, every chip pin
  4  gate-level logic of one tdm8_rx output bit, cells and instance names as
     in the routed netlist of the filed run
  5  transistor-level circuit of two of those cells (and2b_2, mux2_1), from
     the PDK's SPICE netlists of sky130_fd_sc_hd

Drawn by hand from the netlists (traced in notes/filing.md), not generated,
so they stay readable. Usage:

  python tb/filing_diagrams.py <outdir> <tag>
"""
import sys
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle, Polygon, Circle, FancyArrowPatch, Arc

OUT = sys.argv[1] if len(sys.argv) > 1 else "notes/figures"
TAG = sys.argv[2] if len(sys.argv) > 2 else "full14"

plt.rcParams.update({"font.family": "DejaVu Sans", "font.size": 9})
INK = "#000000"
BLOCK = "#f2f2f2"


def canvas(w, h, xmax, ymax):
    fig = plt.figure(figsize=(w, h))
    ax = fig.add_axes([0, 0, 1, 1])
    ax.set_xlim(0, xmax)
    ax.set_ylim(0, ymax)
    ax.set_aspect("equal")
    ax.axis("off")
    return fig, ax


def arrow(ax, pts, width=None, head=True, lw=1.1, color=INK, ls="-"):
    """Polyline through pts, arrowhead at the end, optional bus-width tick."""
    xs, ys = zip(*pts)
    if head and len(pts) >= 2:
        ax.plot(xs[:-1], ys[:-1], color=color, lw=lw, ls=ls, solid_capstyle="butt")
        ax.add_patch(FancyArrowPatch(pts[-2], pts[-1], arrowstyle="-|>",
                                     mutation_scale=9, lw=lw, color=color,
                                     shrinkA=0, shrinkB=0, ls=ls))
    else:
        ax.plot(xs, ys, color=color, lw=lw, ls=ls)
    if width:
        # slash and width label on the first segment, as on datasheets
        (x0, y0), (x1, y1) = pts[0], pts[1]
        mx, my = (x0 + x1) / 2, (y0 + y1) / 2
        if y0 == y1:
            ax.plot([mx - 0.4, mx + 0.4], [my - 0.6, my + 0.6], color=color, lw=lw)
            ax.text(mx, my + 0.8, str(width), ha="center", va="bottom", fontsize=7)
        else:
            ax.plot([mx - 0.6, mx + 0.6], [my - 0.4, my + 0.4], color=color, lw=lw)
            ax.text(mx + 0.8, my, str(width), ha="left", va="center", fontsize=7)


# --------------------------------------------------------------------------
# Figure 3: block diagram
# --------------------------------------------------------------------------

def block(ax, x0, y0, x1, y1, title, sub=None, fs=8.5):
    """Grey box; bold title and smaller description stacked, centred."""
    ax.add_patch(Rectangle((x0, y0), x1 - x0, y1 - y0, fc=BLOCK, ec=INK, lw=1.2, zorder=2))
    nt = title.count("\n") + 1
    ns = sub.count("\n") + 1 if sub else 0
    th, sh, gap = 1.75 * nt, 1.3 * ns, (0.6 if sub else 0)
    top = (y0 + y1) / 2 + (th + gap + sh) / 2
    cx = (x0 + x1) / 2
    ax.text(cx, top, title, ha="center", va="top", fontsize=fs, weight="bold",
            zorder=3, linespacing=1.05)
    if sub:
        ax.text(cx, top - th - gap, sub, ha="center", va="top", fontsize=6.5,
                zorder=3, linespacing=1.15)


def pin(ax, side, pos, name, chip, direction):
    """A chip pin: small square on the outline, its name outside.
    direction 'in' or 'out' only sets the arrow drawn just inside the pin."""
    x0, y0, x1, y1 = chip
    s = 0.9
    if side == "L":
        x, y = x0, pos
        ax.text(x - 1.6, y, name, ha="right", va="center", fontsize=7.5)
    elif side == "R":
        x, y = x1, pos
        ax.text(x + 1.6, y, name, ha="left", va="center", fontsize=7.5)
    elif side == "T":
        x, y = pos, y1
        ax.text(x, y + 1.6, name, ha="center", va="bottom", fontsize=7.5, rotation=90)
    else:
        x, y = pos, y0
        ax.text(x, y - 1.6, name, ha="center", va="top", fontsize=7.5, rotation=90)
    ax.add_patch(Rectangle((x - s / 2, y - s / 2), s, s, fc="white", ec=INK, lw=1, zorder=4))
    return x, y


def fig3():
    fig, ax = canvas(16, 11.2, 160, 112)
    chip = (20, 16, 140, 98)
    x0, y0, x1, y1 = chip

    # clock domains, light tints behind the blocks
    aud = Polygon([(22, 44), (85, 44), (85, 96), (22, 96)], closed=True,
                  fc="#e3eefa", ec="#4a78b0", lw=1, ls="--", zorder=1)
    eth = Polygon([(85, 96), (138, 96), (138, 18), (64, 18), (64, 42), (85, 42)],
                  closed=True, fc="#fbeadb", ec="#c0752e", lw=1, ls="--", zorder=1)
    brd = Polygon([(22, 18), (61, 18), (61, 41), (22, 41)], closed=True,
                  fc="#e6f2e3", ec="#4f9446", lw=1, ls="--", zorder=1)
    for p in (aud, eth, brd):
        ax.add_patch(p)
    ax.text(23, 94.6, "AUDIO CLOCK DOMAIN, 24.576 MHz (clk_24m576)",
            fontsize=7.5, color="#2c5a91", va="top", weight="bold")
    ax.text(137, 94.6, "ETHERNET CLOCK DOMAIN, 50 MHz (rmii_ref_clk)",
            fontsize=7.5, color="#9a5414", va="top", ha="right", weight="bold")
    ax.text(23, 40.2, "BOARD CLOCK DOMAIN, 50 MHz (clk_50m_board)",
            fontsize=7.5, color="#3b7a33", va="top", weight="bold")

    ax.add_patch(Rectangle((x0, y0), x1 - x0, y1 - y0, fc="none", ec=INK, lw=2.2, zorder=5))
    ax.text(x0 + 1, y1 + 0.8, "top_system", fontsize=10, weight="bold", va="bottom")

    # ---- audio path
    block(ax, 26, 82, 42, 90, "TDM8 MASTER", "LRCLK generator\n1 frame per 256 BCLK")
    rx = {"A": 70, "B": 61, "C": 52}
    for k, yc in rx.items():
        block(ax, 26, yc - 3.5, 42, yc + 3.5, f"TDM8 RX {k}", "264-bit shift reg.\n192-bit latch, 8 ch")
    block(ax, 48, 58, 60, 73, "TDM16\nMERGE", "A + B\n16 ch × 24 bit")
    block(ax, 48, 48.5, 60, 55.5, "TDM16\nMERGE C", "8 ch × 24 bit")
    block(ax, 65, 52, 79, 73, "PACKET\nFORMATTER", "24 ch × 24 bit\n→ 602-byte\nUDP payload\n+ status bytes")
    # FIFO straddles the domain boundary
    ax.add_patch(Rectangle((80.5, 55), 9, 15, fc="white", ec=INK, lw=1.2, zorder=2))
    for ya, yb in ((55, 57.2), (69.4, 70)):
        ax.plot([85, 85], [ya, yb], color=INK, lw=0.8, ls=":", zorder=3)
    ax.text(85, 66.4, "ASYNC\nFIFO", ha="center", va="center", fontsize=8, weight="bold", zorder=3)
    ax.text(85, 61.0, "1024 × 8\nGray-code\npointers,\n2-FF sync", ha="center",
            va="center", fontsize=6, zorder=3, linespacing=1.1)
    ax.text(82.7, 55.6, "wr", fontsize=6, ha="center", va="bottom", zorder=3)
    ax.text(87.3, 55.6, "rd", fontsize=6, ha="center", va="bottom", zorder=3)

    # LRCLK distribution
    ax.plot([34, 34, 24.5, 24.5], [82, 78.5, 78.5, 49], color=INK, lw=1)
    for yc in rx.values():
        arrow(ax, [(24.5, yc), (26, yc)])
    ax.text(24.8, 79.2, "lrclk", fontsize=6.5, va="bottom")
    for yc in (rx["A"], rx["B"]):
        arrow(ax, [(42, yc), (48, yc)], width=192)
    arrow(ax, [(42, rx["C"]), (48, rx["C"])], width=192)
    arrow(ax, [(60, 65.5), (65, 65.5)], width=384)
    arrow(ax, [(60, 52), (62.5, 52), (62.5, 56), (65, 56)], width=192)
    arrow(ax, [(79, 63), (80.5, 63)])
    ax.text(79.8, 64, "8", fontsize=7, ha="center", va="bottom")

    # ---- Ethernet transmit
    block(ax, 94, 63, 108, 75, "UDP TX", "Ethernet / IPv4 /\nUDP headers")
    block(ax, 94, 47, 108, 57, "ARP\nRESPONDER", "ARP replies,\nlearns host MAC")
    block(ax, 112, 50, 119, 75, "TX\nARB.", None, fs=7.5)
    block(ax, 123, 66, 135, 75, "RMII TX", "preamble,\nCRC-32 FCS")
    block(ax, 123, 46, 135, 56, "RMII RX", "CRC-32 check")
    block(ax, 94, 33, 108, 42, "UDP RX", "control packets:\nADC gain, flags")
    block(ax, 123, 82, 135, 88, "MDIO", "held idle", fs=7.5)
    arrow(ax, [(89.5, 66), (94, 66)])
    ax.text(91.7, 66.6, "8", fontsize=7, ha="center", va="bottom")
    arrow(ax, [(108, 69), (112, 69)], width=8)
    arrow(ax, [(108, 52), (112, 52)], width=8)
    arrow(ax, [(119, 70.5), (123, 70.5)], width=8)
    # receive side
    ax.plot([129, 129, 101], [46, 44.5, 44.5], color=INK, lw=1.1)
    ax.plot([128.4, 129.6], [45.0, 45.6], color=INK, lw=1.1)
    ax.text(129.8, 45.1, "8", fontsize=7, va="center")
    arrow(ax, [(101, 44.5), (101, 47)])
    arrow(ax, [(101, 44.5), (101, 42)])
    ax.add_patch(Circle((101, 44.5), 0.35, color=INK, zorder=3))
    ax.text(112, 45.1, "received frames", fontsize=6.5, va="bottom")

    # ---- ADC configuration
    block(ax, 66, 31, 84, 40, "ADAU1978\nSEQUENCER 1", "boot and gain, ADCs 1-4")
    block(ax, 66, 21, 84, 28, "I2C MASTER 1", "open-drain, split I/O")
    block(ax, 112, 31, 130, 40, "ADAU1978\nSEQUENCER 2", "boot, ADCs 5-6")
    block(ax, 112, 21, 130, 28, "I2C MASTER 2", "open-drain, split I/O")
    arrow(ax, [(94, 37.5), (84, 37.5)])
    ax.text(89, 38.1, "gain cmd", fontsize=6.5, ha="center", va="bottom")
    arrow(ax, [(75, 31), (75, 28)])
    arrow(ax, [(121, 31), (121, 28)])

    # ---- board clock: reset, power, status
    block(ax, 26, 24, 58, 37, "RESET, POWER SEQUENCING\nAND STATUS",
          "reset synchronisers for all three domains (→ all blocks)\nPHY and ADC boot-reset delays\n+15 V / +48 V enable sequencing, LEDs\nstatus bytes (→ packet formatter)")

    # ---- pins
    def wire_in(p, q):
        arrow(ax, [p, q])

    px, py = pin(ax, "L", 86, "CLK_24M576", chip, "in")
    wire_in((px, py), (26, py))
    ax.plot([23, 23], [86, 96.5], color=INK, lw=1.1)
    ax.add_patch(Circle((23, 86), 0.35, color=INK, zorder=3))
    ax.plot([23, 50, 50], [96.5, 96.5, 97.5], color=INK, lw=1.1)
    pin(ax, "T", 50, "BCLK_OUT", chip, "out")
    arrow(ax, [(50, 96.5), (50, 98)])
    pin(ax, "T", 34, "LRCLK_OUT", chip, "out")
    arrow(ax, [(34, 90), (34, 98)])
    for k, yc in rx.items():
        px, py = pin(ax, "L", yc + (1.5 if True else 0), f"SDATA_IN_{k}", chip, "in")
        wire_in((px, py), (26, py))
    px, py = pin(ax, "L", 34, "RST_N", chip, "in")
    wire_in((px, py), (26, py))
    px, py = pin(ax, "L", 28, "CLK_50M_BOARD", chip, "in")
    wire_in((px, py), (26, py))

    # right side: Ethernet
    px, py = pin(ax, "R", 92, "RMII_REF_CLK", chip, "in")
    arrow(ax, [(px, py), (136, py)])
    ax.text(135.6, py, "rmii_ref_clk", fontsize=6.5, ha="right", va="center")
    for y, n in ((86.5, "ETH_MDC"), (84.5, "ETH_MDIO_O"), (82.5, "ETH_MDIO_OE")):
        pin(ax, "R", y, n, chip, "out")
        arrow(ax, [(135, y), (140, y)])
    pin(ax, "R", 80.5, "ETH_MDIO_I", chip, "in")
    ax.plot([140, 136.5], [80.5, 80.5], color=INK, lw=1.1)
    ax.text(136.2, 80.5, "n.c.", fontsize=6, ha="right", va="center")
    for y, n in ((73, "RMII_TX_EN"), (70, "RMII_TXD[1:0]")):
        pin(ax, "R", y, n, chip, "out")
        arrow(ax, [(135, y), (140, y)])
    for y, n in ((54, "RMII_CRS_DV"), (49, "RMII_RXD[1:0]")):
        pin(ax, "R", y, n, chip, "in")
        arrow(ax, [(140, y), (135, y)])

    # bottom: status outputs and the two I2C buses
    outs = ["ADC_RST_N", "PHY_RST_N", "EN_15V", "EN_48V", "TEST_LED",
            "DEBUG_LED_RX", "DEBUG_LED_TX", "BUFFER_STATE"]
    for i, n in enumerate(outs):
        x = 28 + i * 3.6
        pin(ax, "B", x, n, chip, "out")
        arrow(ax, [(x, 24), (x, 16)])
    for xs, bus in ((67.5, "I2C"), (113.5, "I2C2")):
        names = [("SCL_I", "in"), ("SCL_O", "out"), ("SCL_OE", "out"),
                 ("SDA_I", "in"), ("SDA_O", "out"), ("SDA_OE", "out")]
        for i, (n, d) in enumerate(names):
            x = xs + i * 3
            pin(ax, "B", x, f"{bus}_{n}", chip, d)
            if d == "in":
                arrow(ax, [(x, 16), (x, 21)])
            else:
                arrow(ax, [(x, 21), (x, 16)])

    ax.text(80, 2.2, f"Figure 3. Block diagram of top_system (run {TAG}). Bus widths in bits. "
            "Dashed outlines: clock domains. The audio stream crosses from the audio to the "
            "Ethernet domain through the asynchronous FIFO; status bits cross through 2-flip-flop synchronisers.", ha="center", fontsize=8, style="italic")
    fig.savefig(f"{OUT}/filing_{TAG}_block.png", dpi=200, facecolor="white")
    plt.close(fig)


# --------------------------------------------------------------------------
# Figure 4: gate level, one tdm8_rx output bit (u_rx_a, ch_data_out[0])
# --------------------------------------------------------------------------

def dff(ax, x, y, typ, inst, note, reset=True, w=11, h=13):
    """Flip-flop box, lower-left (x, y). Returns pin positions."""
    ax.add_patch(Rectangle((x, y), w, h, fc="white", ec=INK, lw=1.3, zorder=2))
    ax.add_patch(Polygon([(x, y + 2.2), (x + 1.4, y + 3.2), (x, y + 4.2)], closed=True,
                         fill=False, ec=INK, lw=1, zorder=3))
    ax.text(x + 0.5, y + h - 2.5, "D", fontsize=7, va="center")
    ax.text(x + w - 0.5, y + h - 2.5, "Q", fontsize=7, va="center", ha="right")
    ax.text(x + 1.8, y + 3.2, "CLK", fontsize=6, va="center")
    ax.text(x + w / 2, y + h / 2 + 0.6, typ, fontsize=7.5, ha="center", va="center", weight="bold")
    ax.text(x + w / 2, y + h / 2 - 1.4, inst, fontsize=6.5, ha="center", va="center")
    ax.text(x + w / 2, y + h + 0.6, note, fontsize=7, ha="center", va="bottom", style="italic")
    pins = {"D": (x, y + h - 2.5), "Q": (x + w, y + h - 2.5), "CLK": (x, y + 3.2)}
    if reset:
        ax.text(x + w / 2, y + 1.6, "RESET_B", fontsize=5.5, ha="center", va="center")
        ax.add_patch(Circle((x + w / 2, y - 0.45), 0.45, fc="white", ec=INK, lw=1, zorder=3))
        pins["R"] = (x + w / 2, y - 0.9)
    return pins


def stub(ax, p, dx, dy, label, ha):
    q = (p[0] + dx, p[1] + dy)
    ax.plot([p[0], q[0]], [p[1], q[1]], color=INK, lw=1)
    off = {"right": (-0.4, 0), "left": (0.4, 0), "center": (0, -0.4)}[ha]
    ax.text(q[0] + off[0], q[1] + off[1], label, fontsize=6.5, ha=ha,
            va="center" if ha != "center" else "top", color="#333333")


def clk_stub(ax, pins):
    stub(ax, pins["CLK"], -2.2, 0, "BCLK", "right")
    if "R" in pins:
        stub(ax, pins["R"], 0, -1.8, "rst_a", "center")


def wire(ax, pts, dot_at=None):
    xs, ys = zip(*pts)
    ax.plot(xs, ys, color=INK, lw=1.1, zorder=1)
    for d in dot_at or []:
        ax.add_patch(Circle(d, 0.4, color=INK, zorder=3))


def chip_pin(ax, x, y, name):
    ax.add_patch(Rectangle((x - 0.6, y - 0.6), 1.2, 1.2, fc="white", ec=INK, lw=1, zorder=3))
    ax.text(x, y + 1.2, name, fontsize=7.5, ha="center", va="bottom", weight="bold")


def fig4():
    fig, ax = canvas(16, 7.8, 160, 78)
    # ---- data row
    y1 = 46
    chip_pin(ax, 5, y1 + 10.5, "SDATA_IN_A")
    f0 = dff(ax, 14, y1, "dfxtp_2", "_54039_", "sdata_f (falling edge)", reset=False)
    wire(ax, [(5.6, y1 + 10.5), f0["D"]])
    # BCLK inverter for the falling-edge sampler
    ix, iy = 7.5, f0["CLK"][1]
    ax.add_patch(Polygon([(ix, iy - 1.6), (ix, iy + 1.6), (ix + 3, iy)], closed=True,
                         fc="white", ec=INK, lw=1.2, zorder=2))
    ax.add_patch(Circle((ix + 3.45, iy), 0.45, fc="white", ec=INK, lw=1, zorder=3))
    ax.text(ix + 1.4, iy - 2.3, "inv_2\n_53047__9", fontsize=6, ha="center", va="top")
    wire(ax, [(ix + 3.9, iy), f0["CLK"]])
    stub(ax, (ix, iy), -2, 0, "BCLK", "right")

    xs = {"0": 32, "1": 48, "6": 74, "7": 90}
    inst = {"0": "_53752_", "1": "_53753_", "6": "_53758_", "7": "_53759_"}
    sr = {}
    for k, x in xs.items():
        sr[k] = dff(ax, x, y1, "dfrtp_1", inst[k], f"shift_reg[{k}]")
        clk_stub(ax, sr[k])
    wire(ax, [f0["Q"], sr["0"]["D"]])
    wire(ax, [sr["0"]["Q"], sr["1"]["D"]])
    wire(ax, [sr["1"]["Q"], (62, sr["1"]["Q"][1])])
    ax.text(66.5, sr["1"]["Q"][1], "· · ·", fontsize=12, ha="center", va="center")
    ax.text(66.5, sr["1"]["Q"][1] - 2.6, "shift_reg[2..5]", fontsize=6.5, ha="center", style="italic")
    wire(ax, [(71, sr["6"]["D"][1]), sr["6"]["D"]])
    wire(ax, [sr["6"]["Q"], sr["7"]["D"]])
    # shift_reg[7] continues the chain and feeds the capture mux
    q7 = sr["7"]["Q"]
    jx = 104
    wire(ax, [q7, (jx, q7[1]), (jx, 70), (110, 70)], dot_at=[(jx, q7[1])])
    ax.add_patch(FancyArrowPatch((110, 70), (113, 70), arrowstyle="-|>", mutation_scale=9, lw=1.1, color=INK))
    ax.text(113.6, 70, "shift_reg[8] … [263]\n(256 further dfrtp_1)", fontsize=6.5, va="center")

    # capture mux
    mx, my0, my1 = 110, 44, 58
    ax.add_patch(Polygon([(mx, my0), (mx, my1), (mx + 6, my1 - 2.5), (mx + 6, my0 + 2.5)],
                         closed=True, fc="white", ec=INK, lw=1.3, zorder=2))
    a0, a1 = (mx, 55), (mx, 49)
    ax.text(mx + 0.6, a0[1], "A0", fontsize=6, va="center")
    ax.text(mx + 0.6, a1[1], "A1", fontsize=6, va="center")
    ax.text(mx + 3, my0 + 2.4, "S", fontsize=6, ha="center", va="center")
    ax.text(mx + 3, my1 + 0.4, "mux2_1\n_28355_", fontsize=6.5, ha="center", va="bottom")
    mxo = (mx + 6, 51)
    wire(ax, [q7, (jx, q7[1]), (jx, a1[1]), a1])
    # output flip-flop
    fo = dff(ax, 122, mxo[1] - 10.5, "dfrtp_4", "_54303_", "ch_data_out[0]")
    clk_stub(ax, fo)
    wire(ax, [mxo, fo["D"]])
    qo = fo["Q"]
    wire(ax, [qo, (141, qo[1])], dot_at=[(136, qo[1])])
    ax.add_patch(FancyArrowPatch((141, qo[1]), (144, qo[1]), arrowstyle="-|>", mutation_scale=9, lw=1.1, color=INK))
    ax.text(144.6, qo[1], "to TDM16\nMERGE", fontsize=7, va="center")
    # hold path: Q back to A0
    wire(ax, [(136, qo[1]), (136, 64), (107, 64), (107, a0[1]), a0])
    ax.text(121, 64.6, "hold: keep the old value between frames", fontsize=6.5, ha="center",
            va="bottom", style="italic")

    # ---- LRCLK edge detector row
    y2 = 14
    ax.text(20.4, y2 + 10.5, "lrclk\n(from TDM8 MASTER)", fontsize=7, va="center", ha="right")
    d1 = dff(ax, 30, y2, "dfrtp_1", "_54968_", "lrclk_d1")
    d2 = dff(ax, 50, y2, "dfrtp_1", "_54970_", "lrclk_d2")
    for p in (d1, d2):
        clk_stub(ax, p)
    wire(ax, [(21, y2 + 10.5), d1["D"]])
    wire(ax, [d1["Q"], d2["D"]], dot_at=[(45, d1["Q"][1])])
    # and2b: X = B & ~A_N = d1 & ~d2
    gx, gy = 72, y2 + 6.5
    r = 3.5
    import numpy as np
    th = np.linspace(-np.pi / 2, np.pi / 2, 40)
    pts = [(gx, gy - r), (gx + 2.5, gy - r)] + [(gx + 2.5 + r * np.cos(t), gy + r * np.sin(t)) for t in th[1:]] + [(gx, gy + r)]
    ax.add_patch(Polygon(pts, closed=True, fc="white", ec=INK, lw=1.3, zorder=2))
    ax.add_patch(Circle((gx - 0.45, gy - 1.6), 0.45, fc="white", ec=INK, lw=1, zorder=3))
    ax.text(gx + 0.3, gy + 1.6, "B", fontsize=6, va="center")
    ax.text(gx + 0.5, gy - 1.6, "A_N", fontsize=5.5, va="center")
    ax.text(gx + 3, gy - r - 0.6, "and2b_2\n_27043_", fontsize=6.5, ha="center", va="top")
    wire(ax, [(45, d1["Q"][1]), (45, 30), (68, 30), (68, gy + 1.6), (gx, gy + 1.6)])
    wire(ax, [d2["Q"], (66, d2["Q"][1]), (66, gy - 1.6), (gx - 0.9, gy - 1.6)])
    go = (gx + 2.5 + r, gy)
    wire(ax, [go, (113, gy), (113, my0 + 1.25)], dot_at=[(113, 38)])
    ax.text(114, 30, "capture strobe: high for one BCLK\nafter each rising LRCLK edge\n"
            "(shared with the other capture\nmuxes; fan-out 1 153)",
            fontsize=6.5, va="center", style="italic")
    ax.plot([113, 116], [38, 38], color=INK, lw=1.1)
    ax.text(116.4, 38, "…", fontsize=8, va="center")

    ax.text(80, 4.2, "BCLK = clk_24m576 (clock tree);  rst_a = audio-domain reset from the reset synchroniser.  "
            "Cells and instance names as in the routed netlist of run " + TAG +
            "; clock-tree, hold-delay and fan-out buffers inserted by the flow are not drawn.",
            ha="center", fontsize=7, color="#333333")
    ax.text(80, 1.2, f"Figure 4. Gate-level logic of one output bit of TDM8 RX A (ch_data_out[0]): "
            "serial input sampler, 264-bit shift register, frame capture with hold, and the LRCLK edge detector. "
            "SKY130 sky130_fd_sc_hd cells.", ha="center", fontsize=8, style="italic")
    fig.savefig(f"{OUT}/filing_{TAG}_logic.png", dpi=200, facecolor="white")
    plt.close(fig)


# --------------------------------------------------------------------------
# Figure 5: transistor level of and2b_2 _27043_ and mux2_1 _28355_
# (sky130_fd_sc_hd SPICE netlists in the PDK; W/L in um)
# --------------------------------------------------------------------------

def mos(ax, x, yc, kind, gate, name, wl):
    """Transistor, channel vertical at x, terminals at (x, yc +/- 2.5)."""
    ax.plot([x, x], [yc - 1.4, yc + 1.4], color=INK, lw=2.2, solid_capstyle="butt")
    ax.plot([x, x], [yc + 1.4, yc + 2.5], color=INK, lw=1.1)
    ax.plot([x, x], [yc - 1.4, yc - 2.5], color=INK, lw=1.1)
    gx = x - 0.75
    ax.plot([gx, gx], [yc - 1.2, yc + 1.2], color=INK, lw=1.3)
    if kind == "p":
        ax.add_patch(Circle((gx - 0.45, yc), 0.45, fc="white", ec=INK, lw=1, zorder=3))
        ax.plot([gx - 0.9, x - 3], [yc, yc], color=INK, lw=1.1)
    else:
        ax.plot([gx, x - 3], [yc, yc], color=INK, lw=1.1)
    ax.text(x - 3.2, yc, gate, fontsize=7, ha="right", va="center", weight="bold")
    ax.text(x + 0.6, yc + 0.7, name, fontsize=5.8, ha="left", va="center")
    ax.text(x + 0.6, yc - 0.7, wl, fontsize=5.3, ha="left", va="center", color="#444444")
    return (x, yc + 2.5), (x, yc - 2.5)


def w(ax, *pts):
    xs, ys = zip(*pts)
    ax.plot(xs, ys, color=INK, lw=1.1)


def node(ax, p, label, dx=4, bold=False):
    ax.add_patch(Circle(p, 0.35, color=INK, zorder=3))
    q = (p[0] + dx, p[1])
    w(ax, p, q)
    ax.text(q[0] + 0.4, q[1], label, fontsize=7.5 if bold else 7, va="center",
            weight="bold" if bold else "normal", style="normal" if bold else "italic")


VT, VB = 60, 12   # VPWR and VGND rails
PW = "p"
WLs = {"42": "0.42/0.15", "65": "0.65/0.15", "100": "1.00/0.15"}


def inverter(ax, x, gate, out, pn, nn, pw="42", nw="42", out_dx=4, bold=False):
    mos(ax, x, 55, "p", gate, pn, WLs[pw])
    mos(ax, x, 17, "n", gate, nn, WLs[nw])
    w(ax, (x, 57.5), (x, VT))
    w(ax, (x, 14.5), (x, VB))
    w(ax, (x, 52.5), (x, 19.5))
    node(ax, (x, 36), out, dx=out_dx, bold=bold)


def fig5():
    fig, ax = canvas(16, 7.6, 160, 76)
    for x0, x1 in ((5, 68), (72, 134)):
        w(ax, (x0, VT), (x1, VT))
        w(ax, (x0, VB), (x1, VB))
        ax.text(x0, VT + 0.8, "VPWR", fontsize=7, va="bottom", weight="bold")
        ax.text(x0, VB - 0.8, "VGND", fontsize=7, va="top", weight="bold")

    # (a) and2b_2: inverter on A_N, NAND2, output inverter (two fingers)
    inverter(ax, 13, "A_N", "A'", "X6", "X7")
    for x, g, n in ((25, "A'", "X0"), (37, "B", "X5")):
        mos(ax, x, 55, "p", g, n, WLs["42"])
        w(ax, (x, 57.5), (x, VT))
    w(ax, (25, 52.5), (25, 50), (37, 50), (37, 52.5))
    mos(ax, 31, 23, "n", "A'", "X1", WLs["42"])
    mos(ax, 31, 17, "n", "B", "X8", WLs["42"])
    w(ax, (31, 50), (31, 25.5))
    w(ax, (31, 20.5), (31, 19.5))
    w(ax, (31, 14.5), (31, VB))
    node(ax, (31, 38), "N1", dx=3)
    for x, pn, nn in ((49, "X2", "X3"), (61, "X4", "X9")):
        mos(ax, x, 55, "p", "N1", pn, WLs["100"])
        mos(ax, x, 17, "n", "N1", nn, WLs["65"])
        w(ax, (x, 57.5), (x, VT))
        w(ax, (x, 14.5), (x, VB))
    w(ax, (49, 52.5), (49, 50), (61, 50), (61, 52.5))
    w(ax, (49, 19.5), (49, 22), (61, 22), (61, 19.5))
    w(ax, (55, 50), (55, 22))
    node(ax, (55, 36), "X", dx=10, bold=True)
    ax.text(36.5, 69, "(a) and2b_2  _27043_  (LRCLK edge detector)", fontsize=9,
            ha="center", weight="bold")
    ax.text(36.5, 65.5, "X = B · ¬A_N;   A_N = lrclk_d2,  B = lrclk_d1", fontsize=7.5, ha="center")

    # (b) mux2_1: inverter on S, AOI-type 2:1 selector, output inverter
    inverter(ax, 81, "S", "S'", "X3", "X10")
    for x, gt, nt, gb, nb in ((95, "S", "X0", "A0", "X6"), (107, "S'", "X2", "A1", "X4")):
        mos(ax, x, 55, "p", gt, nt, WLs["42"])
        mos(ax, x, 48, "p", gb, nb, WLs["42"])
        w(ax, (x, 57.5), (x, VT))
        w(ax, (x, 52.5), (x, 50.5))
    for x, gt, nt, gb, nb in ((95, "A0", "X1", "S'", "X11"), (107, "A1", "X5", "S", "X9")):
        mos(ax, x, 24, "n", gt, nt, WLs["42"])
        mos(ax, x, 17, "n", gb, nb, WLs["42"])
        w(ax, (x, 21.5), (x, 19.5))
        w(ax, (x, 14.5), (x, VB))
    w(ax, (95, 45.5), (95, 43), (107, 43), (107, 45.5))
    w(ax, (95, 26.5), (95, 29), (107, 29), (107, 26.5))
    w(ax, (101, 43), (101, 29))
    node(ax, (101, 36), "Y", dx=3)
    inverter(ax, 125, "Y", "X", "X8", "X7", pw="100", nw="65", out_dx=5, bold=True)
    ax.text(103, 69, "(b) mux2_1  _28355_  (capture mux)", fontsize=9, ha="center", weight="bold")
    ax.text(103, 65.5, "Y = ¬(S ? A1 : A0),  X = ¬Y;   S = capture strobe,  A1 = shift_reg[7],  A0 = ch_data_out[0]",
            fontsize=7.5, ha="center")

    ax.text(139, 52, "Symbols", fontsize=7.5, weight="bold")
    ax.text(139, 49.5, "gate with bubble: p-channel\n  sky130_fd_pr__pfet_01v8_hvt,\n  body to VPWR\n"
            "gate without: n-channel\n  sky130_fd_pr__nfet_01v8,\n  body to VGND\n\n"
            "Xn: device name in the\n  PDK SPICE netlist\nW/L in µm\n"
            "A', S', N1, Y: internal\n  nodes of the cell",
            fontsize=6.5, va="top", linespacing=1.25)

    ax.text(80, 4.5, "Transistor circuits of two cells of Figure 4, from the sky130_fd_sc_hd SPICE netlists of the "
            "SkyWater SKY130 PDK (Apache-2.0); instance names as in the routed netlist of run " + TAG + ".",
            ha="center", fontsize=7, color="#333333")
    ax.text(80, 1.4, "Figure 5. Circuit-level schematic of the frame-capture select path of TDM8 RX A: "
            "(a) LRCLK edge detector, (b) capture multiplexer.", ha="center", fontsize=8, style="italic")
    fig.savefig(f"{OUT}/filing_{TAG}_schematic.png", dpi=200, facecolor="white")
    plt.close(fig)


if __name__ == "__main__":
    fig3()
    fig4()
    fig5()
