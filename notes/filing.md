# filing — DTLST artifacts for the filed layout

**The filed layout is run `full12`**: the 24-channel design with each RTL
block fenced into its own rectangle, `gds/top_system_full12.gds.gz` (GDSII
sha256 `4e748585acc2f9aa…`, both hashes in [../gds/README.md](../gds/README.md)).
It passes DRC, LVS and antenna with no exceptions ([drc.md](drc.md)). Why 24
channels and not the 16-channel `full7`: [decisions.md](decisions.md),
2026-10-28. Why fenced rather than `full8`'s free placement: 2026-10-29 and
[fences.md](fences.md).

**Candidate replacement: run `full14`** (2026-11-08), the same with the pins
in functional groups, evenly spread per edge (`pin_order.cfg`), port buffers
next to their pins and post-routing hold repair. It passes everything
`full12` does, including the gate-level simulation ([runs.md](runs.md)); its
figures are `figures/filing_full14_*.png`, made the same way, and its GDSII
is `gds/top_system_full14.gds.gz`. Which of the two is filed is the owner's
decision; everything below still describes `full12`, except [Filling in the
DJKI documents](#filling-in-the-djki-documents), which is written for
`full14` and lists what changes for `full12`. A third variant, the
chip with an I/O ring of SkyWater's pad cells (`chip8`,
[padring.md](padring.md)), is not for filing as it stands: the ownership
declaration covers our layout, not SkyWater's cells.

## Plots

All in `notes/figures/`, made from `runs/full12/final/gds/top_system.gds`
(identical to the archived file decompressed) and `runs/full12/final/def/top_system.def`.
The `filing_full8_*` set of the unfenced layout stays in the folder for
comparison; it is not the filed one.
**No text, pin labels or cell names** appear in any layout image: the script
turns text and cell boxes off and draws only drawn-shape layers (datatype 20
and the via/contact layers); label (5), pin (16), boundary and area-ID layers
are excluded.

| WORKFLOW item | File | What it shows |
| --- | --- | --- |
| 1. Full die, all layers | `filing_full12_die_all.png` | 1243 × 1254 µm, every drawn layer |
| 2. Per layer | `filing_full12_die_poly.png`, `_li1`, `_met1` … `_met5` | each conductor alone; met4/met5 are mostly the power grid |
| 2. Cell layer | `filing_full12_die_cells.png` | wells, diffusion, poly, implants: the placed transistors |
| 3. Zoom | `filing_full12_zoom_all.png` | 25 µm square at the die centre, every drawn layer: individual cells and their wiring |
| 3. Zoom, cells | `filing_full12_zoom_cells.png` | the same window, device layers and li1 only |
| 4. Annotated floorplan | `filing_full12_floorplan.png` | every placed logic cell coloured by the block fence it was placed in, the 18 fences outlined and labelled, every signal pin named at its place on the die edge (input blue, output orange), legend with cell counts |

**Figures 3-5 of the Gambar template** (block diagram, gate level,
transistor level), drawn for `full14`. In data-sheet style, for the filing:
`figures/datasheet/filing_full14_{block,logic,schematic}.png`
(`tb/filing_diagrams_ds.py`); a first colour version of the same content is
`figures/filing_full14_{block,logic,schematic}.png`
(`tb/filing_diagrams.py`). Figure 3 shows every chip pin, the blocks and the
three clock domains. Figure 4 is one `tdm8_rx` output bit traced through the
synthesis and routed netlists: cell types and instance names as routed, the
buffers the flow inserted left out. Figure 5 is the transistor circuit of
two of its cells, `and2b_2` and `mux2_1`, from the PDK's SPICE netlists:
SkyWater's cell design, included by the owner's decision and said so in the
figure's notes ([decisions.md](decisions.md), 2026-11-08).

Recipes, run from the repository root:

```bash
LYP=<pdk>/sky130A/libs.tech/klayout/tech/sky130A.lyp       # notes/klayout.md
olrun "cd <repo> && GDS=runs/full12/final/gds/top_system.gds OUT=notes/figures \
       TAG=full12 LYP=$LYP QT_QPA_PLATFORM=offscreen klayout -z -nc -rx -r tb/render_filing.py"
~/tools/wave-venv/bin/python tb/floorplan_blocks.py runs/full12/final/def/top_system.def \
       notes/figures/filing_full12_floorplan.png \
       "top_system, 24 channels, SKY130 (run full12): placed cells by RTL block, each block fenced" \
       runs/full12/24-uatr-createfences/fences.json runs/full12/43-uatr-removefences/members.json
```

