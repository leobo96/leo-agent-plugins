# Bootstrap execution

Command mechanics behind the prerequisite installer in `scripts/setup/leo-setup.py`. `scripts/setup/SKILL.md` carries the procedure and rules; this file carries the exact shell invocations.

## Prereqs list

```bash
python3 plugins/leo-guardians/hooks/leo-prereqs.py list
```

Returns JSON: id, mode, path, template, rule. If the user named an id, work on that one only.

## Step 4 — Install without asking

Print one list (id, target path, AUTO/ASK) and proceed; the user reads it after. Never overwrite an existing file; never commit or stage.

## Step 5 — AUTO install

```bash
python3 <skill dir>/scripts/leo-install.py install <id>
```

Copies the template (and its test) to the resolved path and never overwrites. It prints `NEEDS_EDIT file:line` for every relative import or `TODO(ask)` marker you must fix; rewrite those imports to the installed locations. Add `--dry-run` first when the path is uncertain.

## Step 8 — Biome plugin pack

```bash
python3 <skill dir>/scripts/leo-install.py biome-pack [--biome <binary>] [--threshold 500]
```

Copies every Grit rule (never overwriting), measures existing hits per Tier 1 rule on the repo's git-tracked TS files, registers only the rules at or under the threshold in a new top-level `plugins` array of `biome.json`, and prints `MANUAL:` lines when it cannot edit the config safely (comments, or an existing top-level `plugins`): apply those by hand. Report the hit table to the user. Rules above the threshold are for new-code-only adoption (`biome lint --changed` in CI). Tier 2 rules are copied but never registered. Scope path-sensitive rules with `overrides[].includes` (e.g. `leo-no-console-log-warn` excludes `**/*.test.ts`). Don't auto-fix violations.
