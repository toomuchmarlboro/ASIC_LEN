#!/usr/bin/env python3
"""Fill the DJKI templates with the text of notes/filing.md ("Filling in the DJKI
documents"): the title, the Uraian (with each figure's picture under its line), the Gambar pictures (figures 1-5 in the
template's own slots, then the extra figures after them) and the title in the
ownership statement; the forms that need nothing else (Pengalihan, the commercial-
exploitation statement, the two licence-recording forms) get the title only. Only text and pictures are put in; the templates'
paragraphs, fonts, spacing and page set-up are left as they are.

  python tb/fill_filing_forms.py <docx_dir> <out_dir> [tag]

<docx_dir> holds the templates converted from .doc to .docx, which needs
LibreOffice (a nix-portable one works, see notes/filing.md):

  soffice --headless --convert-to docx --outdir <docx_dir> \
      "filing_templates/Template Uraian DTLST.doc" \
      "filing_templates/Template Gambar DTLST.doc" \
      "filing_templates/Surat Pernyataan Kepemilikan Desain Tata Letak Sirkuit Terpadu.doc" \\
      "filing_templates/Surat Pernyataan Pengalihan Hak Atas Desain Tata Letak Sirkuit Terpadu.doc" \\
      "filing_templates/Surat Keterangan Telah Dieksploitasi Secara Komersial Desain Tata Letak Sirkuit Terpadu.doc"

tag names the filed run (default chip8; full14 and chip24t also known) and picks
figures 1-5. The text and the extra figures come from notes/filing.md (chip8's,
figures 6-22) or, for chip24t, the second filing, from notes/filing24.md (figures
6-23); for another run change them there first (table "If another run is
filed"). What this
leaves empty is the owner's: the designers'
name, occupation and address, and the Pengalihan, which only an institution as
applicant needs.
"""
import copy
import re
import sys
import zipfile
from pathlib import Path

import docx
from docx.text.paragraph import Paragraph

ROOT = Path(__file__).resolve().parent.parent
FIGDIR = ROOT / "notes" / "figures"
FILING = ROOT / "notes" / "filing.md"

URAIAN = "Template Uraian DTLST"
GAMBAR = "Template Gambar DTLST"
KEPEMILIKAN = "Surat Pernyataan Kepemilikan Desain Tata Letak Sirkuit Terpadu"

TEXT_WIDTH_EMU = 5_700_000          # a little under the 159.2 mm text width


# ---- the text, from notes/filing.md ----------------------------------------

def quote_after(text, marker):
    """Lines of the first block quote after marker, '> ' removed."""
    lines = text[text.index(marker):].split("\n")[1:]
    out, started = [], False
    for ln in lines:
        if ln.startswith(">"):
            started = True
            out.append(ln[1:].strip())
        elif started:
            break
    return out


def groups(lines):
    """Split on empty lines."""
    out, cur = [], []
    for ln in lines:
        if ln:
            cur.append(ln)
        elif cur:
            out.append(cur)
            cur = []
    if cur:
        out.append(cur)
    return out


def read_text(filing=FILING):
    md = filing.read_text(encoding="utf-8")
    title = " ".join(quote_after(md, "**Working title**")).strip()
    sub = lambda s: s.replace("[JUDUL]", title)
    gs = groups(quote_after(md, "**Under *Uraian Desain Tata Letak Sirkuit Terpadu*:**"))
    paras = [sub(" ".join(g)) for g in gs if g[0] != "Spesifikasi:"]
    spec_group = [g for g in gs if g[0] == "Spesifikasi:"][0]
    specs = {}
    for ln in spec_group[1:]:
        label, value = ln[2:].split(": ", 1)          # "- Label: value"
        specs[label] = value
    figs = [sub(" ".join(g)) for g in
            groups(quote_after(md, "**Under *Uraian Singkat Gambar*:**"))]
    assert len(paras) == 4 and len(specs) == 8 and len(figs) == 5, (len(paras), len(specs), len(figs))
    extra_lines = [sub(" ".join(g)) for g in groups(quote_after(md, "**Extra figure lines**"))]
    extras = []                                         # (caption, picture path)
    tbl = md[md.index("| Gambar | Printed caption | File |"):].split("\n")[2:]
    for ln in tbl:
        if not ln.startswith("|"):
            break
        _, n, cap, f, _ = [c.strip() for c in ln.split("|")]
        extras.append((cap, ROOT / f.strip("`")))
    assert len(extras) == len(extra_lines) >= 1, (len(extras), len(extra_lines))
    for n, (cap, path) in enumerate(extras, 6):
        assert cap.startswith(f"GAMBAR {n}:") and extra_lines[n - 6].startswith(f"Gambar {n},"), n
        assert path.is_file(), path
    return title, paras, specs, figs, extra_lines, extras


