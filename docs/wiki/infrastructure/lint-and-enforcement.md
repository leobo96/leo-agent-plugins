# Lint and enforcement

**TL;DR:** rules a machine can check become Biome GritQL lint rules with bad and good fixtures, and a generated map ties every lint rule and hook to the skill that states the same rule in prose.

## What it does

A rule only in prose is followed most of the time. A rule a linter checks is followed every time, in every repo, by people and agents alike. The repo turns the mechanical rules (no `as` casts, no DynamoDB scan, no raw Tailwind spacing, no fixed sleeps in Playwright specs) into lint rules that ship with the plugins. The enforcement map keeps prose and lint honest: it shows which rules are stated in a skill, which exist only as lint, and which only as a hook.

## How it is built

```mermaid
flowchart LR
  skill["Rule in a skill<br/>(prose)"] -->|find-enforcement-opportunities| grit["biome-plugins/leo-*.grit<br/>+ bad/good fixtures"]
  grit --> map["enforcement map<br/>docs/raw_sources/enforcement.md"]
  hooks["hooks.json"] --> map
  map -->|--check in tests| test["tests/cases/17"]
```

- **About 60 Grit rules**, each one file named `leo-<rule>.grit`, with fixtures that must and must not match. They are path-scoped in the target repo's `biome.json` overrides (UI tests, non-test files, token files exempt).
- **Stated, lint-only, hook-only.** The map marks each rule. "Lint-only" is fine for narrow code shapes; a broad rule should also be stated in a skill so coders know why.
- **Generated, never hand-edited.** `scripts/leo-enforcement-map.py` writes the map; `--check` fails when a rule has no entry, a skill no longer contains its key phrase, or the file is stale.
- **Where rules came from.** Reverse coverage audits of the Plannix backend and frontend rules marked each one covered, partial or missing, and "mechanical, not enforced". Each mechanical candidate was then implemented as Grit or marked hook-only when it needs path or content scope.

## Flows

**Adding a lint rule:** `leo-dev-ex-find-enforcement-opportunities` measures hits and proposes the cheapest enforcement → write the `.grit` file and fixtures → state the rule in the owning skill → regenerate the map → `bash tests/run.sh <biome-binary>` also runs the Grit checks.

## Where the code lives

*Verify against the live tree; this may be stale.*
- `plugins/leo-guardians/biome-plugins/` (rules, `__fixtures__`, `README.md`)
- `scripts/leo-enforcement-map.py`, `docs/raw_sources/enforcement.md`
- `tests/cases/17-rule-to-enforcer-map.sh`, `18-grit-rules.sh`
- Raw sources: `docs/raw_sources/coverage/backend.md`, `frontend-and-shared.md`, `MECHANICAL.md`, `FIXES.md`
