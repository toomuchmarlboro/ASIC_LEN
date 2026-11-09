# djki_forms — the DJKI templates and what each needs from us

The blank DJKI forms are in `filing_templates/` (added in `f037c4c`). This
note says which ones this filing needs, what goes in each, where the content
comes from, and what is still to be decided. Read 2026-10-29. Filled copies of
the Uraian, the Gambar and the Kepemilikan's title are in
`filing_templates/filled/` (2026-11-09); the Pengalihan, the commercial-exploitation
statement and the two licence-recording forms have only the title in their copies. What the artifacts themselves are: [filing.md](filing.md). The text
to type into each form, field by field: [filing.md](filing.md), *Filling in
the DJKI documents*.

## Which forms apply

| Template | Needed? | Why |
| --- | --- | --- |
| `Template Uraian DTLST.doc` | **yes** | the description of the layout |
| `Template Gambar DTLST.doc` | **yes** | the drawings; figure 1 is mandatory |
| `Surat Pernyataan Kepemilikan Desain Tata Letak Sirkuit Terpadu.doc` | **yes** | the designers' declaration of ownership and original work |
| `Surat Pernyataan Pengalihan Hak Atas Desain Tata Letak Sirkuit Terpadu.doc` | depends | only if the applicant is a company or institution and not the designers: it transfers the right from the designers to it |
| `Surat Keterangan Telah Dieksploitasi Secara Komersial Desain Tata Letak Sirkuit Terpadu.doc` | probably not | declares the date the layout was first exploited commercially. This layout has not been: it is not fabricated, and the FPGA product is not this layout. **Confirm with DJKI or the IP consultant**: that date bounds the filing deadline |
| `Formulir Permohonan Pencatatan Perjanjian Lisensi DTLST.docx` | no | recording a licence |
| `Formulir Permohonan Pencatatan Perjanjian Sub Lisensi DTLST.docx` | no | recording a sub-licence |
| `Surat Pernyataan Pencatatan Perjanjian Lisensi Kekayaan Intelektual.doc` | no | goes with a licence recording |

## Uraian

The template asks for, in order: the title (`JUDUL DESAIN TATA LETAK SIRKUIT
TERPADU`); a paragraph "(title) adalah/merupakan …" on function, performance
and specification; then one short line per figure ("Gambar 1, adalah desain
tata letak dari …"). Its suggested specification list, with our source for
each (numbers are `full12`'s, the first filing; `chip8`'s, the filed layout
from 2026-11-09, are in [filing.md](filing.md), *Filling in the DJKI documents*):

| Template item | Value | Source |
| --- | --- | --- |
| Ukuran layout | 1243.2 × 1254.0 µm, 1.559 mm² | [results.md](results.md) `full12` |
| Teknologi | SkyWater SKY130, 130 nm CMOS, `sky130_fd_sc_hd` standard cells | [environment.md](environment.md) |
| Konsumsi daya | 32.6 mW, typical corner, default switching activity | [results.md](results.md); say it is an estimate |
| Kecepatan / efisiensi | 24 channels × 24 bit × 96 kHz into one UDP stream | [channels24.md](channels24.md) |
| Jumlah layer | routing on li1 + met1-met5 (6 conductor layers above poly) | [filing.md](filing.md), per-layer plots |
| Kinerja | setup slack +5.97 ns, hold +0.16 ns over all corners; DRC/LVS/antenna 0 | [results.md](results.md), [drc.md](drc.md) |
| Frekuensi | 24.576 MHz audio clock, 50 MHz RMII and board clocks | [clocking.md](clocking.md) |
| Frekuensi maksimum | **open**: not measured. Either state the operating clocks only, or derive one per clock domain from STA and say how | — |
| Routing | 3.30 m routed wire, 91 257 cells, 8 329 antenna diodes | [results.md](results.md), [drc.md](drc.md) |

The claims for the description paragraph, and what must be said plainly about
hardware vs. simulation, are in [filing.md](filing.md), "The uraian".

## Gambar

| Template figure | Status | Candidate |
| --- | --- | --- |
| 1. Desain tata letak (layout), mandatory | have | `figures/padring_chip8_die_all.png` (`chip8`, filed 2026-11-09); per-layer and zoom plots are Gambar 6-17 |
| 2. Floorplan | have | `figures/padring_chip8_floorplan_filing.png` (I/O ring with named pads, core with its block fences) |
| 3. Diagram blok (block/module level) | have | `figures/datasheet/filing_core17_block.png`: blocks, clock domains, every core pin |
| 4. Desain logika (gate level) | have | `figures/datasheet/filing_core17_logic.png`: one `tdm8_rx` output bit, cell types and instance names from the routed netlist |
| 5. Diagram skematik (circuit level) | have; include (owner, 2026-11-08) | `figures/datasheet/filing_core17_schematic.png`: transistor circuits of `and2b_2` and `mux2_1` from figure 4. They are SkyWater's cell circuits (Apache-2.0), and the figure says so |

Beyond the template's five, `filing.md` lists extra figures 6-20 (each
layer, the 25 µm zoom, five timing diagrams) that back *Jumlah Layer* and
*Kinerja* in the uraian; they are in the filled Gambar.

## Surat pernyataan

Kepemilikan: per designer name, occupation (`Pekerjaan`) and address; the
title in quotes; signatures, stamp duty (materai) on designer 1 only (delete
the template's note on that). Pengalihan, if used: the same designers plus the
company or institution, its address, and who signs for it.

## Open decisions

1. The registered title (used in every form; must be identical in all).
2. Who the applicant is: the designers, or an institution (→ Pengalihan Hak).
3. Commercial exploitation: confirm the layout counts as not yet exploited.
4. Frekuensi maksimum: operating clocks only, or STA-derived.
5. Figure 5: decided, included (owner, 2026-11-08).
6. Which run is filed: decided, `chip8` (owner, 2026-11-09), the core in the
   pad ring; see [decisions.md](decisions.md). Still open: the IP consultant's
   view on the ownership wording, since the ring is SkyWater's layout.

## Reading the templates

The `.doc` files are Word 97 binaries; nothing on the server opens them by
default. Text for reading (not for editing):

```bash
cd filing_templates
~/tools/nix-portable nix-shell -p antiword pandoc --run \
  'for f in *.doc; do LC_ALL=C.UTF-8 antiword -w 0 -m UTF-8.txt "$f"; done;
   for f in *.docx; do pandoc -t plain --wrap=none "$f"; done'
```

Fill the forms in Word or LibreOffice; keep the filled copies next to the
blanks under a clear name so the blanks stay as DJKI issued them.