# ---- helpers ----------------------------------------------------------------

def replace_in_paragraph(par, old, new):
    """Replace old by new across runs, keeping the first affected run's format."""
    runs = par.runs
    full = "".join(r.text for r in runs)
    i = full.index(old)
    j = i + len(old)
    pos = 0
    first = True
    for r in runs:
        a, b = pos, pos + len(r.text)
        pos = b
        if b <= i or a >= j:
            continue
        keep_l = r.text[: max(i - a, 0)]
        keep_r = r.text[min(j - a, len(r.text)):]
        r.text = keep_l + (new if first else "") + keep_r
        first = False


def clone_after(par, text):
    """Copy of par (same formatting) right after it, with text in its first run."""
    new = copy.deepcopy(par._p)
    par._p.addnext(new)
    p = Paragraph(new, par._parent)
    for r in p.runs[1:]:
        r._r.getparent().remove(r._r)
    p.runs[0].text = text
    return p


# ---- Uraian -----------------------------------------------------------------

URAIAN_MAX_W = 5_040_000            # the pictures in the uraian: at most 14.0 cm wide
URAIAN_MAX_H = 5_580_000            # and 15.5 cm tall


def add_picture_after(par, pic):
    """A picture paragraph right after par, centred, single-spaced (the template's
    lines are 1.5-spaced, which would pad the picture)."""
    from docx.enum.text import WD_ALIGN_PARAGRAPH
    from docx.shared import Emu, Pt
    w, h = png_size(pic)
    width = min(URAIAN_MAX_W, round(URAIAN_MAX_H * w / h))
    new = copy.deepcopy(par._p)
    par._p.addnext(new)
    p = Paragraph(new, par._parent)
    for r in list(p.runs):
        r._r.getparent().remove(r._r)
    p.alignment = WD_ALIGN_PARAGRAPH.CENTER
    pf = p.paragraph_format
    pf.keep_with_next = False
    pf.line_spacing = 1.0
    pf.space_before, pf.space_after = Pt(6), Pt(12)
    p.add_run().add_picture(str(pic), width=Emu(width), height=Emu(round(width * h / w)))


def fill_uraian(src, dst, title, paras, specs, figs, extra_lines, pics):
    d = docx.Document(str(src))
    P = d.paragraphs
    p_title, p_desc = P[2], P[5]
    assert p_title.text.startswith("JUDUL DESAIN") and p_desc.text.startswith("(Judul")
    items = {p.text: p for p in P[8:16]}
    gl = [P[33], P[34], P[35]]
    assert gl[0].text.startswith("Gambar 1,") and gl[2].text.startswith("Gambar 3,")

    p_title.runs[0].text = title

    # The template leaves 16 empty paragraphs as room to type, between the
    # specification list and "Uraian Singkat Gambar". With the text in, they only
    # push that heading away from its lines onto the next page: keep one.
    spacers = P[18:32]
    assert all(not p.text and not p.runs[0].text for p in spacers) and P[32].text.startswith("Uraian Singkat")
    for p in spacers:
        p._p.getparent().remove(p._p)
    # The template's figure lines are "keep with next", so they move to the next
    # page as one block; the heading, which was not, stayed behind. It goes with them.
    P[32].paragraph_format.keep_with_next = True

    # the description: the template's paragraph, then copies of it; each ends with
    # the line break the template's paragraph ends with, which is its spacing
    p_desc.runs[0].text = paras[0] + "\n"
    last = p_desc
    for t in paras[1:]:
        last = clone_after(last, t + "\n")

    # the specification list: the value goes after each item's label
    for label, p in items.items():
        key = [k for k in specs if label.startswith(k)]
        assert len(key) == 1, label
        p.runs[0].text = label + ": " + specs[key[0]]

    # the one-line figure descriptions
    head, tail = figs[0].split(title, 1)               # "Gambar 1, ... dari " | ": ..."
    r0, r1 = gl[0].runs[0], gl[0].runs[1]
    r0.text = head
    r1.text = title                                     # the template's italic placeholder
    tail_run = copy.deepcopy(r0._r)
    r1._r.addnext(tail_run)
    from docx.text.run import Run
    Run(tail_run, gl[0]).text = tail
    gl[1].runs[0].text = figs[1]
    gl[2].runs[0].text = figs[2]
    nxt = gl[2]
    fig_pars = list(gl)
    for t in figs[3:] + extra_lines:
        nxt = clone_after(nxt, t)
        fig_pars.append(nxt)
    # each figure's picture under its line, so the description can be read with it
    assert len(fig_pars) == len(pics), (len(fig_pars), len(pics))
    for par, pic in zip(fig_pars, pics):
        add_picture_after(par, pic)

    left = [p.text for p in d.paragraphs if "...." in p.text]
    assert not left, left
    d.save(str(dst))


