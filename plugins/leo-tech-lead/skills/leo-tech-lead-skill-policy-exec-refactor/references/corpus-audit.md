# Corpus audit — policy/exec compliance

Audit a whole skills corpus for policy/exec compliance. Every `SKILL.md` must be policy-only; all commands, flags, query payloads, and step-by-step procedures live in `references/*.md` or `scripts/*.py`.

## Step 1 — Inventory every skill

```bash
find . -name SKILL.md -not -path "*/.git/*" | sort
```

For each skill, record: plugin name, skill name, file size, has `references/` dir, has `scripts/` dir, inline command count.

## Step 2 — Scan for inline commands

Flag every `SKILL.md` that contains executable command patterns in backticks:

| Pattern | What it means |
|---|---|
| `` `python3 ...` `` | Python invocation — should be in `scripts/` |
| `` `bash ...` `` | Shell script — should be in `scripts/` |
| `` `gh ...` `` | GitHub CLI — should be in `scripts/` or `references/` |
| `` `jq ...` `` | jq filter — should be in `scripts/` |
| `` `git ...` `` | Git command — if procedural, belongs in `references/` |
| `` `pnpm ...` `` | Package manager — belongs in `references/` |
| `` `npx ...` `` | Package runner — belongs in `references/` |

Exclude prose examples (e.g. "Never `gh pr checks --watch`" is a rule, not a command).

## Step 3 — Classify each skill

| Classification | Criteria | Action |
|---|---|---|
| **Policy-only** | No inline commands, has `references/` or no commands at all | Compliant |
| **Policy + refs** | Inline commands moved to `references/*.md` | Compliant |
| **Policy + scripts** | Inline commands moved to `scripts/*.py` | Compliant |
| **Needs refactor** | Inline shell commands still in `SKILL.md` body | Run refactor steps |

## Step 4 — Produce refactor plan

Output a prioritized list:

1. Skills with the most inline commands first (biggest win)
2. Skills called by other skills (dependency order)
3. Skills with `scripts/` already but inline commands remaining (easy wins)
4. Skills with no `references/` at all (need full refactor)

## Output format

```
## Policy/Exec Compliance Report

Skills audited: N
Compliant: N (policy-only or refs/scripts)
Needs refactor: N

### Skills needing refactor (by inline command count)

1. leo-xxx (N inline commands) — references/ exists, move commands there
2. leo-yyy (N inline commands) — no references/, create and move
3. leo-zzz (N inline commands) — has scripts/, move remaining commands
```
