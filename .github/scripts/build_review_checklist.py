#!/usr/bin/env python3
"""Build the review PR checklist from a test..develop diff, and parse it back.

parse(build(paths)) returns the .qmd paths, so keep the two in sync. Product
headings use the raw directory name, so heading + stem gives back
`DOCS/<product>/<stem>.qmd`.

CLI:
    git diff --name-only --no-renames origin/test origin/develop | %(prog)s --build
    %(prog)s --parse < pr_body.md     # -> {"documents": [...], "pipeline": bool}
"""

from __future__ import annotations

import argparse
import json
import re
import sys

DOC_RE = re.compile(r"^DOCS/([^/]+)/(.+)\.qmd$")
TICK_RE = re.compile(r"^- \[([ xX])\]\s*(.*)$")

START = "<!-- review-selection:start -->"
END = "<!-- review-selection:end -->"
PIPELINE_MARKER = "<!--pipeline-->"
REMOVED_SUFFIX = " (removed)"

# Per-document state: goes with its document, never with the pipeline block.
PER_DOC_STATE_EXACT = {
    ".github/non_browsable_doc_map.json",
}
PER_DOC_STATE_PREFIXES = (
    ".llm_cache/DOCS__",
)

# Version state is generated on test (and carried to main by the release
# merge). develop's copies are never promoted, per document or as pipeline.
VERSION_STATE_EXACT = {
    ".llm_cache/versions.json",
    ".llm_cache/change_logs.json",
}
VERSION_STATE_PREFIXES = (".version-history/",)


def is_pipeline_path(path: str) -> bool:
    """True if *path* belongs to the pipeline block.

    `.llm_cache/images/` goes with the pipeline: entries are keyed by image hash
    and shared between documents, so carrying them is safe and saves Gemini calls.
    """
    if path.startswith("DOCS/"):
        return False
    if path in PER_DOC_STATE_EXACT or path in VERSION_STATE_EXACT:
        return False
    if path.startswith(VERSION_STATE_PREFIXES):
        return False
    return not path.startswith(PER_DOC_STATE_PREFIXES)


def build(changed_paths, deleted=()) -> str:
    """Render the checklist body. *deleted* marks paths gone on develop."""
    deleted = set(deleted)
    products: dict[str, list[tuple[str, bool]]] = {}
    pipeline_files: list[str] = []

    for path in sorted({p.strip() for p in changed_paths if p and p.strip()}):
        match = DOC_RE.match(path)
        if match:
            product, stem = match.group(1), match.group(2)
            products.setdefault(product, []).append((stem, path in deleted))
        elif is_pipeline_path(path):
            pipeline_files.append(path)

    lines = [
        "## 📚 CLMS Technical Library — pre-release",
        "",
        "Everything ticked below goes to the test site. Documents start unticked: tick the ones that are ready; the rest stay on develop.",
        "Then click **Ready for review**.",
        "",
        # Keep the blank line above, or GitHub turns the text into a heading.
        "---",
        START,
    ]

    if pipeline_files:
        count = len(pipeline_files)
        noun = "file" if count == 1 else "files"
        lines.append(
            f"- [x] {PIPELINE_MARKER} Pipeline, workflows & templates "
            f"({count} {noun}). Leave ticked unless a developer says otherwise."
        )

    for product in sorted(products):
        lines.append("")
        lines.append(f"### {product}")
        for stem, removed in sorted(products[product]):
            lines.append(f"- [ ] {stem}{REMOVED_SUFFIX if removed else ''}")

    lines += [END, "", "---", ""]
    if any(removed for docs in products.values() for _, removed in docs):
        lines += [
            "<sub>(removed) means it was deleted on develop. "
            "Tick it to delete it from test too.</sub>",
            "",
        ]
    lines.append(
        "<sub>Changed your mind after clicking Ready for review? "
        "Convert to draft first, otherwise new ticks won't count.</sub>"
    )
    return "\n".join(lines)


def parse(body: str) -> tuple[list[str], bool]:
    """Return (selected .qmd paths, pipeline selected) from a PR body.

    Only content between the markers counts, so prose a reviewer adds outside
    them can never be misread as a selection.
    """
    documents: list[str] = []
    pipeline = False
    inside = False
    product = None

    for raw in body.splitlines():
        line = raw.strip()
        if line == START:
            inside = True
            continue
        if line == END:
            break
        if not inside:
            continue
        if line.startswith("### "):
            product = line[4:].strip()
            continue

        match = TICK_RE.match(line)
        if not match:
            continue
        ticked = match.group(1).lower() == "x"
        label = match.group(2).strip()

        if PIPELINE_MARKER in label:
            pipeline = ticked
            continue
        if not ticked or not product:
            continue
        stem = label[: -len(REMOVED_SUFFIX)] if label.endswith(REMOVED_SUFFIX) else label
        documents.append(f"DOCS/{product}/{stem.strip()}.qmd")

    return documents, pipeline


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    group = ap.add_mutually_exclusive_group(required=True)
    group.add_argument("--build", action="store_true", help="paths on stdin -> checklist")
    group.add_argument("--parse", action="store_true", help="PR body on stdin -> JSON selection")
    ap.add_argument(
        "--deleted-from",
        help="file of paths deleted on develop (marked '(removed)' in the checklist)",
    )
    args = ap.parse_args()

    if args.build:
        deleted = ()
        if args.deleted_from:
            with open(args.deleted_from, encoding="utf-8") as fh:
                deleted = {line.strip() for line in fh if line.strip()}
        print(build(sys.stdin.read().splitlines(), deleted=deleted))
    else:
        documents, pipeline = parse(sys.stdin.read())
        print(json.dumps({"documents": documents, "pipeline": pipeline}, indent=2))
    return 0


if __name__ == "__main__":
    sys.exit(main())
