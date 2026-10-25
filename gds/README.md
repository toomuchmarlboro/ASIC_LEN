# gds — the layouts, one per full-chip run

Each full-chip OpenLane run's final GDSII, compressed with `gzip -9 -n` (no
name or timestamp in the header, so the same layout always gives the same
bytes). KLayout opens `.gds.gz` directly: **File > Open**, then load the
sky130A layer properties (`notes/klayout.md`).

The run directories themselves stay out of git (`runs/` is about 2 GB per
run); these files are what to keep. Every file is checked two ways: it
decompresses to the run's own GDSII, byte for byte, and recompressing that
GDSII reproduces the file.

```bash
gzip -9 -n -c runs/<tag>/final/gds/top_system.gds > gds/top_system_<tag>.gds.gz
gunzip -c gds/top_system_<tag>.gds.gz | sha256sum    # must equal the GDS sha256 below
```

| File | Run | `.gds.gz` sha256 | GDS sha256 (decompressed) | Signoff |
| --- | --- | --- | --- | --- |
| `top_system_full1.gds.gz` | `full1`, 2026-10-26 | `e61bd48892cfed6ef7412ec83c8bc08ab74bc4860f3c254d494ccda9bc5d7352` | `6275b5aa3561a7daa906dfeeb401cf4549d96a999aa6287e35c35ee825674c97` | DRC 0, LVS 0, **antenna 18 nets** |

Run records: `notes/runs.md`. Which one is filed: `notes/provenance.md`.
