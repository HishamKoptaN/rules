#!/usr/bin/env bash
# Lint the rules files: frontmatter format, index references, size and folder limits.
set -u

cd "$(dirname "$0")/.." || exit 1
errors=0

echo "== Linting rules files =="

# Rule files: Markdown files inside the rule folders (depth >= 2; root index files are at depth 1)
mapfile -d '' rule_files < <(find . -mindepth 2 -type f -name '*.md' -print0 2>/dev/null)

# 1) Frontmatter: each rule file needs a non-empty name and description
for f in "${rule_files[@]}"; do
  [ -n "$(grep -m1 '^name: *[^[:space:]]' "$f")" ] || { echo "ERROR: missing or empty 'name' in $f"; errors=1; }
  [ -n "$(grep -m1 '^description: *[^[:space:]]' "$f")" ] || { echo "ERROR: missing or empty 'description' in $f"; errors=1; }
done

# 2) Size: rule files must be at most 100 lines
for f in "${rule_files[@]}"; do
  lines=$(wc -l < "$f")
  if [ "$lines" -gt 100 ]; then
    echo "ERROR: $f has $lines lines (max 100)"
    errors=1
  fi
done

# 3) Folders under the root must have at most 4 files
for d in $(find . -mindepth 1 -type d -not -path './.git*' -not -path './.github*' | sort); do
  count=$(find "$d" -maxdepth 1 -type f | wc -l)
  if [ "$count" -gt 4 ]; then
    echo "ERROR: $d has $count files (max 4)"
    errors=1
  fi
done

# 4) Rule names must be unique
names=$(for f in "${rule_files[@]}"; do grep -m1 '^name: *[^[:space:]]' "$f" | awk '{print $2}'; done | sort | uniq -d)
if [ -n "$names" ]; then
  echo "ERROR: duplicate rule names: $names"
  errors=1
fi

# 5) Every rule file must be referenced in the index files (GEMINI.md, rules.md)
for f in "${rule_files[@]}"; do
  base=$(basename "$f" .md)
  grep -q "$base" GEMINI.md rules.md || { echo "ERROR: $f is not referenced in GEMINI.md or rules.md"; errors=1; }
done

# 6) Every @[Title](path) link in GEMINI.md must point to an existing file
while IFS= read -r p; do
  [ -n "$p" ] || continue
  if [ ! -f "$p" ]; then
    echo "ERROR: GEMINI.md link target missing: $p"
    errors=1
  fi
done < <(grep -oE '@\[[^]]*\]\([^)]+\)' GEMINI.md | sed -E 's/^@\[[^]]*\]\(//; s/\)$//')

# 7) Every rule file must be referenced in BOTH index files
for f in "${rule_files[@]}"; do
  base=$(basename "$f" .md)
  name=$(grep -m1 '^name: *[^[:space:]]' "$f" | awk '{print $2}')
  grep -q "](${f#./})" GEMINI.md || { echo "ERROR: $f is not referenced in GEMINI.md"; errors=1; }
  { grep -q "\[\[${name}\]\]" rules.md || grep -q "\[\[${base}\]\]" rules.md; } || { echo "ERROR: $f is not referenced in rules.md"; errors=1; }
done

# 8) automation-targets.json consistency (no duplicates, no unknown/missing keys)
targets="meta/automation/automation-targets.json"
if [ -f "$targets" ]; then
  ps_cmd=""
  if command -v pwsh >/dev/null 2>&1; then ps_cmd="pwsh"; elif command -v powershell.exe >/dev/null 2>&1; then ps_cmd="powershell.exe"; fi
  if [ -n "$ps_cmd" ]; then
    ps_check=$($ps_cmd -NoProfile -Command "
      \$t = Get-Content -Raw '$targets' | ConvertFrom-Json
      \$errs = @()
      \$roots = @(\$t.roots)
      \$dups = \$roots | Group-Object | Where-Object { \$_.Count -gt 1 } | Select-Object -ExpandProperty Name
      if (\$dups) { \$errs += 'duplicate roots: ' + (\$dups -join ', ') }
      foreach (\$map in 'reposByRoot','namesByRoot','automationIdByRoot','platformsByRoot','firebaseByRoot','supabaseByRoot') {
        \$obj = \$t.\$map
        if (\$null -eq \$obj) { \$errs += \"missing map: \$map\"; continue }
        \$keys = @(\$obj.PSObject.Properties.Name)
        foreach (\$k in \$keys) { if (\$roots -notcontains \$k) { \$errs += \"unknown key in \${map}: \$k\" } }
        if (\$map -ne 'automationIdByRoot') {
          foreach (\$r in \$roots) { if (\$keys -notcontains \$r) { \$errs += \"missing key in \${map}: \$r\" } }
        }
      }
      \$errs -join \"\`n\"
    " 2>/dev/null | tr -d '\r')
  fi
  if [ -n "${ps_check:-}" ]; then
    while IFS= read -r line; do
      [ -n "$line" ] || continue
      echo "ERROR: automation-targets: $line"
      errors=1
    done <<< "$ps_check"
  fi
fi

if [ "$errors" -eq 0 ]; then
  echo "== OK: all rules files are valid =="
fi
exit "$errors"
