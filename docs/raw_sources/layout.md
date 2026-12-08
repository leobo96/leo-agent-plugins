# Layout and layers

**Layout:** `.claude-plugin/marketplace.json` (the `leo-local` marketplace), `plugins/leo-guardians/` (hooks and Biome guard plugins), `scripts/setup/` (settings installer and prerequisite tooling), `tests/`, `docs/`. Every path in the tables below is relative to the repo root unless it starts with `plugins/`, `scripts/`, `tests/` or `docs/`.

**Plugins in one marketplace (`leo-local`):** `leo-guardians` (`plugins/leo-guardians/`, hooks and Biome guard rules). Plannix values live in the plannix repo (`.claude/skills/leo-working-with-plannix/`), not in a plugin here. A test fails if a plugin ever mentions Plannix.

| Layer | What | Where |
|---|---|---|
| Always loaded (~2.5KB) | Core principles and working agreement, injected at SessionStart | `rules/leo-constitution.md` |
| On demand | One skill per technology or topic (+ `references/`), flat folders, one per skill; the spec-driven development phase of each is listed in `docs/skills.md`. The manifest lists `./skills/`; a skill's name is its folder name | `skills/<name>/` |
| Post-edit checks | The prerequisite gate (tells Claude to create a missing prerequisite first) and a reminder when an edit adds a lint or test suppression | `plugins/leo-guardians/hooks/leo-prereqs.py`, `leo-guard-new-suppression.sh` |
| Workflow guards | Block blanket `git add`/`git stash` and foreground worktree deletes, ask before lockfile and tracked-migration edits, report the pushed SHA after a push. `scripts/setup/leo-link-team-skills.sh` links a repo's `.agent-catalog/skills` into `.claude/skills` (only repos with a root `check` script) | `plugins/leo-guardians/hooks/guards/`: `leo-guard-git-footguns.sh`, `leo-guard-worktree-rm.sh`, `leo-guard-lockfiles.sh`, `leo-report-push-sha.sh` |
| PR, push and CI guards | Block force-push to protected branches and `--no-verify`, and `gh pr merge` while CI is pending or failing (`# skip-ci-gate` bypasses); ask on destructive `aws`/Stripe live calls | `leo-guard-force-push.sh`, `leo-merge-ci-gate.sh`, `leo-guard-aws-stripe-destructive.sh` |
| Shell guards (registered) | Prod `curl` writes (`LEO_PROD_HOST_PATTERN`) and `pkill`, watch-mode `test-ct`. Inert where the repo sets no matching Orchestrator key | `leo-guard-prod-curl-pkill.sh`, `leo-guard-test-invocation.sh` |
| Session hooks | Inject the core principles at SessionStart; at Stop, require `AskUserQuestion` when a turn ends on a question. Tracker, PR-key and copy rules are stated in skills, not hooks (see `f52a4516`) | `leo-load-core.sh`, `leo-require-ask-user-question.sh` |
| Lint | Biome GritQL plugins with bad/good fixtures | `plugins/leo-guardians/biome-plugins/` |
| Prerequisites | Utils, guard tests, test doubles and configs the rules assume exist | `plugins/leo-guardians/prereqs/` |
| Agents | `leo-pm`, `leo-design`, `leo-design-reviewer`, `leo-eng`, `leo-eng-reviewer` (read-only convention audit), `leo-head-of-product`, `leo-ctpo`, `leo-platform` (release manager), `leo-product-maintain`, `leo-dev-ex`, `leo-dev-ex-reviewer` (read-only leftovers and scope check after a bulk rewrite); each preloads the matching `leo-*` skills (verified: plugin subagents preload the plugin's own skills by short or namespaced name) | `plugins/<name>/agents/` |
| Commands | A command is a thin alias of a skill: `plugins/leo-admin-commands/commands/<name>/SKILL.md` sets `disable-model-invocation: true`, points at the skill that holds the rules, and keeps its own `eval/`. There are 16, for example `leo-ship` (`leo-platform-ship`), `leo-promote`, `leo-hotfix`, `leo-backport`, `leo-retarget-branch`, `leo-find-enforcement-opportunities` and `leo-triage-sentry-prod`. Skill evals are `<skill>/eval/*-eval.sh`, run by `tests/cases/27` | `plugins/leo-admin-commands/commands/` |
| Regression suite | Frontmatter, manifest, hook checks, scan + gate, leo-dev-ex-add-rule, Grit | `tests/run.sh [biome-binary]` (helpers in `tests/lib.sh`, one file per section in `tests/cases/`) |

**Repo-neutral hooks.** Branch names, tracker keys, hosts and languages come from the vocabulary keys below or from env (`LEO_PROD_HOST_PATTERN`); a repo that sets none gets the static fallbacks (long-lived branches `main|master|staging|dev|develop`) or an inert hook.

## Feature map: setup reports, a skill owns it

| Part | Role | Where |
|---|---|---|
| Vocabulary key | `Feature map` names the map file; fallback `.docs/agents/feature-map.md`, `n/a` means the repo has none | `leo-constitution-repo-concepts/references/concepts.md`, repo instructions file (`AGENTS.md`, else `CLAUDE.md`) `## Orchestrator` |
| Setup (report only) | `scan` returns `featureMap` (`present` with entry count, `missing`, `n/a`); the TUI Apply screen shows it and points to the skill when missing. Setup never builds or edits the map | `scripts/setup/leo-setup.py` (`feature_map_status`), `scripts/setup/README.md` |
| Skill (rules and build) | When to read the map, how to update it when a PR adds, moves or removes a mapped path, how to build it | `plugins/leo-soft-skills/skills/leo-soft-skills-feature-map/` (`references/format.md`, `update.md`, `build.md`) |
| Users | `leo-ctpo` reads it before planning and briefing and keeps it current; coders get the relevant entries in the brief and do not load the skill | `leo-ctpo` agent, briefs |

Flow: setup `scan` shows `missing` → an agent runs the skill's `build.md` → later PRs follow `update.md` → `scan` shows `present` and the entry count.
