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
# the pad-ring chip: chip/runs/<tag>/final/gds/chip_top.gds -> gds/chip_top_<tag>.gds.gz
gunzip -c gds/top_system_<tag>.gds.gz | sha256sum    # must equal the GDS sha256 below
```

| File | Run | `.gds.gz` sha256 | GDS sha256 (decompressed) | Signoff |
| --- | --- | --- | --- | --- |
| `top_system_full1.gds.gz` | `full1`, 2026-10-26 | `e61bd48892cfed6ef7412ec83c8bc08ab74bc4860f3c254d494ccda9bc5d7352` | `6275b5aa3561a7daa906dfeeb401cf4549d96a999aa6287e35c35ee825674c97` | DRC 0, LVS 0, **antenna 18 nets** |
| `top_system_full2.gds.gz` | `full2`, 2026-10-26 | `3524d1b66176da700da8a4196a710ac5348636e7934deb1af3b0382cef34030d` | `6a6ca148ddf73ee2c7fe60b9833fee345903b5b71fbe4ebeb765e56092f21049` | DRC 0, LVS 0, **antenna 7 nets** |
| `top_system_full3.gds.gz` | `full3`, 2026-10-26 | `e2c9b191f1cb26768a468ce0e21a341c1ca3f1f7f778a18e7e537f31d174cbc6` | `b7669b6fadae42a6bb49f427dd71e30ad2fb0d7d0f29e7364554e53d1496e0b9` | DRC 0, LVS 0, **antenna 20 nets** |
| `top_system_full4.gds.gz` | `full4`, 2026-10-26 | `d8256a82bfb26cc4b15772e0b72265a82659a624bb11a790b211d6d00d7c19d3` | `71ef7c85a45f2fd1804a31c4ec812f0a8e809bcb7a51569923cef94b1ef0bed8` | DRC 0, LVS 0, **antenna 51 nets** |
| `top_system_full7.gds.gz` | `full7`, 2026-10-28 | `021425f36a29e1372857f0850d161c97bf46b7052ce74470700477c0fdf55a2d` | `e12d166c22d156a531f3c746e54fa0e531d724973f890caf86a46dcda9d58d15` | DRC 0, LVS 0, antenna 0: 16-channel reference, not filed |
| `top_system_full8.gds.gz` | `full8`, 2026-10-28 | `660a68b04d41062ead83d0177264a2ce2c9f40ba20b13e9eab857d29c7a98555` | `0e2d83b3ed1cade7071df3c6f91f46b90d17bebe54488c6c522f68273bfe4b9a` | DRC 0, LVS 0, antenna 0: 24 channels, unfenced; superseded by `full12` |
| `top_system_full12.gds.gz` | `full12`, 2026-10-29 | `5740981b645fc2d4e0aa9bcb5041c31735845430d7149e399b83f84ace8cd3f6` | `4e748585acc2f9aabb7813c8ff3f0b4cd8a941370a528cadcecb268e64e14f9e` | DRC 0, LVS 0, antenna 0: **24 channels, blocks fenced: the filed layout** |
| `top_system_full14.gds.gz` | `full14`, 2026-11-08 | `863523517abdcb91da775d7363f3ff40c35deab15057423c5fa6f74b778b8075` | `1f16b61541c699ad887ed327cd0e074c7cca27d9e235284997eb5bd96e8a8374` | DRC 0, LVS 0, antenna 0, XOR 0: as `full12`, pins by function; candidate for filing (`notes/filing.md`) |
| `top_system_core17.gds.gz` | `core17`, 2026-11-08 | `d2b8f8a80f74a852130b1e95dd86d5d059b7aba788e2f4971b056a14dde8b04a` | `b6e5ac2d4c5bc8fd9561ab15089a29a4136a6ccb7e055cedab8574064166d3b6` | DRC 0, LVS 0, antenna 0, XOR 0: the core of the pad-ring chip (met4 and below) |
| `chip_top_chip8.gds.gz` | `chip8`, 2026-11-08 | `b51082412fd53be3a4ec871455bbdabc509aaf058a1965c1f0335e93046d640d` | `8949b5ed53763930329043cda08932129a8acd3be261e9093df4cb42eab3e111` | KLayout DRC 0, Magic DRC 0, LVS 0, XOR 0, antenna 0, chip-level timing met, no electrical-rule warnings: `core17` in an I/O ring of SkyWater's pad cells; **the filed layout** from 2026-11-09 (`notes/filing.md`, `notes/padring.md`) |

Run records: `notes/runs.md`. Which one is filed: `notes/provenance.md`.
