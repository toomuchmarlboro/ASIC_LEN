#!/usr/bin/env bash
# Data-sheet style versions of the figures, in notes/figures/datasheet/.
# The original figures (notes/figures/*.jpg from tb/make_waveforms.sh, the
# filing set from tb/filing_diagrams.py) are not touched.
#
#   timing diagrams  tb/wave_datasheet.py, from the VCDs that tb/make_waveforms.sh
#                    leaves in .sim/waves/ (run that first if they are missing)
#   filing 3-5       tb/filing_diagrams_ds.py (block, logic, transistor level)
#
# Usage: PY=~/tools/wave-venv/bin/python bash tb/make_datasheet_figures.sh [tag]
#   tag  the filed run named in figures 3-5, default full14

set -e
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(dirname "$HERE")"
PY="${PY:-python3}"
TAG="${1:-full14}"
OUT="$ROOT/notes/figures/datasheet"
V="$ROOT/.sim/waves"
W="$PY $HERE/wave_datasheet.py"
mkdir -p "$OUT"
cd "$ROOT"
for f in tdm8 fifo_unit fifo_sys top_port; do
  [ -f "$V/$f.vcd" ] || { echo "missing $V/$f.vcd: run tb/make_waveforms.sh first" >&2; exit 1; }
done

# ---- tdm8_rx: known pattern, VHDL / RTL / gate
$W "$V/tdm8.vcd" tb/waves/tdm8_rx_frame.txt -o "$OUT/tdm8_rx_overview.png" --id UATR-W1 \
   --note "TDM8_RX WITH A KNOWN TEST PATTERN (TESTBENCH TB_TDM8_RX_GATE): THREE TDM FRAMES." \
   --note "CH_DATA_OUT OF THE VHDL REFERENCE, THE RTL AND THE POST-ROUTE NETLIST (RUN TDM8RX4) LATCH THE SAME VALUES, A1A1A1 … 181818."
$W "$V/tdm8.vcd" tb/waves/tdm8_rx_frame.txt -o "$OUT/tdm8_rx_capture_zoom.png" --id UATR-W2 \
   --from 20900 --to 21250 --cursor 21036.73 --cursor 21097.765 \
   --note "FRAME BOUNDARY OF TDM8_RX: LRCLK RISES AT 21 036.7 ns; THE 192-BIT OUTPUT LATCH UPDATES AT 21 097.8 ns." \
   --note "LRCLK_D AND LRCLK_D2 FORM THE EDGE DETECTOR; SDATA IS LAUNCHED ON THE FALLING BCLK EDGE." \
   --note "TESTBENCH TB_TDM8_RX_GATE; GATE-LEVEL TRACE FROM THE POST-ROUTE NETLIST OF RUN TDM8RX4."

# ---- async_fifo unit test at depth 8
$W "$V/fifo_unit.vcd" tb/waves/fifo_unit.txt -o "$OUT/fifo_fill_drain.png" --id UATR-W3 \
   --from 150 --to 4800 \
   --note "ASYNC_FIFO UNIT TEST (TESTBENCH TB_ASYNC_FIFO) AT DEPTH 8 FOR LEGIBILITY; THE CHIP USES DEPTH 1024." \
   --note "THE FIFO FILLS PAST FULL (EXTRA WRITES ARE IGNORED), THEN DRAINS PAST EMPTY." \
   --note "WGRAY AND RGRAY ARE THE GRAY-CODE POINTERS; RGRAY_SYNC AND WGRAY_SYNC ARE THEIR TWO-FLIP-FLOP SYNCHRONIZED COPIES IN THE OTHER CLOCK DOMAIN."
$W "$V/fifo_unit.vcd" tb/waves/fifo_unit.txt -o "$OUT/fifo_fill_zoom.png" --id UATR-W4 \
   --from 540 --to 960 \
   --note "FILL: ONE BIT OF WGRAY CHANGES PER WRITE." \
   --note "WRFULL RISES WHEN WGRAY EQUALS RGRAY_SYNC WITH ITS TOP TWO BITS INVERTED (1100 AGAINST 0000)." \
   --note "ASYNC_FIFO UNIT TEST AT DEPTH 8 FOR LEGIBILITY; THE CHIP USES DEPTH 1024."