# ---- Gambar -----------------------------------------------------------------

def png_size(path):
    from PIL import Image
    with Image.open(path) as im:
        return im.size


MAX_PIC_HEIGHT_EMU = 7_740_000      # 215 mm: a picture and its caption fit on a page


def add_extra_figures(path, extras):
    """After the template's last caption: for each extra figure a picture
    paragraph and a caption paragraph, copies of the template's own (centred, the
    caption bold), the picture kept with its caption."""
    from docx.shared import Emu
    d = docx.Document(str(path))
    P = d.paragraphs
    pic_tpl = [p for p in P if p._p.xpath(".//w:drawing") and not p.text.strip()][-1]
    cap_tpl = [p for p in P if p.text.startswith("GAMBAR 3:")][0]
    last = P[-1]
    assert last.text.startswith("(SCHEMATIC DIAGRAM")
    for cap, pic in extras:
        w, h = png_size(pic)
        width = min(TEXT_WIDTH_EMU, round(MAX_PIC_HEIGHT_EMU * w / h))
        pp = copy.deepcopy(pic_tpl._p)
        for ch in list(pp):
            if ch.tag != pic_tpl._p.pPr.tag:
                pp.remove(ch)
        last._p.addnext(pp)
        par = Paragraph(pp, last._parent)
        par.add_run().add_picture(str(pic), width=Emu(width))
        par.paragraph_format.keep_with_next = True
        last = clone_after(cap_tpl, cap)
        # clone_after puts the copy after cap_tpl; move it after the picture
        pp.addnext(last._p)
    d.save(str(path))


def fill_gambar(src, dst, pics):
    zin = zipfile.ZipFile(str(src))
    xml = zin.read("word/document.xml").decode("utf-8")
    rels = zin.read("word/_rels/document.xml.rels").decode("utf-8")
    target = {}
    for m in re.finditer(r"<Relationship [^>]*>", rels):
        tag = m.group(0)
        target[re.search(r'Id="([^"]+)"', tag).group(1)] = re.search(r'Target="([^"]+)"', tag).group(1)

    drawings = list(re.finditer(r"<w:drawing>.*?</w:drawing>", xml, re.S))
    assert len(drawings) == len(pics) == 5
    new_media = {}
    out, last = [], 0
    for m, pic in zip(drawings, pics):
        d = m.group(0)
        rid = re.search(r'r:embed="([^"]+)"', d).group(1)
        new_media["word/" + target[rid]] = Path(pic).read_bytes()
        w, h = png_size(pic)
        cx, cy = TEXT_WIDTH_EMU, round(TEXT_WIDTH_EMU * h / w)
        d, n1 = re.subn(r'<wp:extent cx="\d+" cy="\d+"', f'<wp:extent cx="{cx}" cy="{cy}"', d)
        d, n2 = re.subn(r'<a:ext cx="\d+" cy="\d+"', f'<a:ext cx="{cx}" cy="{cy}"', d)
        d = re.sub(r"<a:srcRect[^>]*/>", "", d)          # the sample picture's crop
        assert n1 == 1 and n2 == 1
        out += [xml[last:m.start()], d]
        last = m.end()
    out.append(xml[last:])
    xml = "".join(out)

    with zipfile.ZipFile(str(dst), "w", zipfile.ZIP_DEFLATED) as zout:
        for item in zin.infolist():
            if item.filename == "word/document.xml":
                zout.writestr(item, xml.encode("utf-8"))
            elif item.filename in new_media:
                zout.writestr(item, new_media[item.filename])
            else:
                zout.writestr(item, zin.read(item.filename))


