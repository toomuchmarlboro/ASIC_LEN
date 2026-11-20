"""Which RTL block each cell of the flattened netlist belongs to.

Shared by flow/fences.py (which fences each block into its own region before
placement) and tb/floorplan_blocks.py (which draws the result), so both use
one definition.

Synthesis flattens the design, so cells have anonymous names. What survives
flattening is the hierarchical NAME of registered nets: a flop that drives
`u_fifo.rbin[0]` is a FIFO flop. The attribution is:

  1. seed   a cell whose output drives a net named `u_<block>.*` is in <block>;
            a block's OUTPUT registers instead carry the top-level net name
            from the port map (`fmt_data` is tdm16_merge's output), so those
            names are mapped by NET_OWNER below; and the top level's own
            registers come out of GHDL as anonymous `nNNN`, so those are glue
  2. spread an unassigned cell takes the majority block of the cells its output
            drives, then (if still none) of the cells that drive its inputs;
            repeated until nothing changes
  3. rest   whatever is still unassigned is top-level glue (synchronisers,
            arbiter, status registers)
"""

import collections
import re

# What each instance is. Instance names are from top_system.vhd (patched).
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
    ("u_clkmon", "clk_monitor: ring oscillator, loss-of-clock monitor"),  # 2nd filing
]
GLUE = "glue"
GLUE_DESC = "top-level glue: synchronisers, arbiter, status, LEDs"

# Top-level net -> the instance that drives it, from the port maps in
# legacy/rtl/top_system.vhd (patched). None means top-level glue. Nets not
# listed and not `u_*` or `nNNN` are left to step 2.
NET_OWNER = {
    "fmt_data": "u_merge", "fmt_valid": "u_merge",
    "ch_data_a_int": "u_rx_a", "ch_data_b_int": "u_rx_b", "ch_data_c_int": "u_rx_c",
    "merge_c_out": "u_merge_c",
    "tdm16_out_int": "u_merge",       # second filing: merge A+B output, into u_decim_a/b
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

_PREFIXES = sorted((b for b, _ in BLOCKS), key=len, reverse=True)  # u_udp_rx before u_udp


def net_owner(net):
    """Block named by a net's own name, GLUE, or "" if the name says nothing."""
    n = net.replace("\\", "")
    n = re.sub(r"^u_core\.", "", n)   # chip24: the core is flattened into chip_top
    for p in _PREFIXES:
        if n.startswith(p + "."):
            return p
    base = re.sub(r"\[.*", "", n)
    idx = re.search(r"\[(\d+)\]", n)
    if base == "fmt_data" and idx and int(idx.group(1)) < 192:
        return "u_merge_c"            # fmt_data = A&B (575:192) & C (191:0), patch 0010
    if base == "n543":                # GHDL's name for that same concatenation, which
        # synthesis keeps as the net name when fmt_data no longer uses it (second
        # filing: the merge outputs go to the decimator macros instead)
        return "u_merge_c" if idx and int(idx.group(1)) < 192 else "u_merge"
    if base in NET_OWNER:
        return NET_OWNER[base] or GLUE
    if re.fullmatch(r"n\d+", base):   # GHDL's name for a top_system signal
        return GLUE
    return ""


def attribute(cells, nets):
    """cells: iterable of cell names. nets: list of (net name, drivers, sinks),
    drivers and sinks being lists of cell names. Returns {cell: block}, every
    cell assigned (GLUE for what nothing claims)."""
    cells = list(cells)
    drives = collections.defaultdict(list)
    feeds = collections.defaultdict(list)
    block = {}
    for i, (name, d, s) in enumerate(nets):
        for c in d:
            drives[c].append(i)
        for c in s:
            feeds[c].append(i)
        owner = net_owner(name)
        if owner:
            for c in d:
                block[c] = owner

    changed = True
    while changed:
        changed = False
        for c in cells:
            if c in block:
                continue
            # glue never spreads: a cell is glue only if nothing named claims it
            votes = collections.Counter(block[s] for i in drives[c] for s in nets[i][2]
                                        if block.get(s, GLUE) != GLUE)
            if not votes:
                votes = collections.Counter(block[d] for i in feeds[c] for d in nets[i][1]
                                            if block.get(d, GLUE) != GLUE)
            if votes:
                block[c] = votes.most_common(1)[0][0]
                changed = True
    return {c: block.get(c, GLUE) for c in cells}
