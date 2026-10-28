#!/usr/bin/env python3
"""Annotated floorplan: every placed cell, coloured by the RTL block it belongs to.

For the DTLST filing, WORKFLOW.md plot 4. See notes/filing.md.

The flow flattens the design, so the placer interleaves blocks freely and there
is no block rectangle to draw. What survives flattening is the hierarchical
NAME of registered nets: a flop that drives `u_fifo.rbin[0]` is a FIFO flop.
So the attribution is:

  1. seed   a cell whose output drives a net named `u_<block>.*` is in <block>;
            a block's OUTPUT registers instead carry the top-level net name
            from the port map (`fmt_data` is tdm16_merge's output), so those
            names are mapped by NET_OWNER below; and the top level's own
            registers come out of GHDL as anonymous `nNNN`, so those are glue
  2. spread an unassigned cell takes the majority block of the cells its output
            drives, then (if still none) of the cells that drive its inputs;
            repeated until nothing changes
  3. rest   whatever is still unassigned is top-level glue (synchronisers,
            arbiter, status registers) and is drawn as such

Physical-only cells (tap, fill, decap, antenna diodes) are not logic and are
left out. Clock-tree and timing-repair buffers are assigned like any other cell
by step 2, which places them with the block they serve.

Usage: python3 tb/floorplan_blocks.py <final.def> <out.png> [title]
Needs matplotlib (notes/environment.md: ~/tools/wave-venv).
"""

import collections
import re
import sys

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402

DEF, OUT = sys.argv[1], sys.argv[2]
TITLE = sys.argv[3] if len(sys.argv) > 3 else ""

# What each instance is, for the legend. Instance names are from top_system.vhd.
BLOCKS = [
    ("u_fifo", "async_fifo, 1024 x 8 CDC FIFO"),
    ("u_fmt", "packet_formatter"),
    ("u_rx_a", "tdm8_rx A, channels 1-8"),
    ("u_rx_b", "tdm8_rx B, channels 9-16"),
    ("u_rx_c", "tdm8_rx C, channels 17-24"),
    ("u_merge", "tdm16_merge, lines A and B"),
    ("u_merge_c", "tdm16_merge, line C"),
    ("u_master", "tdm8_master, LRCLK"),
    ("u_udp", "udp_tx_core"),
    ("u_udp_rx", "udp_rx_core"),
    ("u_arp", "arp_responder"),
    ("u_rmii", "rmii_tx + crc32"),
    ("u_rmii_rx", "rmii_rx + crc32"),
    ("u_i2c_master", "i2c_master"),
    ("u_adau_sequencer", "adau1978_sequencer, I2C bus 1"),
    ("u_i2c_master_2", "i2c_master, bus 2"),
    ("u_adau_sequencer_2", "adau1978_sequencer, bus 2"),
]
GLUE = "top-level glue: synchronisers, arbiter, status, LEDs"
# One distinguishable hue per block plus a neutral for glue
COLOURS = ["#e6194b", "#3cb44b", "#ffe119", "#f58231", "#911eb4", "#46f0f0",
           "#f032e6", "#bcf60c", "#4363d8", "#fabebe", "#008080", "#e6beff",
           "#9a6324", "#fffac8", "#800000", "#aaffc3", "#000075"]
GLUE_COLOUR = "#808080"