`render_filing.py` takes `ZOOM_UM`, `ZX_UM`, `ZY_UM` to move or resize the
zoom. Images are 2400 px (die) and 2000 px (zoom) square; for print, raise
the `w` argument of `save()`.

**How the floorplan is drawn.** Each block was placed inside its own
fence, so the fences are the block boundaries, drawn dashed. The flow
assigns each cell to a block from the hierarchical names of the nets its
registers drive (`flow/blocks.py`), fences it, and records the fence of every
cell when the fences are lifted (`members.json`); the figure colours each
cell by that record. The FIFO fills the right-hand side (72 % of logic
cells). The audio path runs down the left: receivers, then merges, then the
formatter, which borders the FIFO. Ethernet, glue and the two I2C buses sit
below. 120 of 61 316 cells (0.2 %) lie outside their fence, most likely moved by
the legalisations after the fences are lifted; the figure shows them where
they are.

**Pins.** The 37 ports (39 bits) are named at their positions on the die
edge. The pin placer put them next to the fenced blocks they connect to: the
three SDATA inputs above their receivers, the RMII and I2C pins on the left
beside Ethernet and I2C, the Ethernet transmit pins and LEDs along the bottom.

## The uraian: claims and where the evidence is

WORKFLOW.md's outline, updated for 24 channels.

| Claim | Evidence |
| --- | --- |
| Function: 24-channel, 24-bit, 96 kHz acquisition from six ADAU1978 ADCs on three TDM8 lines; TDM deserialisation; framing into 602-byte UDP packets over RMII Ethernet; ADC configuration over two I2C buses | [channels24.md](channels24.md); `tb/tb_top24.v` decodes the chip's Ethernet output |
| Block architecture, matching the floorplan | `filing_full12_floorplan.png` (one fence per block); `legacy/rtl/top_system.vhd` + `patches/` |
| Design choices that are ours: 3 × TDM8 (two parts per line) rather than one TDM16/TDM24 line; 32-BCLK slots; external 24.576 MHz master clock; Gray-code dual-clock FIFO written from scratch; second I2C bus for parts 5-6 because the ADAU1978 has four addresses | [decisions.md](decisions.md), [fifo.md](fifo.md), [clocking.md](clocking.md) |
| Process: SKY130 130 nm CMOS, `sky130_fd_sc_hd` standard cells, OpenLane 2.3.10 | [environment.md](environment.md), [runs.md](runs.md) `full12` |
| Numbers: 1.559 mm² die, 91 257 cells (11 978 flip-flops), clocks 24.576 / 50 / 50 MHz, 32.6 mW | [results.md](results.md) |
| Silicon differs structurally from the FPGA mapping: sky130 has no flip-flop with both enable and reset, so `tdm8_rx`'s 192-bit output latch becomes a feedback mux per bit (192 muxes, 16 % of the block) where the Cyclone IV logic element has both built in | [results.md](results.md), `tdm8_rx` section |
| Derived from our own RTL, no third-party IP | [provenance.md](provenance.md): source commit, patches, conversion, hashes to the GDSII |

**State this plainly in the uraian:** the 16-channel design runs on our
Cyclone IV hardware; the 24-channel extension (patches 0007-0010) is
verified in simulation (the audio-to-Ethernet path also on the post-route
netlist, [channels24.md](channels24.md)) and has not run on hardware. The filing must not imply otherwise.

## Filling in the DJKI documents

