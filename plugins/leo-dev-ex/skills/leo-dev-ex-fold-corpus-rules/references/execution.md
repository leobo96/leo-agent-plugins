# Fold prereq rules — execution

Command mechanics behind `leo-dev-ex-fold-corpus-rules`. `SKILL.md` carries the policy; this file carries the exact steps.

## Step 0 — Read the corpus manifest

Read the manifest for the corpus you are folding:

| Corpus | Manifest path |
|---|---|
| Prereq inventory | `scripts/setup/prereqs/manifest.json` |
| Hooks | `plugins/leo-guardians/hooks/hooks.json` |
| Skill references | each skill's `SKILL.md` |

Each manifest entry has:
- `id` — the rule id (also the source file name)
- `skills` — array; first entry is the owning skill
- `rule` — one-line rule statement
- `kind`, `mode`, `template`, `path`, `detect`, `triggers` (where present)

## Step 1 — For each source file

For each source file in the corpus:

### 1a. Extract the rule content

Parse these sections from the source file: rule, why, detection, kind, mode, template, adapt, where to place, how to implement, usage, verify. Not all sections appear in every source type — use what is present.

### 1b. Determine the owning skill

From the corpus manifest, `skills[0]` is the owner. Format: `plugins/<plugin>/skills/<skill>/` or `plugins/<plugin>/commands/<command>/`.

### 1c. Write the skill reference

Create `plugins/<owner-plugin>/skills/<skill>/references/<id>.md` with:

```markdown
# <id>

**Rule:** <rule statement>

**Why:** <why>

**Detection:** <detection command>

**Kind:** <kind> · **Mode:** <mode>

**Template:** <template path> (keep templates in their original location; they are install artifacts)

**Adapt:** <adapt notes>

**Where to place:** <default path>

**How to implement:** <steps>

**Usage:** <code example>

**Verify:** <verify command>
```

**Apply the vocabulary technique:** replace product names with concept keys:
- the error-monitoring product → `Error monitoring`
- DynamoDB → `Database`
- SST/CDK/serverless → `IaC tool`
- Playwright → `E2E test runner`
- vitest → `Test runner`
- Bruno/Hurl/Postman → `API client`
- zod → `Schema library`
- Biome → `Linter`
- React → `UI framework`
- Next.js → `Web framework`

Do not mention Plannix or any repo-specific product.

### 1d. Replace the source file

Replace the source file with:

```
Rule folded into `<owner-skill>/references/<id>.md`. See that file for the generic rule.
```

### 1e. Update enforcement map (if needed)

If a GRIT rule or hook maps to `"core"` in `scripts/leo-enforcement-map.py`, remap it to the owning skill and verify the key phrase exists in the new reference.

## Step 2 — Verify

Run `bash tests/run.sh` — all groups must pass. Run `python3 scripts/leo-enforcement-map.py` — 0 problems.

## Platform skill invocation

The platform engineer's DevEx agent (`leo-dev-ex`) can impersonate this command or spawn it as a subagent to regenerate all rule docs from any corpus at any time.
