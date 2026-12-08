# Layout and layers

**Layout:** `.claude-plugin/marketplace.json` (the `leo-local` marketplace), `plugins/leo-guardians/` (hooks and Biome guard plugins), `scripts/setup/` (settings installer and prerequisite tooling), `tests/`, `docs/`. Every path in the tables below is relative to the repo root unless it starts with `plugins/`, `scripts/`, `tests/` or `docs/`.

**Plugins in one marketplace (`leo-local`):** `leo-guardians` (`plugins/leo-guardians/`, hooks and Biome guard rules). Plannix values live in the plannix repo (`.claude/skills/leo-working-with-plannix/`), not in a plugin here. A test fails if a plugin ever mentions Plannix.

| Layer | What | Where |
|---|---|---|
| Always loaded (~2.5KB) | Core principles and working agreement, injected at SessionStart | `rules/leo-constitution.md` |
| On demand | One skill per technology or topic (+ `references/`), flat folders, one per skill; the spec-driven development phase of each is listed in `docs/skills.md`. The manifest lists `./skills/`; a skill's name is its folder name | `skills/<name>/` |
| Post-edit checks | Grep-level style checks and the prerequisite gate | `plugins/leo-guardians/hooks/leo-prereqs.py` |
| Workflow guards | Block blanket `git add`/`git stash` and foreground worktree deletes, ask before lockfile and tracked-migration edits, `scripts/setup/leo-link-team-skills.sh` links a repo's `.agent-catalog/skills` into `.claude/skills` (only repos with a root `check` script), report the pushed SHA and leftover dev-server ports, warn when the local base branch (from CLAUDE.md, else origin/HEAD) is behind its remote and when a merging PR has no tracker key or shares files with another open PR | `plugins/leo-guardians/hooks/guards/leo-guard-*.sh`, `plugins/leo-guardians/hooks/leo-report-*.sh` |
| PR, push and CI guards | Block force-push to protected branches and `--no-verify`, and `gh pr merge` while CI is pending or failing (`# skip-ci-gate` bypasses); ask on destructive `aws`/Stripe live calls; block tracker moves to a `Human-only statuses` value | `leo-guard-force-push.sh`, `leo-merge-ci-gate.sh`, `leo-guard-aws-stripe-destructive.sh`, `leo-guard-tracker-status.sh` |
| PR and shell guards (registered) | `gh pr create` needs `--draft` and an allowed base, a parent or multiple tracker keys in a PR, prod `curl` writes (`LEO_PROD_HOST_PATTERN`) and `pkill`, watch-mode `test-ct`. Inert where the repo sets no matching Orchestrator key | `leo-guard-pr-create.sh`, `leo-guard-pr-parent-key.sh`, `leo-guard-prod-curl-pkill.sh`, `leo-guard-test-invocation.sh` |
| Advisory nudges | Warn on merge/cleanup from a dirty tree or inside a worktree, list dirty worktrees at SessionStart, flag straight apostrophes in glossary/locale copy | `leo-check-merge-preconditions.sh`, `leo-check-worktree-clean.sh`, `leo-check-italian-apostrophe.sh` |
| Lint | Biome GritQL plugins with bad/good fixtures | `plugins/leo-guardians/biome-plugins/` |
| Prerequisites | Utils, guard tests, test doubles and configs the rules assume exist | `plugins/leo-guardians/prereqs/` |
|| Agents | `leo-pm`, `leo-design`, `leo-design-reviewer`, `leo-eng`, `leo-eng-reviewer` (read-only convention audit), `leo-head-of-product`, `leo-ctpo`, `leo-platform` (release manager), `leo-product-maintain`, `leo-dev-ex`, `leo-dev-ex-reviewer` (read-only leftovers and scope check after a bulk rewrite); each preloads the matching `leo-*` skills (verified: plugin subagents preload the plugin's own skills by short or namespaced name) | `agents/` |
| Commands | There is no `commands/` folder: a command is a skill, and user-invoked-only ones set `disable-model-invocation: true` (they keep `references/`). Evals stay inside each plugin (`evals/`) because `claude plugin eval` looks there (see `docs/plan-plugin-subfolder.md`). `/leo-coder-skills:leo-dev-ex-add-rule` adds a bullet to a skill and mirrors it into the repo's `.agent-catalog/skills` copy (edit only); `/leo-core-plugin:leo-dev-ex-find-enforcement-opportunities` finds rules a Grit rule or hook could enforce (report only); `/leo-core-plugin:leo-platform-retarget-branch` moves a branch and PR to another base; `/leo-reviewer-skills:leo-product-eng-reviewer-convention-audit` audits a frontend diff; `/leo-reviewer-skills:leo-qa-test-architecture-rules` turns call assertions into result assertions; `/leo-coder-skills:leo-product-pm-create-tracker-issue` authors a two-part Linear issue; `/leo-coder-skills:leo-branch-promotion-pr` opens the staging→master draft promotion PR (`dev` → dev→staging, `merged` → verify the prod deploy); `/leo-coder-skills:leo-product-eng-scaffold-backend-module` (with `es` for an event-sourced subdomain) runs (and install) the module generators | `skills/`, `bin/leo-dev-ex-add-rule.py` |
| Regression suite | Frontmatter, manifest, hook checks, scan + gate, leo-dev-ex-add-rule, Grit | `tests/run.sh [biome-binary]` (helpers in `tests/lib.sh`, one file per section in `tests/cases/`) |

**Repo-neutral hooks.** Branch names, tracker keys, hosts and languages come from the vocabulary keys below or from env (`LEO_PROD_HOST_PATTERN`); a repo that sets none gets the static fallbacks (long-lived branches `main|master|staging|dev|develop`) or an inert hook.

## Feature map: setup reports, a skill owns it

| Part | Role | Where |
|---|---|---|
| Vocabulary key | `Feature map` names the map file; fallback `.docs/agents/feature-map.md`, `n/a` means the repo has none | `leo-constitution-repo-concepts/references/concepts.md`, repo CLAUDE.md `## Orchestrator` |
| Setup (report only) | `scan` returns `featureMap` (`present` with entry count, `missing`, `n/a`); the TUI Apply screen shows it and points to the skill when missing. Setup never builds or edits the map | `scripts/setup/leo-setup.py` (`feature_map_status`), `scripts/setup/README.md` |
| Skill (rules and build) | When to read the map, how to update it when a PR adds, moves or removes a mapped path, how to build it | `plugins/leo-soft-skills/skills/leo-soft-skills-feature-map/` (`references/format.md`, `update.md`, `build.md`) |
| Users | `leo-ctpo` reads it before planning and briefing and keeps it current; coders get the relevant entries in the brief and do not load the skill | `leo-ctpo` agent, briefs |

Flow: setup `scan` shows `missing` → an agent runs the skill's `build.md` → later PRs follow `update.md` → `scan` shows `present` and the entry count.