What to type into each form in `filing_templates/`, field by field.
[djki_forms.md](djki_forms.md) says which forms apply and why. The
application is made in Indonesian (UU 32/2000, Pasal 10), so the text to
type is Indonesian, with Indonesian number format: decimal comma, thousands
point. The numbers are **`full14`**'s; if `full12` is filed, change the
values listed under [If `full12` is filed](#if-full12-is-filed).

**Filled copies are in `filing_templates/filled/`** (Uraian, Gambar and the
Kepemilikan with its title; `.docx`, converted from the `.doc` templates with
LibreOffice), made by `tb/fill_filing_forms.py`, which takes the text from
this section. The owner's instruction (2026-11-09) is to fill and not change
the formatting, so the templates' own text, fonts and styles are kept: the red
hint lines and the empty bullet stay, the values are typed into the template's
list, and the sample pictures are replaced in place. The one change in layout:
the template's 16 empty lines before *Uraian Singkat Gambar* are removed, as
they only pushed that heading away from its lines. The blanks in
`filing_templates/` stay as DJKI issued them. To rebuild after a change here:

```bash
cd filing_templates && D=$(mktemp -d)       # LibreOffice from nix-portable; DBUS_... skips a /run/user mkdir that fails here
~/tools/nix-portable nix-shell -p libreoffice --run "export DBUS_SESSION_BUS_ADDRESS=unix:path=$D/none; \
  soffice -env:UserInstallation=file://$D/profile --headless --convert-to docx --outdir $D/docx \
  'Template Uraian DTLST.doc' 'Template Gambar DTLST.doc' \
  'Surat Pernyataan Kepemilikan Desain Tata Letak Sirkuit Terpadu.doc'"
cd .. && ~/tools/wave-venv/bin/python tb/fill_filing_forms.py $D/docx filing_templates/filled full14
```

Still empty in them, because only the owner has it: the designers' name,
occupation and address (Kepemilikan), and the choice *saya/kami*.

**Only the owner can fill these.** They appear in square brackets below:

| Placeholder | What | How |
| --- | --- | --- |
| `[JUDUL]` | the title | identical, letter for letter, in every document and in the online form; suggestions below |
| `[NAMA]`, `[PEKERJAAN]`, `[ALAMAT]` | each designer | name and full address as on the KTP; occupation as on the KTP (*Mahasiswa*, *Dosen*, *Karyawan Swasta* …) |
| `[NAMA LEMBAGA]`, `[ALAMAT LEMBAGA]`, `[NAMA PEJABAT]`, `[JABATAN]` | the applicant institution or company, and who signs for it | Pengalihan only |
| `[KOTA]`, `[TANGGAL]` | place and date of signing | Pengalihan only |

**Working title** (owner's wording, 2026-11-09; the Ethernet part added,
not yet final):

> SIRKUIT TERPADU AKUISISI AKUSTIK BAWAH AIR 24 CHANNEL DENGAN ANTARMUKA ETHERNET UDP/IP

Set in capitals, as the templates do. Open: whether to add the sampling rate
(`... 24 CHANNEL 24-BIT 96 KHZ ...`). Technical terms are kept in English
(*channel*, *clock*, *FIFO*), so the Uraian below says *channel*, not *kanal*.
The title does not say TDM or aggregator; the Uraian does.

Where a template offers *saya/kami*, *kami/saya* or *(PARA)*, keep the form
that fits and delete the other: *saya* and *PENDESAIN* for one designer,
*kami* and *PARA PENDESAIN* for more than one.

### 1. `Template Uraian DTLST.doc`

The filled copy keeps every heading, hint line and list item of the
template. The title goes in capitals under *Uraian* (replacing the
placeholder) and into the first sentence; the four paragraphs below replace
the dotted line; each specification is typed after its template label; the
figure lines replace the dotted ones, with lines 4 and 5 added in the same
format. If filling by hand, do the same.

**Under *Uraian Desain Tata Letak Sirkuit Terpadu*:**

> [JUDUL] merupakan desain tata letak sirkuit terpadu digital untuk akuisisi data akustik bawah air 24 channel dan pengiriman datanya melalui jaringan Ethernet. Sirkuit membangkitkan sinyal frame TDM (LRCLK, 96 kHz) dan meneruskan clock bit (BCLK) ke enam ADC audio ADAU1978, lalu menerima data keenam ADC tersebut melalui tiga jalur serial TDM8 (dua ADC per jalur). Data diurai menjadi 24 channel 24 bit dengan laju sampel 96 kHz, disusun ke dalam paket UDP/IP dengan muatan 602 byte (delapan frame audio per paket, 12.000 paket per detik), dan dikirim melalui antarmuka RMII ke PHY Ethernet 100 Mbit/s. Sirkuit juga mengonfigurasi keenam ADC melalui dua bus I²C, menerima paket UDP perintah untuk mengatur penguatan (gain) ADC dan menyalakan catu phantom 48 V, menjawab permintaan ARP, mengatur urutan pelepasan reset ADC dan PHY serta penyalaan catu +15 V dan +48 V, dan menyalakan LED indikator.
>
> Rancangan memiliki tiga domain clock yang saling asinkron: clock audio 24,576 MHz dari sumber eksternal, clock referensi RMII 50 MHz, dan clock papan 50 MHz. Data audio berpindah dari domain clock audio ke domain clock Ethernet melalui FIFO dua-clock berkapasitas 1.024 × 8 bit dengan pointer berkode Gray.
>
> Tata letak disusun dari sel standar pustaka sumber terbuka SkyWater sky130_fd_sc_hd (lisensi Apache-2.0). Orisinalitas desain ini terletak pada arsitektur sirkuit serta penempatan dan perutean (routing) seluruh sel: setiap blok fungsional ditempatkan di dalam area tersendiri pada die, dan pin masukan/keluaran dikelompokkan menurut fungsinya pada tepi die.
>
> Versi 16 channel dari rancangan ini telah berjalan pada perangkat keras berbasis FPGA Intel Cyclone IV. Perluasan ke 24 channel yang dimohonkan ini telah diverifikasi melalui simulasi, termasuk simulasi tingkat gerbang jalur audio ke Ethernet pada netlist hasil routing, dan belum diuji pada perangkat keras. Desain tata letak ini belum difabrikasi.
>
> Spesifikasi:
> - Ukuran Layout: 1.243,2 µm × 1.254,0 µm (luas die 1,559 mm²); luas sel standar 0,769 mm², utilisasi inti 50,6 %.
> - Teknologi: SkyWater SKY130, CMOS 130 nm, tegangan inti 1,8 V; pustaka sel standar sky130_fd_sc_hd; sintesis dan place-and-route dengan OpenLane 2.3.10.
> - Konsumsi Daya: 32,4 mW (daya internal 23,5 mW, daya switching 8,9 mW, daya bocor 1,1 µW); estimasi analisis daya pada sudut tipikal (1,8 V, 25 °C) dengan aktivitas switching default, bukan hasil pengukuran.
> - Kecepatan / Efisiensi: 24 channel × 24 bit × 96 kHz = 55,3 Mbit/s data audio dalam 12.000 paket UDP per detik, sekitar 64 % kapasitas jalur Ethernet 100 Mbit/s.
> - Jumlah Layer: enam lapisan interkoneksi di atas polisilikon, yaitu local interconnect (li1) dan lima lapisan logam (met1–met5); met4 dan met5 terutama membawa jaringan catu daya.
> - Kinerja: tidak ada pelanggaran timing setup maupun hold pada sembilan sudut proses, tegangan, dan suhu (ss 1,60 V 100 °C; tt 1,80 V 25 °C; ff 1,95 V −40 °C; masing-masing dengan parasitik minimum, nominal, dan maksimum); slack terburuk setup +4,68 ns dan hold +0,14 ns. DRC (Magic dan KLayout) 0 pelanggaran, LVS 0 kesalahan, antena 0 pelanggaran.
> - Frekuensi: clock audio 24,576 MHz, clock referensi RMII 50 MHz, clock papan 50 MHz; laju frame audio 96 kHz; bus I²C 50 kHz.
> - Routing: perutean otomatis pada li1 dan met1–met5 dengan panjang kawat total 3,35 m; 91.373 sel standar, di antaranya 11.978 flip-flop, 19.364 buffer perbaikan timing, 3.456 sel pohon clock, dan 8.349 dioda antena; 37 port (39 bit) ditambah pin catu daya.

**Under *Uraian Singkat Gambar*:**

> Gambar 1, adalah desain tata letak dari [JUDUL]: seluruh die berukuran 1.243,2 µm × 1.254,0 µm dengan semua lapisan yang digambar.
>
> Gambar 2, adalah floorplan dari [JUDUL]: setiap sel logika diwarnai menurut blok fungsional tempat sel itu ditempatkan, dengan batas area setiap blok serta posisi dan nama pin masukan/keluaran pada tepi die.
>
> Gambar 3, adalah diagram blok dari [JUDUL]: blok-blok fungsional dan hubungannya, tiga domain clock, dan seluruh pin sirkuit.
>
> Gambar 4, adalah desain logika tingkat gerbang dari satu bit keluaran penerima TDM8 (tdm8_rx): penyampel data serial, register geser, multiplekser penangkap dengan flip-flop keluarannya, dan detektor tepi LRCLK yang membangkitkan sinyal penangkap; jenis sel dan nama instans diambil dari netlist hasil routing.
>
> Gambar 5, adalah diagram skematik tingkat transistor dari dua sel pada Gambar 4, yaitu and2b_2 (detektor tepi LRCLK) dan mux2_1 (multiplekser penangkap); rangkaian transistor kedua sel ini berasal dari pustaka sel standar SkyWater SKY130.

Notes on this text:

- **Third paragraph: keep it.** It says the cells are SkyWater's public
  library and what is claimed as ours, as figure 5's notes do.
- **Fourth paragraph: keep it.** It is the rule in *The uraian* above:
  hardware for 16 channels, simulation only for 24.
- **Frekuensi Maksimum is left out.** The template's list is what the
  uraian *may* include (*dapat mencakup*), and no maximum was measured. If
  DJKI or the consultant asks for one, it can be derived per clock domain
  from the timing analysis (open decision 4 in
  [djki_forms.md](djki_forms.md)).
- Power is an estimate. The sentence says so, and must keep saying so.

### 2. `Template Gambar DTLST.doc`

Keep the template's text, including the two guidance lines *"Gambar yang
wajib ada"* and *"Gambar lainnya dapat berupa"* and the five captions, and
replace the sample picture above each caption with ours (each at the page's
text width, 15.8 cm, keeping its proportions, so figures 3-5 are 96 % of the
printed size in the table):

| Template caption | Picture | Size |
| --- | --- | --- |
| GAMBAR 1: DESAIN TATA LETAK (LAYOUT DESIGN) | `notes/figures/filing_full14_die_all.png` | full text width |
| GAMBAR 2: FLOORPLAN | `notes/figures/filing_full14_floorplan.png` | full text width (20.5 cm tall at 16.5 cm wide) |
| GAMBAR 3: DIAGRAM BLOK (BLOCK DIAGRAM/MODUL LEVEL) | `notes/figures/datasheet/filing_full14_block.png` | 100 %: 16.5 × 12.6 cm |
| GAMBAR 4: DESAIN LOGIKA (LOGIC DESIGN/GATE LEVEL) | `notes/figures/datasheet/filing_full14_logic.png` | 100 %: 16.5 × 10.0 cm |
| GAMBAR 5: DIAGRAM SKEMATIK (SCHEMATIC DIAGRAM/CIRCUIT LEVEL) | `notes/figures/datasheet/filing_full14_schematic.png` | 100 %: 16.5 × 18.2 cm, a page of its own |

Figures 3-5 carry their own NOTES and no caption: the template's caption
is their caption. If the page's text width is under 16.5 cm, shrinking
them to fit is fine. The die and floorplan images are larger than the
page. More layout plots (per layer, the 25 µm zoom) may follow as Gambar 6
onward, each with its own line under *Uraian Singkat Gambar*.

### 3. `Surat Pernyataan Kepemilikan Desain Tata Letak Sirkuit Terpadu.doc`

| In the template | Write |
| --- | --- |
| *Nama : Pendesain 1*, *Pekerjaan :*, *Alamat :* | one block per designer, `[NAMA]`, `[PEKERJAAN]`, `[ALAMAT]`; the same people in the same order in every document. Delete unused blocks and *"dst.."* |
| *kami/saya*, *saya/kami* (three places) | *saya* or *kami* |
| “JUDUL DESAIN TATA LETAK SIRKUIT TERPADU” | “[JUDUL]”, keeping the quotation marks |
| *Nama Pendesain 1*, *Nama Pendesain 2* under *PENDESAIN* | each designer's name. Each signs above their name: designer 1 over a Rp10.000 materai, where *(tanda tangan di atas materai)* is; the others without |
| *dst* and *\*catatan: materai hanya pada ttd pendesain 1 (hapus catatan ini pada surat pernyataan)* | delete |

Who to list is the owner's call. The law's *Pendesain* is "seorang atau
beberapa orang yang menghasilkan Desain Tata Letak Sirkuit Terpadu"
(UU 32/2000, Pasal 1).

### 4. `Surat Pernyataan Pengalihan Hak Atas Desain Tata Letak Sirkuit Terpadu.doc`

Only if the applicant is an institution or company and not the designers
(open decision 2).

| In the template | Write |
| --- | --- |
| designer blocks, *saya/kami*, “JUDUL …”, designers' signatures | as in the Kepemilikan |
| *(PARA) PENDESAIN* | *PENDESAIN* for one designer, *PARA PENDESAIN* for more |
| *Nama : (nama perusahaan/lembaga)*, *Alamat :* | `[NAMA LEMBAGA]`, `[ALAMAT LEMBAGA]` |
| *diwakili oleh ……… selaku …….* | *diwakili oleh [NAMA PEJABAT] selaku [JABATAN]* |
| *disebut sebagai (nama perusahaan/lembaga)* | `[NAMA LEMBAGA]` |
| *Tempat, tanggal bulan tahun* | `[KOTA], [TANGGAL]`, the month in words (*…, 16 November 2026*) |
| *UNTUK DAN ATAS NAMA, NAMA PERUSAHAAN/LEMBAGA* | the institution's name. The representative signs with its stamp (*cap*); their name goes under *Nama Jelas* |
| *\*catatan …* | delete |

### 5. `Surat Keterangan Telah Dieksploitasi Secara Komersial ….doc`: not filed

It declares the date the layout was first exploited commercially. This
layout has not been fabricated, sold or licensed, so there is no such date
and the form is left out. Confirm with DJKI or the consultant (open
decision 3 in [djki_forms.md](djki_forms.md)).

### 6. The online application

Not a template, but it asks for the same facts (UU 32/2000, Pasal 10):

- the designers' and the applicant's names, full addresses and citizenship
- the attorney (*kuasa*), with a *surat kuasa*, if a consultant files it
- the date of first commercial exploitation, left empty here

Attach the Uraian and the Gambar, the Kepemilikan, and the Pengalihan if
the applicant is not the designers. Type the title exactly as in the
documents.

**Before filing, check:** the title and the list of designers are
identical everywhere, and all five figures and every number come from the
same run.

### If `full12` is filed

| Item | `full14` (text above) | `full12` |
| --- | --- | --- |
| Setup / hold slack | +4,68 ns / +0,14 ns | +5,97 ns / +0,16 ns |
| Power: total, internal, switching | 32,4 / 23,5 / 8,9 mW | 32,6 / 23,7 / 8,9 mW |
| Standard-cell area | 0,769 mm² | 0,768 mm² |
| Cells; timing-repair buffers; clock tree; antenna diodes | 91.373; 19.364; 3.456; 8.349 | 91.257; 19.263; 3.461; 8.329 |
| Routed wire | 3,35 m | 3,30 m |
| End of the third paragraph | *…dan pin masukan/keluaran dikelompokkan menurut fungsinya pada tepi die.* | *…dan setiap pin masukan/keluaran ditempatkan di tepi die di dekat blok yang terhubung dengannya.* |
| Gambar 1-2 | `filing_full14_die_all.png`, `filing_full14_floorplan.png` | `filing_full12_die_all.png`, `filing_full12_floorplan.png` |
| Gambar 3-5 | `datasheet/filing_full14_*.png` | `~/tools/wave-venv/bin/python tb/filing_diagrams_ds.py notes/figures/datasheet full12` writes `datasheet/filing_full12_*.png`. The cells in figures 4-5 have the same instance names and types in both routed netlists (checked 2026-11-09), so only the run named in the notes changes |

Everything else is the same in both: the die size, technology, clocks,
layers, 11.978 flip-flops, 37 ports, DRC/LVS/antenna 0, and the figure
lines.

## Archive

The GDSII is in git. The run directory `runs/full12/` (logs showing the
layout built from our sources) is about 4 GB and not in git; keep a dated
copy with the repository at the commit that records `full12`.
