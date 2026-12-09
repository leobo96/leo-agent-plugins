# Repo vocabulary

Skills never name a repo's branch, tracker or commands. They name a concept, such as the base branch or the typecheck command, and each repo states the value once.

## What it does

The same plugins serve several repos: an app with a staging branch, a small site with only `master`, and this plugin repo itself. A skill that said "merge into staging" would be wrong everywhere else. So skills speak in concepts, and each repo fills them in. When a skill needs a concept the repo has not defined, it stops, asks once and saves the answer, so the question is never asked twice.

A value of `n/a - <reason>` means the concept does not apply here; this plugin repo, for example, has no tracker or error monitoring. Hooks treat `n/a` as unset and fall back to safe defaults, such as protecting `main` and `master` from force-push.

## How it is built

```mermaid
flowchart TD
  table["Concept table (leo-constitution)"] -->|defines keys| repo
  subgraph repo["One repo"]
    hot["Instructions file, Orchestrator section"]
    cold[".claude/repo-values.json"]
  end
  setup["Setup script"] -->|fills and checks| repo
  repo --> hooks["Hooks"]
  repo --> skills["Skills and agents"]
```

Values live in two places. The few keys every session needs sit as `- **Key:** value` lines under `## Orchestrator` in the repo's instructions file. The rest go in `.claude/repo-values.json`, which is not loaded into context. When both define a key the instructions file wins, and the files are read in the order `AGENTS.md`, `CLAUDE.md`, `.claude/CLAUDE.md`.

The concept table in leo-constitution lists every key with an example; it does not name the skills that read it, so the constitution knows no other plugin. Adding a key means adding its row in the same change; a test fails on a cited key with no row. Personal values, such as an AWS profile, personal stage names or the production host pattern, live in personal settings and never in a repo. A few optional keys rename the harness capability words for one repo.

## Flows

### Setting up a new repo
1. Run `python3 scripts/setup/leo-setup.py` for the interactive version, or its `scan` and `apply` subcommands from an agent.
2. Setup refuses to write while any key is empty. A concept that does not apply gets `n/a - <reason>`.
3. Hot keys stay in the instructions file; new keys go to the JSON file.

### A skill meets an undefined key
It stops, asks the user once, saves the answer to the repo's values and carries on.

## Where the code lives

*Verify against the live tree; this may be stale.*

- `plugins/leo-constitution/skills/leo-composition-root-repo-concepts/references/concepts.md`: the concept table
- `plugins/leo-guardians/hooks/leo-lib.sh`: the helpers hooks use to read values
- `scripts/setup/leo-setup.py` and `scripts/setup/README.md`: setup
- `tests/cases/19-repo-values-orchestrator-keys.sh` and `tests/cases/26-vocabulary.sh`: the checks
- `docs/raw_sources/repo-values.md`: the raw source