# Top-level net -> the instance that drives it, from the port maps in
# legacy/rtl/top_system.vhd (patched). Nets not listed and not `u_*` or `nNNN`
# are left to step 2.
NET_OWNER = {
    "fmt_data": "u_merge", "fmt_valid": "u_merge",
    "ch_data_a_int": "u_rx_a", "ch_data_b_int": "u_rx_b", "ch_data_c_int": "u_rx_c",
    "merge_c_out": "u_merge_c",
    "b2_ena": "u_adau_sequencer_2", "b2_addr": "u_adau_sequencer_2",
    "b2_reg_addr": "u_adau_sequencer_2", "b2_data_wr": "u_adau_sequencer_2",
    "b2_rd_mode": "u_adau_sequencer_2", "b2_probe": "u_adau_sequencer_2",
    "b2_busy": "u_i2c_master_2", "b2_ack_err": "u_i2c_master_2", "b2_nack": "u_i2c_master_2",
    "b2_data_rd": "u_i2c_master_2", "b2_scl_o": "u_i2c_master_2", "b2_sda_o": "u_i2c_master_2",
    "b2_scl_meta": None, "b2_scl_sync": None, "b2_sda_meta": None, "b2_sda_sync": None,
    "lrclk_out": "u_master",
    "fifo_wr_data_int": "u_fmt", "fifo_wr_en_int": "u_fmt", "packet_ready_int": "u_fmt",
    "fifo_rd_data_int": "u_fifo", "fifo_rd_en_int": "u_udp",
    "rx_data_int": "u_rmii_rx", "rx_valid_int": "u_rmii_rx", "rx_end_int": "u_rmii_rx",
    "tx_ready_int": "u_rmii", "rmii_tx_en": "u_rmii", "rmii_txd": "u_rmii",
    "arp_tx_data_int": "u_arp", "arp_tx_req_int": "u_arp", "arp_learn_val": "u_arp",
    "i2c_data_rd_int": "u_i2c_master", "i2c_busy_int": "u_i2c_master",
    "i2c_ack_err_int": "u_i2c_master", "i2c_stuck_int": "u_i2c_master",
    "i2c_st_done": "u_i2c_master", "i2c_scl_stuck": "u_i2c_master",
    "i2c_sda_stuck": "u_i2c_master", "i2c_scl_drv_ok": "u_i2c_master",
    "i2c_sda_drv_ok": "u_i2c_master", "i2c_recovered": "u_i2c_master",
    "m_scl_o": "u_i2c_master", "m_sda_o": "u_i2c_master",
    "i2c_data_wr_int": "u_adau_sequencer", "i2c_addr_int": "u_adau_sequencer",
    "i2c_reg_addr_int": "u_adau_sequencer", "i2c_rd_mode_int": "u_adau_sequencer",
    "i2c_probe_int": "u_adau_sequencer", "i2c_fault_int": "u_adau_sequencer",
    "i2c_ena_int": "u_adau_sequencer", "boot_done_int": "u_adau_sequencer",
    "adc_cfg_ok_int": "u_adau_sequencer", "dbg_scan_cnt_int": "u_adau_sequencer",
    # top-level registers with names: pad synchronisers (patch 0005), board outputs
    "m_scl_i": None, "m_sda_i": None, "test_led": None, "phy_rst_n": None,
    "adc_rst_n": None, "en_15v": None, "en_48v": None,
    "debug_led_rx": None, "debug_led_tx": None,
}

PHYSICAL = re.compile(r"__(tapvpwrvgnd|fill|decap|diode)")
OUTPINS = {"X", "Y", "Q", "Q_N", "HI", "LO"}

# ---------------------------------------------------------------- parse DEF
text = open(DEF).read()
units = int(re.search(r"UNITS DISTANCE MICRONS (\d+)", text).group(1))
die = [int(v) for v in re.search(r"DIEAREA \( (-?\d+) (-?\d+) \) \( (-?\d+) (-?\d+) \)", text).groups()]

comps = {}
sec = text[text.index("\nCOMPONENTS"):text.index("END COMPONENTS")]
for m in re.finditer(r"^\s*- (\S+) (\S+)\s.*?\+ (?:PLACED|FIXED) \( (-?\d+) (-?\d+) \)", sec, re.M):
    name, master, x, y = m.group(1), m.group(2), int(m.group(3)), int(m.group(4))
    if not PHYSICAL.search(master):
        comps[name] = (x / units, y / units)

drives = collections.defaultdict(list)   # cell -> nets it drives
feeds = collections.defaultdict(list)    # cell -> nets it reads
sinks, drivers, netname = {}, {}, {}
sec = text[text.index("\nNETS"):text.index("END NETS")]
for i, m in enumerate(re.finditer(r"^\s*- (\S+)((?:\s*\( \S+ \S+ \))*)", sec, re.M)):
    net = m.group(1)
    pins = re.findall(r"\( (\S+) (\S+) \)", m.group(2))
    d = [c for c, p in pins if c in comps and p in OUTPINS]
    s = [c for c, p in pins if c in comps and p not in OUTPINS]
    netname[i], drivers[i], sinks[i] = net, d, s
    for c in d:
        drives[c].append(i)
    for c in s:
        feeds[c].append(i)

