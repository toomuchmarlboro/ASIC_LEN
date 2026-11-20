# filing24 — DTLST text and figures of the second filing, run `chip24t`

The second filing is run **`chip24t`** (accepted by the owner 2026-11-18 as
"working in simulation, except antenna"): three hardened decimator macros
(`decimpoly1`), the flat standard-cell logic in fenced blocks and the
ring-oscillator clock monitor, inside an I/O ring of SkyWater's pad cells. Die
5 724 × 3 104 µm. Numbers: [results.md](results.md) ("Second filing"); checks
and open items: [drc.md](drc.md) (R1-R3); run record: [runs.md](runs.md).

This file holds the text that `tb/fill_filing_forms.py` puts into the DJKI
templates for this run, in the same layout as [filing.md](filing.md) (whose
text is `chip8`'s, the first filing). Everything about the forms themselves,
which ones are submitted, the owner's placeholders and the signing rules, is in
[filing.md](filing.md) and [djki_forms.md](djki_forms.md) and is the same for
this filing.

Filled copies: `filing_templates/filled/chip24t/`, made by

```bash
cd filing_templates && D=$(mktemp -d)
~/tools/nix-portable nix-shell -p libreoffice --run "export DBUS_SESSION_BUS_ADDRESS=unix:path=$D/none; \
  soffice -env:UserInstallation=file://$D/profile --headless --convert-to docx --outdir $D/docx \
  'Template Uraian DTLST.doc' 'Template Gambar DTLST.doc' \
  'Surat Pernyataan Kepemilikan Desain Tata Letak Sirkuit Terpadu.doc' \
  'Surat Pernyataan Pengalihan Hak Atas Desain Tata Letak Sirkuit Terpadu.doc' \
  'Surat Keterangan Telah Dieksploitasi Secara Komersial Desain Tata Letak Sirkuit Terpadu.doc'"
cd .. && ~/tools/wave-venv/bin/python tb/fill_filing_forms.py $D/docx filing_templates/filled/chip24t chip24t
```

Figures 3-5: `python tb/filing_diagrams24_ds.py notes/figures/datasheet chip24t`.
Figure 2 and the power plan (Gambar 6):
`python tb/floorplan_chip24.py chip24/runs/chip24t/23-uatr-createfences/chip_top.def chip24/floorplan.json <sky130_ef_io.lef> runs/decimpoly1/final/lef/decimator.lef notes/figures/padring_chip24t chip24t`.
The layer plots and zooms (`padring_chip24t_die_*`, `_corezoom_*`, `_zoom_*`)
were rendered on 2026-11-18 from the run's GDSII with `tb/render_filing.py`.

**Open for the owner before filing:**

- The title below is a draft. It must differ from the first filing's and be
  identical in every document.
- Gambar 17-18 (corner zoom): the window size used on 2026-11-18 was not
  recorded, so the caption gives no size. Re-render with known `ZOOM_UM`,
  `ZX_UM`, `ZY_UM` if a size is wanted in the caption.
- The *Kinerja* item states the open items R1-R3 of [drc.md](drc.md) (Magic
  `met2.3b`, one antenna net, timing outside the typical corner). Keep or
  shorten with the consultant; do not drop them.

**Working title** (draft, 2026-11-20, not confirmed by the owner):

> SIRKUIT TERPADU AKUISISI AKUSTIK BAWAH AIR 24 CHANNEL DENGAN DESIMASI DIGITAL, PEMANTAU CLOCK, DAN ANTARMUKA ETHERNET UDP/IP

**Under *Uraian Desain Tata Letak Sirkuit Terpadu*:**

> [JUDUL] merupakan desain tata letak sirkuit terpadu digital untuk akuisisi data akustik bawah air 24 channel, penurunan laju sampel (desimasi) data tersebut, dan pengiriman hasilnya melalui jaringan Ethernet. Sirkuit membangkitkan sinyal frame TDM (LRCLK, 96 kHz) dan meneruskan clock bit (BCLK) ke enam ADC audio ADAU1978, lalu menerima data keenam ADC tersebut melalui tiga jalur serial TDM8 (dua ADC per jalur). Data diurai menjadi 24 channel 24 bit dengan laju sampel 96 kHz, lalu diturunkan laju sampelnya menjadi 24 kHz oleh tiga desimator 8 channel, masing-masing berupa dua tahap filter digital halfband polifase yang menurunkan laju sampel dengan faktor 2 per tahap. Hasilnya disusun ke dalam paket UDP/IP dengan muatan 602 byte (delapan frame audio per paket, 3.000 paket per detik) dan dikirim melalui antarmuka RMII ke PHY Ethernet 100 Mbit/s. Sirkuit juga mengonfigurasi keenam ADC melalui dua bus I²C, menerima paket UDP perintah untuk mengatur penguatan (gain) ADC dan menyalakan catu phantom 48 V, menjawab permintaan ARP, mengatur urutan pelepasan reset ADC dan PHY serta penyalaan catu +15 V dan +48 V, menyalakan LED indikator, dan memantau ketiga clock eksternal dengan pemantau clock berbasis osilator cincin di dalam chip.
>
> Rancangan memiliki tiga domain clock eksternal yang saling asinkron: clock audio 24,576 MHz, clock referensi RMII 50 MHz, dan clock papan 50 MHz. Data audio berpindah dari domain clock audio ke domain clock Ethernet melalui FIFO dua-clock berkapasitas 1.024 × 8 bit dengan pointer berkode Gray. Domain keempat dibangkitkan di dalam chip oleh osilator cincin yang tersusun dari satu sel NAND2 dan 24 sel tunda; dengan clock ini pemantau clock menghitung tepi setiap clock eksternal dalam jendela 256 siklus dan melaporkan pada tiga pin keluaran apakah clock tersebut berjalan, serta mengeluarkan frekuensi osilator dibagi 256 pada pin keempat.
>
> Tata letak disusun dari sel standar pustaka sumber terbuka SkyWater sky130_fd_sc_hd dan, untuk ring I/O, sel pad sky130_fd_io dan sky130_ef_io dari PDK SkyWater (lisensi Apache-2.0), yang dipakai tanpa perubahan dan bukan merupakan ciptaan sendiri. Yang dimohonkan adalah tata letak inti, yaitu arsitektur sirkuit; tata letak makro desimator yang dirancang satu kali dan ditempatkan tiga kali; penempatan dan perutean (routing) seluruh sel logikanya; osilator cincin; dan penempatan inti itu di dalam ring I/O: ketiga makro desimator berdiri berdampingan, blok penerima dan pengatur audio ditempatkan dalam satu baris di atas makro tersebut, blok FIFO dan Ethernet dalam satu kolom di sisi barat, setiap blok fungsional di dalam area tersendiri, dan pad dikelompokkan menurut fungsinya pada tepi die.
>
> Versi 16 channel tanpa desimasi dari rancangan ini telah berjalan pada perangkat keras berbasis FPGA Intel Cyclone IV. Versi 24 channel dengan desimasi dan pemantau clock yang dimohonkan ini telah diverifikasi melalui simulasi, termasuk simulasi tingkat gerbang pada netlist hasil routing, dan belum diuji pada perangkat keras; frekuensi osilator cincin diperkirakan dari analisis timing statis dan tidak diukur. Desain tata letak ini belum difabrikasi.
>
> Spesifikasi:
> - Ukuran Layout: 5.724 µm × 3.104 µm (luas die 17,767 mm², termasuk ring I/O); area inti 13,724 mm²; tiga makro desimator masing-masing 1.500 µm × 2.000 µm (3,0 mm²); luas sel standar di luar makro 1,059 mm²; utilisasi inti termasuk makro 73,3 %.
> - Teknologi: SkyWater SKY130, CMOS 130 nm, tegangan inti 1,8 V; pustaka sel standar sky130_fd_sc_hd dan pustaka sel I/O sky130_fd_io/sky130_ef_io; sintesis dan place-and-route dengan OpenLane 2.3.10.
> - Konsumsi Daya: sekitar 392 mW, yaitu 193,9 mW untuk tingkat chip (daya internal 142,2 mW, daya switching 51,7 mW, daya bocor 5,7 µW) ditambah 66,0 mW untuk setiap makro desimator dari analisis daya makro tersebut; estimasi analisis daya pada sudut tipikal (1,8 V, 25 °C) dengan aktivitas switching default, bukan hasil pengukuran; konsumsi daya pad I/O tidak dimodelkan.
> - Kecepatan / Efisiensi: 24 channel × 24 bit × 24 kHz = 13,8 Mbit/s data audio setelah desimasi (dari 55,3 Mbit/s pada 96 kHz) dalam 3.000 paket UDP per detik, sekitar 16 % kapasitas jalur Ethernet 100 Mbit/s.
> - Jumlah Layer: enam lapisan interkoneksi di atas polisilikon, yaitu local interconnect (li1) dan lima lapisan logam (met1–met5); makro desimator dirutekan pada li1 dan met1–met4; tingkat chip dirutekan pada li1 dan met1–met5, dengan met4 dan met5 terutama untuk jaringan catu daya. Rencana catu daya diperlihatkan pada Gambar 6 dan setiap lapisan pada Gambar 7–14.
> - Kinerja: pada sudut tipikal (tt 1,80 V 25 °C, parasitik nominal) tidak ada pelanggaran timing setup maupun hold; slack terburuk setup +5,808 ns dan hold +0,020 ns. Pada sudut lain tercatat pelanggaran: setup hingga −6,18 ns pada sudut ss (1,60 V 100 °C), dan hold hingga −2,36 ns pada jalur pad I/O sudut ss serta hingga −0,30 ns pada sudut ff. DRC KLayout dengan deck manufaktur SkyWater pada seluruh GDSII 0 pelanggaran; DRC Magic 8 pelanggaran met2.3b pada dua pad di sisi timur yang tidak dilaporkan oleh KLayout, ditambah 7 pelanggaran nwell.4 di dalam sel pad 3,3 V milik SkyWater; LVS 0 kesalahan; XOR 0; antena 1 net (1,40 kali batas). Perilaku fungsional diperlihatkan oleh diagram pewaktuan hasil simulasi pada Gambar 19–23.
> - Frekuensi: clock audio 24,576 MHz, clock referensi RMII 50 MHz, clock papan 50 MHz; osilator cincin sekitar 40 MHz (estimasi); laju frame audio 96 kHz pada masukan dan 24 kHz setelah desimasi; bus I²C 50 kHz.
> - Routing: perutean otomatis dengan panjang kawat total tingkat chip 6,69 m; tingkat chip memuat 140.187 sel standar, di antaranya 12.021 flip-flop, 26.045 buffer perbaikan timing, 2.485 sel pohon clock, dan 8.946 dioda antena; setiap makro desimator memuat 245.272 sel; ring I/O terdiri dari 49 pad (33 pad sinyal: 10 masukan, 18 keluaran, 5 dua arah; 16 pad catu daya), 4 pad pojok, dan sel pengisi ring.

**Under *Uraian Singkat Gambar*:**

> Gambar 1, adalah desain tata letak dari [JUDUL]: seluruh die berukuran 5.724 µm × 3.104 µm dengan ring I/O dan semua lapisan yang digambar.
>
> Gambar 2, adalah floorplan dari [JUDUL]: ring I/O dengan nama setiap pad, tiga makro desimator, dan batas area setiap blok fungsional inti.
>
> Gambar 3, adalah diagram blok dari [JUDUL]: blok-blok fungsional dan hubungannya, tiga makro desimator, pemantau clock, empat domain clock, dan seluruh pin, yang pada chip menjadi pad ring I/O.
>
> Gambar 4, adalah desain logika tingkat gerbang dari pemantau clock: osilator cincin (satu nand2_1 dan 24 dlygate4sd3_1) dan jalur pendeteksi hilangnya clock audio; jenis sel dan nama instans diambil dari netlist hasil routing.
>
> Gambar 5, adalah diagram skematik tingkat transistor dari dua sel osilator cincin pada Gambar 4, yaitu nand2_1 dan dlygate4sd3_1; rangkaian transistor kedua sel ini berasal dari pustaka sel standar SkyWater SKY130.

**Extra figures, Gambar 6-23**, after Gambar 5, each picture above its caption:

| Gambar | Printed caption | File |
| --- | --- | --- |
| 6 | GAMBAR 6: RENCANA CATU DAYA (POWER PLAN) | `notes/figures/padring_chip24t_power.png` |
| 7 | GAMBAR 7: LAPISAN POLISILIKON (POLYSILICON LAYER) | `notes/figures/padring_chip24t_die_poly.png` |
| 8 | GAMBAR 8: LAPISAN LOCAL INTERCONNECT (LI1) | `notes/figures/padring_chip24t_die_li1.png` |
| 9 | GAMBAR 9: LAPISAN LOGAM 1 (MET1) | `notes/figures/padring_chip24t_die_met1.png` |
| 10 | GAMBAR 10: LAPISAN LOGAM 2 (MET2) | `notes/figures/padring_chip24t_die_met2.png` |
| 11 | GAMBAR 11: LAPISAN LOGAM 3 (MET3) | `notes/figures/padring_chip24t_die_met3.png` |
| 12 | GAMBAR 12: LAPISAN LOGAM 4 (MET4) | `notes/figures/padring_chip24t_die_met4.png` |
| 13 | GAMBAR 13: LAPISAN LOGAM 5 (MET5) | `notes/figures/padring_chip24t_die_met5.png` |
| 14 | GAMBAR 14: LAPISAN PERANTI (DEVICE LAYERS) | `notes/figures/padring_chip24t_die_cells.png` |
| 15 | GAMBAR 15: PERBESARAN 25 µm × 25 µm DI PUSAT DIE, SEMUA LAPISAN (ZOOM AT THE DIE CENTRE, ALL LAYERS) | `notes/figures/padring_chip24t_corezoom_all.png` |
| 16 | GAMBAR 16: PERBESARAN 25 µm × 25 µm DI PUSAT DIE, LAPISAN PERANTI (ZOOM, DEVICE LAYERS) | `notes/figures/padring_chip24t_corezoom_cells.png` |
| 17 | GAMBAR 17: PERBESARAN DI SUDUT RING I/O, SEMUA LAPISAN (ZOOM AT THE I/O RING CORNER, ALL LAYERS) | `notes/figures/padring_chip24t_zoom_all.png` |
| 18 | GAMBAR 18: PERBESARAN DI SUDUT RING I/O, LAPISAN PERANTI (ZOOM, DEVICE LAYERS) | `notes/figures/padring_chip24t_zoom_cells.png` |
| 19 | GAMBAR 19: DIAGRAM PEWAKTUAN PENERIMA TDM8 (TIMING DIAGRAM) | `notes/figures/datasheet/tdm8_rx_overview.png` |
| 20 | GAMBAR 20: DIAGRAM PEWAKTUAN BATAS FRAME TDM8_RX (TIMING DIAGRAM, ZOOM) | `notes/figures/datasheet/tdm8_rx_capture_zoom.png` |
| 21 | GAMBAR 21: DIAGRAM PEWAKTUAN FIFO DUA-CLOCK (TIMING DIAGRAM) | `notes/figures/datasheet/fifo_fill_drain.png` |
| 22 | GAMBAR 22: DIAGRAM PEWAKTUAN PENGISIAN FIFO (TIMING DIAGRAM, ZOOM) | `notes/figures/datasheet/fifo_fill_zoom.png` |
| 23 | GAMBAR 23: DIAGRAM PEWAKTUAN PENGOSONGAN FIFO (TIMING DIAGRAM, ZOOM) | `notes/figures/datasheet/fifo_drain_zoom.png` |

The timing diagrams are the same five as in the first filing: `tdm8_rx` and the
FIFO are unchanged in `chip24t`. No timing diagram of the decimator or the
clock monitor is in the data-sheet set yet.

**Extra figure lines**, under *Uraian Singkat Gambar* after Gambar 5:

> Gambar 6, adalah rencana catu daya dari [JUDUL]: pad catu inti, cincin catu inti pada met4/met5, strap catu met4 vertikal dan met5 horizontal di atas seluruh inti, dan makro desimator yang tersambung ke strap tersebut.
>
> Gambar 7, adalah lapisan polisilikon dari [JUDUL]: gerbang transistor seluruh sel standar, makro desimator, dan sel pad I/O.
>
> Gambar 8, adalah lapisan local interconnect (li1) dari [JUDUL]: penghubung lokal di dalam sel dan antarsel yang berdekatan.
>
> Gambar 9, adalah lapisan logam 1 (met1) dari [JUDUL]: rel catu daya sel standar dan jalur sinyal.
>
> Gambar 10, adalah lapisan logam 2 (met2) dari [JUDUL]: jalur sinyal.
>
> Gambar 11, adalah lapisan logam 3 (met3) dari [JUDUL]: jalur sinyal dan sambungan catu pad.
>
> Gambar 12, adalah lapisan logam 4 (met4) dari [JUDUL]: jalur sinyal, strap catu daya vertikal tingkat chip dan makro, dan cincin catu inti.
>
> Gambar 13, adalah lapisan logam 5 (met5) dari [JUDUL]: strap catu daya horizontal tingkat chip, cincin catu inti, pad bond ring I/O, dan sejumlah kecil jalur sinyal.
>
> Gambar 14, adalah lapisan peranti dari [JUDUL]: sumur (well), difusi, polisilikon, dan implan; transistor seluruh sel inti, makro desimator, dan ring I/O.
>
> Gambar 15, adalah perbesaran 25 µm × 25 µm di pusat die dari [JUDUL], di dalam makro desimator B, semua lapisan: sel standar individual dan perutean di antaranya.
>
> Gambar 16, adalah perbesaran yang sama dengan Gambar 15, hanya lapisan peranti dan li1.
>
> Gambar 17, adalah perbesaran di sudut kiri bawah die dari [JUDUL], semua lapisan: sel pojok, bus ring, pad, cincin catu inti, dan tepi inti.
>
> Gambar 18, adalah perbesaran yang sama dengan Gambar 17, hanya lapisan peranti dan li1.
>
> Gambar 19, adalah diagram pewaktuan hasil simulasi penerima TDM8 (tdm8_rx) dengan pola uji tiga frame: keluaran 192 bit dari acuan VHDL, RTL, dan netlist hasil routing menangkap nilai yang sama.
>
> Gambar 20, adalah perbesaran batas frame pada Gambar 19: LRCLK naik pada 21.036,7 ns dan latch keluaran 192 bit diperbarui pada 21.097,8 ns.
>
> Gambar 21, adalah diagram pewaktuan hasil simulasi FIFO dua-clock (uji unit berkedalaman 8 agar terbaca; chip memakai kedalaman 1.024): FIFO diisi hingga penuh lalu dikosongkan hingga kosong.
>
> Gambar 22, adalah perbesaran pengisian FIFO: satu bit pointer berkode Gray berubah pada tiap penulisan, dan sinyal penuh (wrfull) naik ketika FIFO penuh.
>
> Gambar 23, adalah perbesaran pengosongan FIFO: keluaran data terdaftar satu clock baca setelah permintaan baca, dan sinyal kosong (rdempty) naik ketika FIFO kosong.

## Where each number comes from

| Item | Source |
| --- | --- |
| Die, core, utilisation, cell counts, wire length | `chip24/runs/chip24t/72-misc-reportmanufacturability/state_out.json` metrics |
| Cells per decimator macro, macro power 66.0 mW | [results.md](results.md), run `decimpoly1` |
| Chip power 193.9 mW and its split | `chip24/runs/chip24t/54-openroad-stapostpnr/nom_tt_025C_1v80/power.rpt` |
| Timing per corner | [drc.md](drc.md) R3 |
| DRC, LVS, XOR, antenna | [drc.md](drc.md), [runs.md](runs.md) `chip24t` |
| Pads: 10 in, 18 out, 5 bidirectional, 16 supply | `chip24/chip_top.v`, `chip24/pins.json` |
| Ring oscillator about 40 MHz | [clkmon.md](clkmon.md): typical-corner liberty estimate, SDC declares 25 ns |
| Ethernet load 16 % | 3 000 frames/s × (602 + 8 + 20 + 14 + 4 + 8 + 12) bytes × 8 = 16.0 Mbit/s |
