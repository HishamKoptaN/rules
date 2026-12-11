# Rules

Shared rulebook for AI agents working in our repositories. This repository itself uses its own rules.

## Entry points
- `GEMINI.md` — main entry (auto-loaded): git granularity + rulebook index.
- `rules.md` — flat index of every rule.
- `AGENTS.md` / `CLAUDE.md` — point agents here to load `GEMINI.md`.

## Structure
Rules are grouped in folders by specialty: `git/`, `architecture/`, `code-style/`, `ui/`, `packages/`, `projects/`, `laravel/`, `meta/`. Every rule file has YAML frontmatter (`name`, `description`, `metadata.type: feedback`), is indexed in both `rules.md` and `GEMINI.md`, is at most 100 lines, and each folder has at most 4 files (extra content goes in subfolders).

## Adding a rule
`python3 scripts/new-rule.py <folder> <name> <description...>` — scaffolds the file, indexes it in both indexes, re-sorts, and lints.

## Verifying
`bash scripts/lint-rules.sh` — checks frontmatter, unique names, size (≤100 lines), folder limits (≤4 files), link targets, and dual index references.

## Merging
See `git/` rules: one branch per task, Conventional Commits (≤150 lines), PRs auto-created on push; merge into `dev`, then clean up branches; protected branches are never touched.
