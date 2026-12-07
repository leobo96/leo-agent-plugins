# Fold prereq rules — execution

Command mechanics behind `leo-fold-prereq-rules`. `SKILL.md` carries the policy; this file carries the exact steps.

## Step 0 — Read the manifest

Read `plugins/leo-core/prereqs/manifest.json`. Each entry has:
- `id` — the rule id (also the inventory file name)
- `skills` — array; first entry is the owning skill
- `rule` — one-line rule statement
- `kind`, `mode`, `template`, `path`, `detect`, `triggers`

## Step 1 — For each inventory file

For each `plugins/leo-core/prereqs/inventory/<id>.md`:

### 1a. Extract the rule content
Parse these sections: rule, why, detection, kind, mode, template, adapt, where to place, how to implement, usage, verify.

### 1b. Determine the owning skill
From `manifest.json`, `skills[0]` is the owner. Format: `plugins/<plugin>/skills/<skill>/`.

### 1c. Write the skill reference
Create `plugins/<plugin>/skills/<skill>/references/<id>.md` with:

```markdown
# <id>

**Rule:** <rule statement>

**Why:** <why>

**Detection:** <detection command>

**Kind:** <kind> · **Mode:** <mode>

**Template:** `prereqs/templates/<id>/` (keep templates in prereq system; they are install artifacts)

**Adapt:** <adapt notes>

**Where to place:** <default path>

**How to implement:** <steps>

**Usage:** <code example>

**Verify:** <verify command>
```

**Apply the vocabulary technique:** replace product names with concept keys:
- Sentry → `Error monitoring`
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

### 1d. Replace the inventory file
Replace `plugins/leo-core/prereqs/inventory/<id>.md` with:

```
Rule folded into `<owner-skill>/references/<id>.md`. See that file for the generic rule.
```

### 1e. Update enforcement map (if needed)
If a GRIT rule or hook maps to `"core"` in `scripts/leo-enforcement-map.py`, remap it to the owning skill and verify the key phrase exists in the new reference.

## Step 2 — Verify

Run `bash tests/run.sh` — all groups must pass. Run `python3 scripts/leo-enforcement-map.py` — 0 problems.

## Factory skill invocation

The factory engineer (`leo-factory-engineer`) can impersonate this command or spawn it as a subagent to regenerate all rule docs from inventory at any time.
