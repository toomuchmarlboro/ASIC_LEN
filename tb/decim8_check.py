#!/usr/bin/env python3
"""Stimulus and checker for tb/tb_decim8.v (second filing, notes/decim24.md).

    decim8_check.py gen <vectors.txt> <mode> <nfr> <stim.hex>
    decim8_check.py check <vectors.txt> <mode> <out.log>

mode "vec":  channel k (0-6) gets reference case k, channel 7 gets case 0;
             REF channels 9-16 get seeded random data. The cases hold only the
             first 256 inputs, so input is zero after that.
mode "rand": every channel of both gets seeded full-scale random data.

check compares DUT channel k with REF channel k, sample for sample (both
modes). In "vec" mode it also compares every DUT output with an integer model
of the RTL built from legacy/rtl/decim_coef_pkg.vhd (bit-exact), and that model
with the Python reference file (within FILE_TOL, since Python divides by a
float scale and the RTL shifts). Exit 0 on pass, 1 on mismatch.
"""
import random
import sys

FULL = 2 ** 23 - 1
# Zero frames before the case input. The hardware decimates on the phase its
# reset leaves it in; the Python model keeps input index 0. LEAD aligns the two.
import os
LEAD = int(os.environ.get("DECIM_LEAD", "0"))


def cases(path):
    out, name = [], None
    for line in open(path):
        if line.startswith("CASE"):
            name = line.split()[1]
        elif line.startswith("IN "):
            xin = [int(v) for v in line.split()[1:]]
        elif line.startswith("OUT "):
            out.append((name, xin, [int(v) for v in line.split()[1:]]))
    return out


def gen(vec, mode, nfr, path):
    rng = random.Random(20261110)
    cs = cases(vec)
    rows = []
    for f in range(nfr):
        for c in range(16):
            if mode == "vec" and c < 8:
                xin = cs[c % 7 if c < 7 else 0][1]
                g = f - LEAD
                v = xin[g] if 0 <= g < len(xin) else 0
            else:
                v = rng.randint(-FULL, FULL)
            rows.append("%06x" % (v & 0xFFFFFF))
    open(path, "w").write("\n".join(rows) + "\n")


ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SH = 20          # C_COEF_BITS, after the 2026-11-10 gain fix
FILE_TOL = 16    # LSB: Python divides by a float scale just under 2^20


def coefs():
    import re
    t = open(os.path.join(ROOT, "legacy/rtl/decim_coef_pkg.vhd")).read()

    def arr(name):
        body = re.search(r"constant %s\s*:[^=]*:=\s*\((.*?)\);" % name, t, re.S).group(1)
        v = re.findall(r"to_signed\((-?\d+)", body)
        return [int(x) for x in v] if v else [int(x) for x in re.findall(r"-?\d+", body)]
    q1, q2 = [0] * 27, [0] * 171
    for c, i in zip(arr("C_COEF1"), arr("C_IDX1")):
        q1[i] = c
    for c, i in zip(arr("C_COEF2"), arr("C_IDX2")):
        q2[i] = c
    return q1, q2


def model(x, q1, q2, p1, p2):
    """Integer model of the RTL: FIR, keep phase p, round, shift SH, saturate."""
    def stage(xi, q, p):
        out = []
        for n in range(p, len(xi), 2):
            a = sum(q[k] * xi[n - k] for k in range(len(q)) if n - k >= 0)
            r = (a + (1 << (SH - 1))) >> SH
            out.append(max(-FULL, min(FULL, r)))
        return out
    return stage(stage(x, q1, p1), q2, p2)


def check(vec, mode, log):
    d, r = [], []
    for line in open(log):
        p = line.split()
        (d if p[0] == "D" else r).append([None if v == "x" else int(v) for v in p[2:]])
    # A post-route netlist (NETLIST=) has no initial values: the decimator's
    # delay lines have no reset (the VHDL relied on FPGA power-up values), so
    # its first outputs are X until the history is flushed. Skip that lead-in,
    # but only as one block at the start; an X after it is a failure.
    lead = 0
    while lead < len(d) and None in d[lead]:
        lead += 1
    if any(None in row for row in d[lead:]):
        print("FAIL X in dut outputs after the lead-in")
        return 1
    if lead:
        print("lead-in: first %d dut outputs are X (no reset on the delay lines), compared from output %d"
              % (lead, lead))
    bad = 0
    n = min(len(d), len(r))
    if n == 0 or abs(len(d) - len(r)) > 1:
        print("FAIL output counts dut %d ref %d" % (len(d), len(r)))
        return 1
    for k in range(8):
        mism = sum(1 for i in range(lead, n) if d[i][k] != r[i][k])
        nz = sum(1 for i in range(lead, n) if d[i][k] != 0)
        print("ch%d vs 16-ch: %d samples, %d nonzero, %d mismatches" % (k + 1, n - lead, nz, mism))
        bad += mism
    if mode == "vec":
        cs = cases(vec)
        q1, q2 = coefs()
        for k in range(8):
            name, xin, ref = cs[k % 7 if k < 7 else 0]
            x = [0] * LEAD + xin + [0] * (4 * len(d))
            # The RTL computes on odd input indices at both stages after reset.
            y = model(x, q1, q2, 1, 1)
            hw = [row[k] for row in d]
            m = sum(1 for i in range(lead, len(hw)) if hw[i] != y[i])
            print("ch%d vs integer model %-8s: %d outputs, %d mismatches" % (k + 1, name, len(hw) - lead, m))
            bad += m
        for name, xin, ref in cs:
            y = model(xin, q1, q2, 0, 0)
            e = max(abs(a - b) for a, b in zip(y, ref))
            ok = e <= FILE_TOL
            print("model vs Python file %-8s: max |diff| %d LSB %s" % (name, e, "ok" if ok else "OVER %d" % FILE_TOL))
            bad += 0 if ok else 1
    print("PASS" if bad == 0 else "FAIL (%d)" % bad)
    return 0 if bad == 0 else 1


if __name__ == "__main__":
    a = sys.argv
    if a[1] == "gen":
        gen(a[2], a[3], int(a[4]), a[5])
    else:
        sys.exit(check(a[2], a[3], a[4]))