$W "$V/fifo_unit.vcd" tb/waves/fifo_unit.txt -o "$OUT/fifo_drain_zoom.png" --id UATR-W5 \
   --from 3230 --to 3480 \
   --note "DRAIN: Q IS REGISTERED ONE RDCLK AFTER RDREQ." \
   --note "RDEMPTY RISES WHEN RGRAY EQUALS WGRAY_SYNC; WRFULL CLEARS ONCE THE READ POINTER HAS PASSED THE SYNCHRONIZER." \
   --note "ASYNC_FIFO UNIT TEST AT DEPTH 8 FOR LEGIBILITY; THE CHIP USES DEPTH 1024."

# ---- FIFO in the system (16-channel configuration)
$W "$V/fifo_sys.vcd" tb/waves/fifo_system.txt -o "$OUT/fifo_system_overview.png" --id UATR-W6 \
   --from 0 --to 250000 \
   --note "PACKET_FORMATTER → ASYNC_FIFO → UDP_TX_CORE (TESTBENCH TB_FIFO_SYSTEM): 96 kHz FRAMES, 7 µs LINE STALL, THREE PACKETS." \
   --note "RECORDED WITH THE 16-CHANNEL CONFIGURATION: 410-BYTE PAYLOADS, FIFO DEPTH 512. THE 24-CHANNEL CHIP SENDS 602-BYTE PAYLOADS THROUGH A 1024-DEEP FIFO." \
   --note "OCCUPANCY IN BYTES, FROM THE TESTBENCH SCOREBOARD: IT PEAKS AT 464 AND NEVER RETURNS TO 0, BECAUSE THE NEXT PACKET'S FRAMES ARRIVE WHILE ONE IS SENT."
$W "$V/fifo_sys.vcd" tb/waves/fifo_system.txt -o "$OUT/fifo_system_packet_start.png" --id UATR-W7 \
   --from 75700 --to 87200 --cursor 75866.5 \
   --note "PACKET START: PACKET_READY TOGGLES, THE LINE GRANT STALLS FOR 7 µs, 42 HEADER BYTES ARE SENT, THEN THE FIRST PAYLOAD BYTES ARE READ FROM THE FIFO." \
   --note "RECORDED WITH THE 16-CHANNEL CONFIGURATION (410-BYTE PAYLOADS, FIFO DEPTH 512)."

# ---- top level: PLL removed, tristates split (16-channel configuration)
$W "$V/top_port.vcd" tb/waves/top_port.txt -o "$OUT/top_port_boot.png" --id UATR-W8 \
   --from 0 --to 1000000 --cursor 20000 \
   --note "REF IS THE ORIGINAL TOP LEVEL WITH A PLL MODEL AND INOUT PADS; DUT IS THE PATCHED TOP LEVEL WITH THE CLK_24M576 PIN AND SPLIT TRISTATES (16-CHANNEL CONFIGURATION)." \
   --note "BOOT, WITH THE BOOT COUNTERS SCALED BY 1/1000: RESET AND PLL LOCK RELEASE AT 20 µs, THEN ADC RESET RELEASE, I²C BOOT TRAFFIC AND TWO UDP FRAMES. EVERY REF/DUT PAIR IS IDENTICAL."
$W "$V/top_port.vcd" tb/waves/top_port.txt -o "$OUT/top_port_i2c.png" --id UATR-W9 \
   --from 200800 --to 212500 \
   --note "ONE I²C BYTE: THE INOUT PAD OF THE ORIGINAL TOP LEVEL AND THE PAD BUILT FROM _OE IN THE PATCHED TOP LEVEL ARE IDENTICAL; THE PATCHED TOP DRIVES ONLY THROUGH _OE." \
   --note "I2C_SDA CARRIES THE CLOCK BECAUSE OF C_I2C_SWAP, WHICH COMPENSATES A SCHEMATIC ERROR ON THE BOARD."

# ---- filing figures 3-5
$PY "$HERE/filing_diagrams_ds.py" "$OUT" "$TAG"

echo "figures in $OUT"