# ---- Kepemilikan ------------------------------------------------------------

def fill_kepemilikan(src, dst, title):
    d = docx.Document(str(src))
    hit = [p for p in d.paragraphs if "JUDUL DESAIN TATA LETAK SIRKUIT TERPADU" in p.text
           and not p.text.startswith("SURAT")]
    assert len(hit) == 1
    replace_in_paragraph(hit[0], "JUDUL DESAIN TATA LETAK SIRKUIT TERPADU", title)
    d.save(str(dst))


# The forms that need nothing but the title. (file, placeholder, is it in filing_templates/ already as .docx)
TITLE_ONLY = [
    ("Surat Pernyataan Pengalihan Hak Atas Desain Tata Letak Sirkuit Terpadu",
     "JUDUL DESAIN TATA LETAK SIRKUIT TERPADU", False),
    ("Surat Keterangan Telah Dieksploitasi Secara Komersial Desain Tata Letak Sirkuit Terpadu",
     "JUDUL DESAIN TATA LETAK SIRKUIT TERPADU", False),
    ("Formulir Permohonan Pencatatan Perjanjian Lisensi DTLST", "(Judul DTLST)", True),
    ("Formulir Permohonan Pencatatan Perjanjian Sub Lisensi DTLST", "(Judul DTLST)", True),
]


def fill_title_only(src, dst, title, placeholder):
    """The title in place of its placeholder, wherever the form has it (body or table
    cells; a merged cell is the same paragraph twice, so each is done once)."""
    d = docx.Document(str(src))
    pars = list(d.paragraphs)
    for t in d.tables:
        for row in t.rows:
            for cell in row.cells:
                pars += cell.paragraphs
    seen, n = set(), 0
    for p in pars:
        if id(p._p) in seen:
            continue
        seen.add(id(p._p))
        if placeholder in p.text:
            replace_in_paragraph(p, placeholder, title)
            n += 1
    assert n, (src, placeholder)
    d.save(str(dst))


def main():
    if len(sys.argv) < 3:
        sys.exit(__doc__)
    srcdir, outdir = Path(sys.argv[1]), Path(sys.argv[2])
    tag = sys.argv[3] if len(sys.argv) > 3 else "chip8"
    if tag not in ("chip8", "full14", "chip24t"):
        sys.exit(f"tag {tag}: figures 1-5 are known for chip8, full14 and chip24t only")
    if tag == "full14":
        print("warning: the text and figures 6-22 in filing.md are chip8's", file=sys.stderr)
    outdir.mkdir(parents=True, exist_ok=True)
    title, paras, specs, figs, extra_lines, extras = read_text(
        ROOT / "notes" / "filing24.md" if tag == "chip24t" else FILING)

    if tag == "chip24t":    # the second filing; figures 3-5 from tb/filing_diagrams24_ds.py
        pics = [FIGDIR / "padring_chip24t_die_all.png", FIGDIR / "padring_chip24t_floorplan.png"]
        d = "chip24t"
    elif tag == "chip8":    # the padded chip; figures 3-5 are drawn for its core, core17
        pics = [FIGDIR / "padring_chip8_die_all.png", FIGDIR / "padring_chip8_floorplan_filing.png"]
        d = "core17"
    else:
        pics = [FIGDIR / f"filing_{tag}_die_all.png", FIGDIR / f"filing_{tag}_floorplan.png"]
        d = tag
    pics += [FIGDIR / "datasheet" / f"filing_{d}_{n}.png" for n in ("block", "logic", "schematic")]
    for p in pics:
        assert p.is_file(), p

    fill_uraian(srcdir / f"{URAIAN}.docx", outdir / f"{URAIAN}.docx", title, paras, specs, figs,
                extra_lines, pics + [p for _, p in extras])
    fill_gambar(srcdir / f"{GAMBAR}.docx", outdir / f"{GAMBAR}.docx", pics)
    add_extra_figures(outdir / f"{GAMBAR}.docx", extras)
    fill_kepemilikan(srcdir / f"{KEPEMILIKAN}.docx", outdir / f"{KEPEMILIKAN}.docx", title)
    for name, ph, is_docx in TITLE_ONLY:
        src = (ROOT / "filing_templates" if is_docx else srcdir) / f"{name}.docx"
        fill_title_only(src, outdir / f"{name}.docx", title, ph)
    print("title:", title)
    print("written to", outdir)


if __name__ == "__main__":
    main()
