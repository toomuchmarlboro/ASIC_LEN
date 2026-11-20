# clkmon — ring oscillator and loss-of-clock monitor

Second filing, 2026-11-10. `src/clk_monitor.v`, instance `u_clkmon` in
`src/top_system.v`. Plan: `rtl_change_review.md`.

## What it does

A ring oscillator of one `sky130_fd_sc_hd__nand2_1` (enable = `rst_n`, and the
ring's one inversion) and 24 `sky130_fd_sc_hd__dlygate4sd3_1`, instantiated
explicitly so synthesis cannot remove or restructure the loop, clocks a
monitor of the three external clocks. Per clock: a divide-by-32 counter in
that clock's domain, a two-flop synchroniser of its MSB into the ring domain,
an edge counter over a window of 256 ring cycles. At each window's end
`*_ok` <= two or more edges seen. Outputs (new pins):

| Pin | Meaning |
| --- | --- |
| `clkmon_audio_ok` | `clk_24m576` running |
| `clkmon_rmii_ok` | `rmii_ref_clk` running |
| `clkmon_board_ok` | `clk_50m_board` running |
| `clkmon_rosc_div` | ring / 256, to measure the ring from outside |

It only reports; nothing in the design depends on its frequency.

## Frequency

Estimated from the tt liberty: `dlygate4sd3_1` about 0.51 ns at light load, so
a period of about 2 x (24 x 0.51 + 0.04) = 24.6 ns, about 40 MHz. The SDC
declares `clk_rosc` at 25 ns. The per-corner figure comes from STA on the
routed design; there is no SPICE or silicon measurement, so any filed figure
is an estimate.

## Flow

- `top_system.sdc`: `clk_rosc` on `*ring_dly?23?.u_dly/X`, the NAND's B -> Y
  arc disabled to break the loop in one place, asynchronous to the other three;
  the four outputs false-path.
- `flow/blocks.py`, `flow/fences.py`: `u_clkmon` is a fenced block.

## Verification

`tb/run_clk_monitor.sh rtl` (behavioural ring, `CLKMON_BEHAVIOURAL`): start,
then stop and restart each clock in turn, all three, and reset: every verdict
as expected; ring 40.00 MHz measured on `clkmon_rosc_div`. PASS.
`tb/run_clk_monitor.sh gate` (the real cell ring on the sky130 models) does
**not** work and was stopped after 1 h 26 min of CPU with no output: in
`sky130_fd_sc_hd.v`, `UNIT_DELAY` is applied only to the flip-flop and latch
primitives (`udp_dff`), so `nand2_1` and `dlygate4sd3_1` have zero delay and
the ring spins forever at one simulation time. The ring itself is therefore
checked by STA on the routed design (period per corner, V9 in
rtl_change_review.md), or by a gate-level run with SDF delays from that STA;
the script's gate mode needs one of those before it is useful.