# ---------------------------------------------------------------- attribute
prefixes = [b for b, _ in BLOCKS]
block = {}
for i, net in netname.items():
    n = net.lstrip("\\")
    owner = ""
    for p in sorted(prefixes, key=len, reverse=True):      # u_udp_rx before u_udp
        if n.startswith(p + ".") or n.startswith(p + "\\."):
            owner = p
            break
    else:
        base = re.sub(r"\\?\[.*", "", n)
        idx = re.search(r"\[(\d+)\\?\]", n)
        if base == "fmt_data" and idx and int(idx.group(1)) < 192:
            owner = "u_merge_c"       # fmt_data = A&B (575:192) & C (191:0), patch 0010
        elif base in NET_OWNER:
            owner = NET_OWNER[base] or GLUE
        elif re.fullmatch(r"n\d+", base):                 # GHDL's name for a top_system signal
            owner = GLUE
    if owner:
        for c in drivers[i]:
            block[c] = owner
seeded = len(block)

changed = True
while changed:
    changed = False
    for c in comps:
        if c in block:
            continue
        # glue never spreads: a cell is glue only if nothing named claims it
        votes = collections.Counter(block[s] for i in drives[c] for s in sinks[i]
                                    if block.get(s, GLUE) != GLUE)
        if not votes:
            votes = collections.Counter(block[d] for i in feeds[c] for d in drivers[i]
                                        if block.get(d, GLUE) != GLUE)
        if votes:
            block[c] = votes.most_common(1)[0][0]
            changed = True

# ---------------------------------------------------------------- plot
counts = collections.Counter(block.get(c, GLUE) for c in comps)
print("cells: %d logic, %d seeded from net names, %d top-level glue" % (len(comps), seeded, counts[GLUE]))
for p, desc in BLOCKS:
    print("  %-18s %6d  %s" % (p, counts[p], desc))

W = (die[2] - die[0]) / units
H = (die[3] - die[1]) / units
fig, ax = plt.subplots(figsize=(12, 12 * H / W + 1.6))
fig.patch.set_facecolor("white")
ax.set_facecolor("#111111")
ax.add_patch(plt.Rectangle((0, 0), W, H, fill=False, ec="black", lw=1.5))

placed_labels = []        # (x, y, half width) of labels so far, so none covers another
UM_PER_CHAR = W / 125.0   # bold 11 pt at this figure width, measured on full8


def free_spot(x, y, text):
    # step down until this label's box clears every earlier one
    hw = UM_PER_CHAR * (len(text) + 1) / 2
    hh = UM_PER_CHAR * 1.4
    while any(abs(x - px) < hw + phw and abs(y - py) < 2 * hh for px, py, phw in placed_labels):
        y -= hh
    placed_labels.append((x, y, hw))
    return x, y


order = [(GLUE, GLUE_COLOUR, GLUE)] + [(p, COLOURS[k], d) for k, (p, d) in enumerate(BLOCKS)]
for p, col, desc in order:
    pts = [comps[c] for c in comps if block.get(c, GLUE) == p]
    if not pts:
        continue
    xs, ys = zip(*pts)
    ax.scatter(xs, ys, s=1.2 if p != GLUE else 0.8, c=col, lw=0,
               label="%s  %s  (%d cells)" % (p if p != GLUE else "top", desc, len(pts)))
    if p != GLUE and len(pts) > 30:
        # label at the median position, where the block's cells are densest
        mx = sorted(xs)[len(xs) // 2]
        my = sorted(ys)[len(ys) // 2]
        ax.annotate(p[len("u_"):], free_spot(mx, my, p[len("u_"):]), color="white", fontsize=11, weight="bold",
                    ha="center", va="center",
                    bbox=dict(boxstyle="round,pad=0.25", fc=col, ec="white", lw=1, alpha=0.9))

ax.set_xlim(-10, W + 10)
ax.set_ylim(-10, H + 10)
ax.set_aspect("equal")
ax.set_xlabel("µm")
ax.set_ylabel("µm")
if TITLE:
    ax.set_title(TITLE, loc="left", fontsize=12, weight="bold", pad=34)
ax.text(0, 1.008,
        "Each dot is one placed logic cell (tap, fill, decap and diode cells omitted). Block from the "
        "hierarchical names of the nets its registers drive,\npropagated through the logic between them; "
        "tb/floorplan_blocks.py.", transform=ax.transAxes, fontsize=7.5, color="#444444", va="bottom")
leg = ax.legend(loc="upper center", bbox_to_anchor=(0.5, -0.06), ncol=2, fontsize=8.5,
                markerscale=8, frameon=False)
fig.savefig(OUT, dpi=180, bbox_inches="tight")
print("wrote", OUT)
