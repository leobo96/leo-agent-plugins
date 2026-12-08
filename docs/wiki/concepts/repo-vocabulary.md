# Repo vocabulary: how generic skills learn a repo's facts

**TL;DR:** skills never name a repo, branch, tracker or command; they name a *concept* (`Base branch`, `Tracker`, `Typecheck command`), and each repo states the value once in its instructions file or `.claude/repo-values.json`.

## What it does

The same plugins serve several repos: an app with a staging branch, a small site with only `master`, this plugin repo itself. If a skill said "merge into staging" it would be wrong everywhere else. So skills speak in concepts, and each repo fills them in. When a skill needs a concept the repo has not defined, it stops, asks once and saves the answer, so the question is never asked twice.

A value of `n/a - <reason>` means "this concept does not apply here" (this plugin repo has no tracker or error monitoring). Hooks treat `n/a` as unset and fall back to safe defaults, such as protecting `main` and `master` from force-push.

## How it is built

```mermaid
flowchart LR
  concepts["Concept table<br/>leo-constitution-repo-concepts"] -->|defines keys| repo
  subgraph repo["One repo"]
    hot["AGENTS.md / CLAUDE.md<br/>## Orchestrator (hot keys)"]
    cold[".claude/repo-values.json<br/>(everything else)"]
  end
  repo -->|leo_repo_value| hooks["Hooks"]
  repo -->|read on demand| skills["Skills and agents"]
  setup["scripts/setup/leo-setup.py"] -->|fills and checks| repo
```

- **Two homes.** The few keys every session needs sit as `- **Key:** value` lines under `## Orchestrator` in the repo's instructions file. The rest go in `.claude/repo-values.json`, which is not loaded into context. The instructions file wins when both define a key; files are read in the order `AGENTS.md`, `CLAUDE.md`, `.claude/CLAUDE.md`.
- **The concept table** lists every key with an example and the skills that read it. Adding a key means adding its row in the same change; a test fails on a cited key with no row.
- **Personal values** (AWS profile, personal stage names, the prod host pattern) live in personal settings, never in a repo.
- **Optional keys** rename the harness capability words for one repo (`Ask-user tool`, `Cheap model`, `Strong model`); see [Harness portability](harness-portability.md).

## Flows

**Setting up a new repo**
1. Run `python3 scripts/setup/leo-setup.py` (TUI) or `scan`/`apply` (agent mode).
2. Setup refuses to write while any key is empty; a concept that does not apply gets `n/a - <reason>`.
3. Hot keys stay in the instructions file; new keys go to the JSON file.

**A skill meets an undefined key:** stop, ask the user once, save the answer to the repo's values, continue.

## Where the code lives

*Verify against the live tree; this may be stale.*
- `plugins/leo-constitution/skills/leo-constitution-repo-concepts/references/concepts.md`: the concept table
- `plugins/leo-guardians/hooks/leo-lib.sh`: `leo_repo_value`, `leo_repo_token`, `leo_repo_list`
- `scripts/setup/leo-setup.py`, `scripts/setup/README.md`
- `tests/cases/19-repo-values-orchestrator-keys.sh`, `26-vocabulary.sh`
- Raw source: `docs/raw_sources/repo-values.md`
