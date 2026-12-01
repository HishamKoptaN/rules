#!/usr/bin/env python3
"""Sort rule-index item lines alphabetically within each section (no moving across sections)."""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RULE_ITEM_RE = re.compile(r"^- \[\[[^\]]+\]\]")
GEMINI_ITEM_RE = re.compile(r"^@\[[^\]]*\]\([^)]*\)")


def sort_block(block, item_re, key_fn):
    lines = block.split("\n")
    idx = [i for i, ln in enumerate(lines) if item_re.match(ln)]
    if len(idx) < 2:
        return block
    ordered = sorted((lines[i] for i in idx), key=key_fn)
    for i, ln in zip(idx, ordered):
        lines[i] = ln
    return "\n".join(lines)


def sort_index(path, is_rules):
    text = (ROOT / path).read_text(encoding="utf-8")
    item_re = RULE_ITEM_RE if is_rules else GEMINI_ITEM_RE
    if is_rules:
        key_fn = lambda ln: re.match(r"^- \[\[([^\]]+)\]\]", ln).group(1).lower()
    else:
        key_fn = lambda ln: re.search(r"\]\(([^)]*)\)", ln).group(1).lower()
    blocks = re.split(r"(?=^## `)", text, flags=re.M)
    blocks = [sort_block(b, item_re, key_fn) for b in blocks]
    (ROOT / path).write_text("".join(blocks), encoding="utf-8")


def main():
    sort_index("rules.md", True)
    sort_index("GEMINI.md", False)
    return 0


if __name__ == "__main__":
    sys.exit(main())
