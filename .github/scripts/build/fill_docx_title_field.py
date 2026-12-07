#!/usr/bin/env python3
"""Write the document title into the TITLE field of rendered .docx footers.

The CLMS Word templates (_meta/theme/template-*.docx) put a ``TITLE`` field in
the footer. Pandoc copies the footer verbatim, so the field keeps the
template's cached result ("Title"). Word displays cached field results and does
not refresh header/footer fields on open, so every page would read "Title".

This replaces the cached result of each TITLE field in word/header*.xml and
word/footer*.xml with the docx's own title (docProps/core.xml ``dc:title``).
The field itself stays, so an explicit field update in Word still works.
Idempotent; documents without a title or a TITLE field are left untouched.

Usage: fill_docx_title_field.py --dir _site
"""

import argparse
import os
import re
import sys
import tempfile
import zipfile
from pathlib import Path

PART_RE = re.compile(r"^word/(header|footer)\d*\.xml$")
TITLE_RE = re.compile(r"<dc:title>(.*?)</dc:title>", re.S)
# A run: <w:r> or <w:r ...> (not <w:rPr>, <w:rFonts>, ...). Runs don't nest.
RUN_RE = re.compile(r"<w:r(?:\s[^>]*)?>.*?</w:r>", re.S)
FLDCHAR_RE = re.compile(r'<w:fldChar\b[^>]*w:fldCharType="(begin|separate|end)"')
INSTR_RE = re.compile(r"<w:instrText\b[^>]*>(.*?)</w:instrText>", re.S)
TEXT_RE = re.compile(r"(<w:t\b[^>]*?)(/>|>.*?</w:t>)", re.S)
SIMPLE_RE = re.compile(
    r'(<w:fldSimple\b[^>]*w:instr="\s*TITLE\b[^"]*"[^>]*>)(.*?)(</w:fldSimple>)',
    re.S)


def _set_text(run: str, text: str) -> str:
    """Put `text` in the run's first <w:t>, empty any others."""
    state = {"first": True}

    def repl(m: re.Match) -> str:
        value = text if state["first"] else ""
        state["first"] = False
        return f'{m.group(1).rstrip()} xml:space="preserve">{value}</w:t>' \
            if 'xml:space' not in m.group(1) else f"{m.group(1)}>{value}</w:t>"

    return TEXT_RE.sub(repl, run)


def fill_title(xml: str, title: str) -> str:
    """Return `xml` with every TITLE field's cached result set to `title`.

    `title` must already be XML-escaped (it is, coming from core.xml).
    """
    # Complex fields: begin, instrText(s), separate, result runs, end.
    stack: list[dict] = []  # one frame per open field (fields can nest)

    def run_repl(m: re.Match) -> str:
        run = m.group(0)
        fc = FLDCHAR_RE.search(run)
        if fc:
            kind = fc.group(1)
            if kind == "begin":
                stack.append({"instr": "", "result": False, "first": True})
            elif kind == "separate" and stack:
                stack[-1]["result"] = True
            elif kind == "end" and stack:
                stack.pop()
            return run
        if not stack:
            return run
        top = stack[-1]
        if not top["result"]:
            top["instr"] += "".join(INSTR_RE.findall(run))
            return run
        if top["instr"].split()[:1] != ["TITLE"] or "<w:t" not in run:
            return run
        if top["first"]:
            top["first"] = False
            return _set_text(run, title)
        return _set_text(run, "")

    xml = RUN_RE.sub(run_repl, xml)

    # Simple fields: <w:fldSimple w:instr="TITLE"><w:r>…</w:r></w:fldSimple>
    def simple_repl(m: re.Match) -> str:
        runs = RUN_RE.findall(m.group(2))
        if not runs:
            return m.group(0)
        body = m.group(2)
        for i, run in enumerate(runs):
            body = body.replace(run, _set_text(run, title if i == 0 else ""), 1)
        return f"{m.group(1)}{body}{m.group(3)}"

    return SIMPLE_RE.sub(simple_repl, xml)


def process_docx(path: Path) -> bool:
    """Patch one .docx in place. Returns True if it changed."""
    with zipfile.ZipFile(path) as zin:
        names = zin.namelist()
        if "docProps/core.xml" not in names:
            return False
        m = TITLE_RE.search(zin.read("docProps/core.xml").decode("utf-8"))
        title = m.group(1).strip() if m else ""
        if not title:
            return False
        patched = {}
        for name in names:
            if PART_RE.match(name):
                xml = zin.read(name).decode("utf-8")
                new = fill_title(xml, title)
                if new != xml:
                    patched[name] = new.encode("utf-8")
        if not patched:
            return False
        fd, tmp = tempfile.mkstemp(suffix=".docx", dir=path.parent)
        os.close(fd)
        with zipfile.ZipFile(tmp, "w") as zout:
            for info in zin.infolist():
                zout.writestr(info, patched.get(info.filename)
                              or zin.read(info.filename))
    os.replace(tmp, path)
    return True


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--dir", required=True, help="tree to scan for .docx")
    args = ap.parse_args()
    changed = 0
    for docx in sorted(Path(args.dir).rglob("*.docx")):
        try:
            if process_docx(docx):
                changed += 1
        except (zipfile.BadZipFile, UnicodeDecodeError) as e:
            print(f"WARN: skipping {docx}: {e}", file=sys.stderr)
    print(f"Filled TITLE field in {changed} .docx file(s)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
