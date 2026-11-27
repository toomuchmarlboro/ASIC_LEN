# gds — the layout

The current layout's GDSII, compressed with `gzip -9 -n` (no name or timestamp
in the header, so the same layout always gives the same bytes). KLayout opens
`.gds.gz` directly: **File > Open**, then load the sky130A layer properties
(`notes/klayout.md`).

The run directories themselves stay out of git (`runs/` is gitignored); this
file is what to keep. It is checked two ways: it decompresses to the run's own
GDSII, byte for byte, and recompressing that GDSII reproduces the file.

```bash
gzip -9 -n -c chip24/runs/chip24t/56-uatr-klayoutstreamout/chip_top.klayout.gds > gds/chip_top_chip24t.gds.gz
gunzip -c gds/chip_top_chip24t.gds.gz | sha256sum    # must equal the GDS sha256 below
```

`chip24t` has no `final/` directory (OpenLane exits 2 on the max_tt hold
check), so the source is the KLayout stream-out step, the stream that the
KLayout DRC and XOR checks ran on.

| File | Run | `.gds.gz` sha256 | GDS sha256 (decompressed) | Signoff |
| --- | --- | --- | --- | --- |
| `chip_top_chip24t.gds.gz` | `chip24t`, 2026-11-18 | `b7aa61e0efd3aff43b6f6a09e968852042cbe1f7a2afa50ba54e334d0fb9b307` | `0361e19662fd653d89d16ef1b1f1a1bcb406a6c2e56719de1be8ec60108a893b` | KLayout DRC 0, LVS 0, XOR 0, nom_tt timing met; open items in `notes/drc.md` R1-R3 (8 Magic met2.3b at two east pads, 1 antenna net, ss setup and ff/max_tt hold). Second filing (`notes/filing24.md`) |

Earlier layouts (`full1`-`full14`, `core17`, and `chip8`, the layout filed on
2026-11-09) were removed from this folder on 2026-11-27. They remain in git
history; restore one with
`git checkout 9ada60f -- gds/chip_top_chip8.gds.gz` (or the file's name).
Their sha256 values are in this file's history.

Run records: `notes/runs.md`. Which one is filed: `notes/provenance.md`.
