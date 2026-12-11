#!/usr/bin/env python3
"""Scaffold a new rule, index it in rules.md + GEMINI.md (correct section), re-sort, then lint."""
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def insert_item(text, folder, item):
    lines = text.split("\n")
    start = None
    for i, ln in enumerate(lines):
        if ln.startswith("## `" + folder + "/`"):
            start = i
            break
    if start is None:
        return text.rstrip("\n") + "\n\n## `%s/`\n%s\n" % (folder, item)
    end = len(lines)
    for j in range(start + 1, len(lines)):
        if lines[j].startswith("## "):
            end = j
            break
    k = end
    while k - 1 > start and lines[k - 1].strip() == "":
        k -= 1
    lines.insert(k, item)
    return "\n".join(lines)


def main():
    if len(sys.argv) < 4:
        print("usage: python3 scripts/new-rule.py <folder> <name> <description...>", file=sys.stderr)
        return 2
    folder, name = sys.argv[1], sys.argv[2]
    desc = " ".join(sys.argv[3:])
    rel = f"{folder}/{name}.md"
    path = ROOT / rel
    if path.exists():
        print("ERROR: already exists:", rel, file=sys.stderr)
        return 1
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text("---\nname: %s\ndescription: %s\nmetadata:\n  type: feedback\n---\n\n# %s\n\n" % (name, desc, name), encoding="utf-8")

    rules = (ROOT / "rules.md").read_text(encoding="utf-8")
    if not re.search(r"\[\[" + re.escape(name) + r"\]\]", rules):
        rules = insert_item(rules, folder, "- [[%s]] — %s" % (name, desc))
        (ROOT / "rules.md").write_text(rules, encoding="utf-8")

    gem = (ROOT / "GEMINI.md").read_text(encoding="utf-8")
    if ("](%s)" % rel) not in gem:
        gem = insert_item(gem, folder, "@%s(%s)" % ("[" + name + "]", rel))
        (ROOT / "GEMINI.md").write_text(gem, encoding="utf-8")

    subprocess.run([sys.executable, str(ROOT / "scripts" / "sort-indexes.py")], check=True)
    subprocess.run(["bash", str(ROOT / "scripts" / "lint-rules.sh")], check=True)
    print("Created", rel)
    return 0


if __name__ == "__main__":
    sys.exit(main())
