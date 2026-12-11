# Changelog

## Unreleased: LaunchDarkly adapter
New `leo-adapters-launchdarkly` skill binds flag reads and writes to `ldcli` (token in `~/.config/ldcli` or `LD_ACCESS_TOKEN`, project and environment via `LD_PROJECT` and `LD_ENV`). `ld-flag-get.sh` is allowlisted; `ld-flag-set.sh` and any `ldcli flags update` prompt. The skill records why a progressive rollout does not fit a flag read as a percentage with one fixed context.

## Unreleased: simplification umbrella
Removed the 33 vendored Resend, react-email, Better Auth and PostHog reference files (the skills now point to Context7), the 13 `<plugin>-dependencies` skills (the registry rows now name each capability's target), the product hub agent `leo-head-of-product` (the tech lead dispatches the product roles directly; new aliases `designer` and `design-reviewer`, `product-hub` removed), `scripts/move_skills.sh`, `scripts/create_manifests.py` and `scripts/setup/demo`. The routing references went from 11 files to 5 (`flow`, `checks`, `tier-l`, `outside-requests`, `repo-orchestrator`). Tests 33, 34 and 36 follow.

## Unreleased: the orchestrator uses Claude in Chrome, not BrowserOS neo
`leo-ctpo` (0.9.3) lists `mcp__claude-in-chrome__*` in its `tools` line and no longer lists `mcp__browseros-neo__*` (added in 0.9.2, dropped by request). The agent file is the allowlist, so a server missing from it never reaches the main session. Test 36 still holds.

## Unreleased: the orchestrator may use the BrowserOS neo browser
`leo-ctpo` (0.9.2) lists `mcp__browseros-neo__*` in its `tools` line. Without it the main session never received the browser tools even when the server was connected, because the agent file is the allowlist. No adapter skill: the server has no port, and test 36 still holds (only the orchestrator lists an outside tool).

## Unreleased: leo-comms plugin
New plugin `leo-comms` takes the communication skills out of `leo-shared`: `leo-shared-handoff` is now `leo-comms-handoff`, `leo-shared-write-team-messages` is `leo-comms-write-team-messages` and `leo-shared-create-slides-artifact` is `leo-comms-create-slides-artifact`. The `handoff` and `team-messaging` aliases now resolve to `leo-comms`. `leo-shared` keeps the rules and helpers every agent relies on (0.9.0); `leo-comms` is 0.1.0. <!-- renames-skip -->

## Unreleased: skill names and homes made unambiguous
Renamed `leo-product-eng-pre-launch-sweep` to `leo-product-eng-web-pre-launch-sweep` (it shared a name with the security sweep but covers the UX lens) and `leo-platform-satellite-app-handoff` to `leo-platform-satellite-app-linking` (it is not `leo-shared-handoff`). Moved `leo-prod-ops-hotfix` to `leo-platform` as `leo-platform-hotfix` (it is git-flow work) and the `urgent-fix` alias with it. Folded `leo-product-pm-reviewer-prd-review` into `leo-product-pm-reviewer` (one lane, so one skill). Capability aliases such as `satellite-app-handoff` are unchanged. <!-- renames-skip -->

## Unreleased: Linear work goes through the CLI, not the MCP
The `updating-issues`, `prd-to-tracker-work`, `vote-loop` and ship `tracker-documentation` references and the adapter's `mechanics.md` name `linear` CLI commands (`issue view`, `issue query`, `issue comment list`, `issue update -s`, `project list`, `milestone list`, `team states`) instead of MCP tool names; `leo-ctpo` no longer lists `mcp__linear__*` or `mcp__claude_ai_Linear__*` in `tools`.

## Unreleased: Linear and Sentry adapters are CLI-first
`leo-adapters-linear` binds the tracker port to the `linear` CLI and `leo-adapters-sentry` to `sentry-cli` plus the REST API (personal token in `~/.sentryclirc`, org via `SENTRY_ORG`), because the Sentry MCP returned 403. New `scripts/` for recurring work: Linear `find-duplicates.sh`, `create-issue.sh`, `my-open.sh`; Sentry `sentry-api.sh`, `sentry-issues.sh`, `sentry-issue.sh`, `sentry-resolve.sh`. Reads are allowlisted; creates, updates and resolves prompt.

## Unreleased: corpus audit cleanup
Dropped the leftover `leo-soft-skills` folder (fixed 4 red tests), synced 4 marketplace versions and added a per-plugin version test (07), renamed 3 eval folders to their skill names, refreshed ARCHITECTURE tiers and the wiki plugin count, marked old plans superseded, filled `AGENTS.md` repo keys (Base branch `main` now replaces the default protected set; 3 force-push guard tests run in a repo with no values), trimmed one duplicated sentence from `leo-ctpo` (0.9.1). Audit and outcome: `docs/raw_sources/audit-2026-12-10-corpus-audit-and-plan.md`.

## Unreleased: leo-qa corpus runs use the built artifact
`unattended-run.md` and `optimal-process.md` step 4: test-optimization and audit work runs on the built app (`next start`), contexts and the reruns of failed specs alike (`E2E_DEV_SERVER` unset, rebuild after product changes); the dev server is only for a coder's quick check of one new spec, and a red there is re-verified on the build before it is classified. `leo-qa` 0.6.7.

## Unreleased: leo-qa corpus goal can run unattended
New `references/corpus/unattended-run.md` in `leo-qa-test-suite-audit`: the goal is written as a condition a Stop hook can check (every row at max or carrying a blocked record: cause, owner, unblocking change), the run's standing grants (read-only scorer agents, spec and helper edits, layer moves, test ids and glossary keys, commit and push to the working branch, no questions), the cycle (worklist, static gate, context coverage check, all contexts in the background, triage together, rerun failed alone, independent rescore, artifact each iteration), the stop rule and the pitfalls seen in the first long run. `optimal-process.md` step 4 asks nothing in an unattended run. `leo-qa` 0.6.6.

## Unreleased: ctpo outbox (one place calls the adapters)
New `references/outside-requests.md` in `leo-shared-routing`: when dispatching roles, `leo-ctpo` puts outside data in the brief (`Outside data`), roles return wanted outside changes as `Outside requests`, `leo-ctpo` applies them and logs `Outside writes`; the person is asked for deletes, bulk (more than 5), unnamed targets and ports without an adapter. The three port-using skills get an `Outside step` (dispatched or direct), `leo-pm` and `leo-product-maintain` mention it in `Reports to`, new test case 36. Agent permissions: every role agent gets `disallowedTools: mcp__*`; the `leo-ctpo` tools line allows each adapter server (`mcp__linear__*`, `mcp__intercom__*`, `mcp__claude_ai_Sentry__*`) and test 36 keeps them in step. Design: `docs/raw_sources/superpowers/specs/2026-12-10-ctpo-outbox-design.md`.

## Unreleased: leo-adapters is independent
`leo-adapters` no longer has a registry row: its dependencies skill says it depends on no module and keeps only the `## Provides` table. Port skills read the repo's `Tracker`, `Support inbox` and `Error monitoring` keys straight from the repo vocabulary instead of the `repo-vocabulary` alias. Test 34 checks it stays independent; `modules.md` and `docs/raw_sources/adapters.md` say so. `leo-adapters` and `leo-registry` 0.1.1.

## Unreleased: leo-qa test-architecture skill back under budget
The test-base refactor rules move from `SKILL.md` into `references/refactoring-the-test-base.md` (SKILL.md keeps a one-line summary and a pointer); the dangling `references/corpus/optimal-process.md` pointer is dropped. `leo-qa` 0.6.4.

## Unreleased: leo-guardians is independent
Removed `leo-guardians-dependencies` (and its evals), the registry `modules.md` section and the stray `convention-audit` alias in a guard doc. The plugin is hooks and lint rules only: no registry entry, no alias, no other plugin named. Test 33 skips it, test 34 checks it stays independent. Version 0.4.3.

## Unreleased: router is named ctpo again
`leo-router` is renamed back to `leo-ctpo` (plugin, agent, skills `leo-ctpo-*`). Only identifiers change; registry aliases stay. Version 0.8.0. Earlier entries keep the names of their time.

## Unreleased: leo-adapters (ports and adapters for outside tools)
New plugin `leo-adapters` (13 plugins): three vendor-neutral ports as capability aliases (`tracker`, `support-inbox`, `error-monitor`) and one adapter skill per product (Linear, Intercom, Sentry) holding the MCP tool names, connection steps, permissions and vendor mechanics. The router lost its 22 MCP tools; `create-tracker-issue`, `prd-to-tracker-work` and `write-support-articles` no longer carry `mcp__` `allowed-tools` and use the ports; their Linear and Intercom mechanics moved into the adapters. ActiveCampaign had no consumer and is dropped.

## Unreleased: registry split out of the router (11 plugins become 12)
New plugin `leo-registry` holds the registry (`leo-registry` skill: alias table and modules map) and the repo vocabulary (`leo-registry-repo-concepts`); it depends on nothing. Every other plugin, the router included, has one required `registry` row pointing at it, so the router is a peer and not the root. `leo-router` keeps the agent, `leo-router-assign-issue` and `leo-router-manager-onboard`. Migration: install `leo-registry`; repos naming `leo-router-repo-concepts` or `leo-router-registry` need `leo-registry-repo-concepts` and `leo-registry`. Every plugin patch-bumped; the router minor.

## Unreleased: documented rule for leo-shared use
The registry and ARCHITECTURE now say that plugins using knowledge aliases that resolve into `leo-shared` is expected, optional and not a declared dependency. No behaviour change. `leo-router` patch bump.

## Unreleased: leo-pm-reviewer agent and mandatory reporting
New agent `leo-pm-reviewer` in `leo-product` (preloads `leo-product-pm-reviewer` and `leo-product-pm-reviewer-prd-review`); `leo-head-of-product` directs it as a sixth product role and sends every leo-pm output to it. Every agent file now carries a `**Reports to:**` line stating that reporting is mandatory (outcome first, what changed, checks run, what is unverified); `tests/cases/35-agents-report.sh` fails when an agent lacks it.

## Unreleased: routing method moves to leo-shared
`leo-router-manager-playbook` becomes `leo-shared-routing` (registry alias `routing`, knowledge): the whole method (tiers, plan-route-brief, review, tier L, agent budget, e2e, CI, git, repo values and orchestrator layering) is a shared skill, so the router agent and `leo-head-of-product` both load it by the `routing` dependency. The router keeps `leo-router-assign-issue` and `leo-router-manager-onboard`. Repos or notes naming `leo-router-manager-playbook` need the new name.

## Unreleased: router and shared plugins (13 plugins become 11)
`leo-ctpo` is renamed `leo-router` (agent, skills `leo-router-*`, alias `tech-lead` becomes `router`). `leo-composition-root` is merged into it: the registry (`leo-router-registry`) and the repo vocabulary (`leo-router-repo-concepts`) now live in the router plugin, which depends on nothing; every other plugin's one `registry` row points at it. `leo-constitution` and `leo-soft-skills` are merged into `leo-shared` (skills renamed `leo-shared-*`, one dependencies skill). Migration: reinstall `leo-router` and `leo-shared`; the four old plugins are gone, and repos naming `leo-router-repo-concepts` under its old names (`leo-constitution-repo-concepts`, `leo-composition-root-repo-concepts`) need the new one. The name scanner now exempts only the router's registry and vocabulary skills.

## Unreleased: registry-only dependencies
Every plugin now depends on `leo-composition-root` only, through one required `registry` row in its dependencies skill. The composition root holds `references/registry.md` (alias to plugin and skill or agent, with Need) and the repo vocabulary, which moved from the constitution as `leo-composition-root-repo-concepts`; repos naming `leo-constitution-repo-concepts` need the new name. The role-word table `role-words.md` in `leo-ctpo` is folded into the registry. Plugin text names no other plugin or skill; `tests/cases/34` and `tests/registry-name-scan.py` enforce it, with the `leo-admin` commands and `tests/registry-name-allowlist.txt` as the exceptions. Registry rows are typed: a `capability` row names only the owning plugin, and that plugin's dependencies skill has a `## Provides` table mapping the alias to its own skill or agent; a `knowledge` row names the exact skill. Patch version bump for all 13 plugins.

## Unreleased: leo-admin-commands and leo-personal merge into leo-admin
One `leo-admin` plugin (0.4.0) holds the user-invoked commands (`commands/`) and the owner's preferences skill (`skills/leo-admin-preferences`, was `leo-personal-preferences`). The two old plugins are gone; reinstall `leo-admin`. It has one dependencies skill, `leo-admin-dependencies` (optional `agent-conduct`, required `repo-vocabulary`). The Hermes manifest lists `commands` only, because it takes one skills path.

## Unreleased: eval cases grouped by skill
Behavior cases moved from `plugins/<plugin>/evals/<skill>-<kind>/` to `plugins/<plugin>/evals/<skill>/<kind>/` (`fires`, `skips`, `quality`), so each skill's cases sit in one folder. `claude plugin eval` reads a single `evals/` per plugin (no per-skill roots, no `..` in `--eval-dir`), so the folders stay under the plugin's `evals/`. `scripts/evals/generate-cases.py` and `CONTRIBUTING.md` follow the new layout.

## Unreleased: star layout, workers report to a manager
`leo-product`, `leo-platform`, `leo-qa`, `leo-security`, `leo-dev-ex`, `leo-prod-ops` and `leo-librarian` now depend only on `leo-constitution` and `leo-soft-skills` (tested). Where a worker needs another role's rule or gate it says it in plain words and the manager's brief supplies the skill (`leo-ctpo-manager-playbook/references/role-words.md` maps each word); the rule is in `leo-constitution-agent-behavior-rules/references/subagents.md`. The test-architecture rules are back in `leo-qa`. Plugin renamed `leo-prodops` to `leo-prod-ops`.

## Unreleased: dependencies removed batch by batch
Batches 2 to 8. `leo-soft-skills` (0.6.0) depends only on the constitution; the manager playbook and onboard skills moved to `leo-ctpo` (0.5.0) as `leo-ctpo-manager-playbook` and `leo-ctpo-manager-onboard`. `leo-prod-ops`, `leo-security` and `leo-librarian` (0.3.1, 0.3.1, 0.4.1) inlined or dropped pointer-only dependencies. The pre-launch sweep and the test-architecture rules moved from `leo-qa` (0.6.0) to `leo-product` (0.6.0) as `leo-product-eng-web-pre-launch-sweep` and `leo-qa-test-architecture-rules`; QA reaches them through the `launch-readiness` and `test-strategy` aliases. Tests enforce that the base plugins depend at most on the constitution; the remaining cycles live in the product, QA, platform, DevEx and tech-lead cluster (see `ARCHITECTURE.md`).

## Unreleased: master is never back-ported to dev when staging sits between
`leo-platform` 0.4.1: `leo-platform-backport` always merges the `Base branch` (staging) into the integration branch, never the `Release branch` (master); a request to back-port the release branch stops. Changed: `leo-platform-backport/SKILL.md` and `references/backport-execution.md`.

## Unreleased: leo-constitution depends on no other module
Batch 1 of removing dependencies. `leo-constitution` (0.3.1) no longer names or depends on any other plugin: pointers were deleted, the few rules it leaned on were stated in its own words (a plan opens with a Summary, a subagent brief forbids stash and checkout), the concept table lost its "Used by" column (consumers cite the key, not the other way round) and its parsers (setup, session warning, tests) accept the three-column table. Test case 33 asserts the layering.

## Unreleased: modules are plugins, one entry point for dependencies
Corrects the previous modules change: a module is a plugin, not a skill or a capability, and a module refers only to itself. Where it needs another module it says "the `<alias>` dependency"; the alias is defined in that plugin's own `<plugin>-dependencies` skill, the single entry point (module, the skill or agent it resolves to, required or optional, fallback when not installed). `leo-composition-root` (`references/modules.md`) describes what each plugin provides and which modules it depends on. Aliases are generic capability terms that do not resemble skill names (for example `branch-workflow`, `frontend-quality`, `quality-gate`), so a dependency is never confused with the skill it resolves to. `leo-ctpo` refers to its direct reports through aliases. Test case 33 checks that every plugin is described, has a dependencies skill, every alias used is defined and every alias resolves. All 14 plugins are bumped one minor version.

## Unreleased: modules and dependency skills
The composition root now speaks about modules (capability contracts, about 35) instead of role phrases. `leo-composition-root` keeps the rules in `SKILL.md` and the module table in `references/modules.md`: each module has a contract, operations and the implementing agent or skill. Every plugin gets a `<plugin>-dependencies` skill listing the modules it needs, what each is used for, required or optional, and what to do when one is unbound; its other skills say "the `<module>` module" (with an operation in parentheses). About 440 role phrases became module references. `leo-guardians` now ships a `skills/` folder (manifest updated). New test case 33 checks that every module a plugin names is bound, every bound implementation exists and every plugin has a dependencies skill. All 14 plugins are bumped one minor version.

## Unreleased: composition root, leo-personal, QA and Security agents
New `leo-composition-root` plugin (0.1.0): one skill that maps every role plugins refer to onto its agent, skill and plugin, so plugins name roles and never each other. `leo-ctpo` (0.2.2) delegates only to its direct reports (product hub, QA, Security, platform manager, product maintainer, DevEx, Librarian) and never to the hub's product roles; it, `leo-ctpo-assign-issue`, the manager playbook and `leo-head-of-product` use role names. New agents `leo-qa` (0.3.2) and `leo-security` (0.1.2). Role-name rewrite also bumps `leo-dev-ex` 0.2.1, `leo-librarian` 0.2.5, `leo-platform` 0.2.4, `leo-prod-ops` 0.1.1 and `leo-personal` 0.1.1. New `leo-personal` plugin (0.1.0) with `leo-personal-preferences` (bypass mode, never commit plan/spec docs). `leo-soft-skills` 0.3.3 adds `leo-soft-skills-impersonate-role`. `leo-constitution` 0.2.4: gates (plan, merge or push, bugs) are `ask-user` confirmations, never a typed "go"; the auto-approve rule says auto mode; a feature map is read before exploring files; third-party password, payment and CAPTCHA steps are proposed to the agent with `ask-user`. `leo-product` 0.3.5. Test 31 accepts a pointer to the composition root as well as to the stand-ins skill.

## Unreleased: CI watches run in the background, every minute or every two
`leo-platform` 0.2.3 and `leo-qa` 0.3.1: a CI watch is `gh run watch <id> --exit-status --interval <s>` with `run_in_background`, never in the foreground (a foreground watch blocked a turn for the full Bash timeout). PR Checks and other short workflows poll every minute (`--interval 60`); Pre-promotion, post-master E2E and other long workflows every 2 minutes (`--interval 120`). Changed: `leo-platform-git-flow-release/references/polling-and-ci-waits.md`, `leo-platform-promote/references/promote-execution.md`, `leo-qa-ci-failure-fixer/references/watch.md`.

## Unreleased: TYPE-003 keeps only the leading rule
`leo-product` 0.3.4: `TYPE-003` (design corpus) no longer measures line length or asks to cap the container in characters, and the `corpus-conflict` with DESIGN.md's Column Measure Rule is gone: the column sets the width (Jimmy's vote of 14/11, PLA-554). The rule keeps leading of 1.4 or more for running text. The checklist line follows.

## Unreleased: wiki drops the harness-portability page
The harness-portability page is removed from the wiki in both languages (`docs/wiki/concepts/` and `docs/wiki/en/concepts/`), with its index entries and the links to it. The raw sources it summarised are unchanged.

## Unreleased: wiki language toggle, English copy of the wiki
`leo-librarian` 0.2.4: the viewer template has a language toggle. A translated copy of the wiki in `<Wiki directory>/<code>/` (same tree and index file) is detected by `leo-build-wiki-viewer.py`; the sidebar then shows a button that opens the same page in the next language, swaps the viewer labels and `<html lang>`, and remembers the choice (first visit follows the browser language). No translation folder, no button. `references/wiki-spa.md` and `page-style.md` describe the convention. This repo's wiki is Italian at `docs/wiki/` with the English pages in `docs/wiki/en/`.

## Unreleased: localized wiki viewer, Italian wiki
`leo-librarian` 0.2.3: `leo-build-wiki-viewer.py --language "<Wiki language>"` writes the viewer's labels (contents, copy, theme, previous and next, loading and error text) and `<html lang>` in the wiki's language; English and Italian are built in, others fall back to English with a warning. The curate-wiki step 6 passes the key, and `references/page-style.md` says pages, headings and diagram labels follow it. This repo's wiki is now Italian.

## Unreleased: setup hook check reads the settings registration
Since the guard hooks moved from the plugin's `hooks.json` to settings, `leo-setup.py`'s hook check reported `wired` whenever `leo-guardians` was enabled, even with no guard registered, and flagged a repo-level registration as a duplicate. It now reads the guards from `hooks.settings.json` and looks for them in `~/.claude/settings.json` and the repo's settings files: `wired` means every guard is registered somewhere, `missingHooks` lists the rest, and a duplicate is a guard registered in two files.

## Unreleased: marketplace renamed, Hermes manifests back, product hub routing, root feature map
- The marketplace is now `leo-agent-plugins`, the repo's name; install with `<plugin>@leo-agent-plugins`.
- Every plugin has its Hermes `plugin.json` at the plugin root again; `tests/cases/07` checks its name and version against `.claude-plugin/plugin.json`.
- `leo-product` 0.3.3, `leo-ctpo` 0.2.1, `leo-soft-skills` 0.3.2: `leo-head-of-product` is the only way to reach a product role. `leo-pm` hands design and code to it; `leo-ctpo` and the manager playbook dispatch every product-role step (including the tier M coder and reviewer) as the hub acting as that role. The hub gains `Edit` and loads the impersonated role's skills first.
- `leo-soft-skills` 0.3.2, `leo-constitution` 0.2.3: the `Feature map` fallback is the root `FEATURE_MAP.md`; this repo's map moved there.
- `leo-librarian` 0.2.1: `leo-librarian-curate-wiki` rebuilds `<Wiki directory>/index.html` after every write with `scripts/leo-build-wiki-viewer.py`: a single-page viewer (Markdown and Mermaid, sidebar from the index file) with the pages embedded, so it opens from `file://`.
- `leo-librarian` 0.2.2: the viewer template is an editorial reading layout after a design review (score 59, AI slop F): Source Serif 4 embedded under OFL-1.1, warm OKLCH paper and ink tokens with a dark remap, one accent, a 38rem measure, a standfirst under each title, 32px link targets and 44px on touch, booktabs tables, hairline-ruled diagrams themed from the same tokens and loaded only when a page has one, right-aligned number columns, and a sidebar built from the index's list links that the start page does not repeat. The page contract swaps the TL;DR label for a standfirst, and the new `references/page-style.md` sets the copy rules (no bold-label lists, code font only for literals, sentence case, no em dashes) and requires a design review for template changes.
- Wiki: 16 curated pages in `docs/wiki/` (concepts, domains, infrastructure) consolidating `docs/raw_sources/` and the plugins' skills, rewritten to the page style; the index is a start page.
- Docs: stale paths, counts and pre-reorg names fixed in README, ARCHITECTURE, CONTRIBUTING and the reference docs; Wiki keys set for this repo.

## Unreleased: harness portability seams
Repo values resolve from `AGENTS.md`, then `CLAUDE.md`, then `.claude/CLAUDE.md`, then `.claude/repo-values.json` (`leo_instruction_files` in `leo-lib.sh`; `scripts/setup` reads and updates `AGENTS.md`, `scan` adds `instructionsFile`). Skill, agent and reference text uses capability words (`ask-user`, `cheap`/`standard`/`strong` model) mapped in `docs/raw_sources/harness-mapping.md`; Claude still receives the explicit names through `plugins/leo-guardians/rules/leo-harness-mapping.md` at SessionStart, and `tests/allowlist-claude-terms.txt` lists the permanent exceptions. Guard input parsing is isolated in `leo_hook_field` and `plugins/leo-guardians/hooks/leo-guard-contract.md` documents each guard's event, input and decision. Every file naming a `superpowers:` skill points at `leo-constitution-superpowers-stand-ins`. No second-harness adapter was built or tested.

## Unreleased: leo-ctpo as the default agent
The settings template sets `agent: leo-ctpo`, and `leo-setup.py apply --global-settings` merges the template into `~/.claude/settings.json` (backup first, `--dry-run` shows the diff). Opt-in, because the template also sets model and permissions.

## Unreleased: leo-product-pm-reviewer-prd-review
New `leo-product` skill `leo-product-pm-reviewer-prd-review`: the PRD audit lane of `leo-product-pm-reviewer` (problem statement, success metrics, acceptance criteria, tracker linkage, edge cases, P0 to P3 scale) as its own skill, which the reviewer now points to. Also: live instructions no longer name skills and agents from before the reorg (the CI failure fixer, the promotion PR and dev-servers skills, the three coder agents, the retired reviewer agent, the maintain agent and the install-prerequisites skill); the install hook message now points at `scripts/setup/leo-setup.py`, the design critique feedback file is `~/.claude/leo-design-critique-review-feedback.jsonl`, and the tracker, PR-key and copy skills state their rules themselves instead of citing hooks that were pruned.

## Unreleased: two rules moved up from Plannix
`leo-product-eng-better-auth` core reference: a Better Auth field change ships with its SQL migration. `leo-product-eng-frontend-craft-rules` performance reference: a skeleton is the component's own markup, not a copied layout.

## Unreleased: six Grit rules move into leo-guardians
`leo-no-vendor-sdk-in-modules`, `leo-no-sst-stage-branching-in-stack`, `leo-no-legacy-vocab-in-persistence-file`, `leo-no-handler-construction-in-route`, `leo-no-command-execute-payload` and `leo-no-card-secondary` now live in `plugins/leo-guardians/biome-plugins/` with bad and good fixtures (tier 2, path-scoped, not registered). `leo-no-owned-table-in-host` stays in the Plannix repo because it names wealth-es tables.

## 0.3.1: feature map carries domain terms
`leo-soft-skills-feature-map` entries gain a **Terms** field (at most 5 `term: meaning` lines) and an update rule: a renamed or new domain word updates its entry in the same PR. Replaces a separate glossary skill. Idea from Pocock's skills.

## 0.2.1: constitution asks for short replies
`leo-constitution-agent-behavior-rules` gains a "keep replies short" rule under Output and documents, pointing at `leo-dev-ex-cut-text` for trimming existing text.

## Unreleased: leo-qa-journey-walk
New skill `leo-qa-journey-walk` (adapted from the SFIAMMER `journey-walk`, credited in `NOTICE.md`): persona by entry-point matrix walked on a deployed stage, plus a launch checklist (emails, reminders, tracking, dates). Report-only; a broken row feeds `leo-platform-merge-gate`. Separate from `leo-product-eng-web-pre-launch-sweep`, which sweeps UI quality lanes.

## 0.2.0: leo-dev-ex-cut-text
New `leo-dev-ex` skill `leo-dev-ex-cut-text`: shorten a skill, prompt, doc or reply without losing a fact (limits, cut and keep lists, moves, measure-diff-measure method). Preloaded by the `leo-dev-ex` agent. Idea from the cstfu plugin.

## Unreleased: leo-soft-skills-feature-map
New skill `leo-soft-skills-feature-map` (adapted from the SFIAMMER `feature-map`, credited in `NOTICE.md`): rules in `SKILL.md`, the build, entry format and stale-check procedures in `references/`. New `Feature map` concept key. `leo-setup scan` reports `featureMap` (missing or present, with the entry count) and the TUI Apply screen shows it; setup never builds the map.  It lives in `leo-soft-skills`: every agent (orchestrator, planner, coder, reviewer) uses the map.

## 0.3.1: coding principles ask whether it needs to exist
`leo-product-eng-coding-principles` Simplicity opens with "does it need to exist" before the reuse check and names the never-cut areas; the coder report line 5 also names what was chosen not to be built. Idea from the ponytail plugin.

## Unreleased: add-skill-to-organization checks that a skill is generic
`leo-dev-ex-add-skill-to-organization` gains step 2b and `references/generic-check.md`: before scoring, each skill goes through the vocabulary technique (product names become concept keys) and the policy/exec refactor (mechanics out of `SKILL.md`), and is classed generic, fixable or repo-specific. Repo-specific skills are not placed in a plugin.

## Unreleased: merge-gate placed in the organization
`leo-platform-merge-gate` is preloaded by the `leo-platform` agent (it owns the ship lane that now depends on it) and listed in the agent's lanes.

## Unreleased: ship asks the merge gate first
`leo-platform-ship` step 5 now needs a `leo-platform-merge-gate` verdict before it merges; `STOP` and `HUMAN-REVIEW` end the run and invoking `ship` does not override them.

## Unreleased: leo-platform-merge-gate
New skill `leo-platform-merge-gate` (adapted from the SFIAMMER `merge-gate`, credited in `NOTICE.md`): one verdict per PR, `AUTO-MERGE`, `HUMAN-REVIEW` or `STOP`, from the repo's vocabulary keys. `references/verdict.md` holds the ordered checks (green run on the head SHA, domain owners, evidence in the PR body), `references/merge-steps.md` the merge, landing proof and hand-off.

## 0.2.1: ship checks QA sign-off
`leo-platform` (0.2.1): `leo-platform-ship` stops before the merge when a tier M or L change has no QA sign-off verdict, like the security gate.

## 0.3.0: security rules move to leo-product
`leo-security-rules` is now `leo-product-eng-security-rules` in `leo-product` (0.3.0), because coders write against it. `leo-security` (0.1.1) keeps the independent pre-launch sweep and sign-off gate.

## 0.2.0: Osmani-derived rules, agent-budget fix, doubt step, doc-drift check
`leo-guardians`, `leo-constitution`, `leo-librarian`, `leo-soft-skills`, `leo-ctpo`, `leo-product`, `leo-qa` and `leo-platform` go to 0.2.0 so installed copies refresh (a same-version plugin is not re-fetched). Changes: the agent budget is asked before any subagent dispatch, research included; edit-time suppression guard hook; doubt-before-a-decision in `subagents.md`; engineering decision records and the git-order drift check in the librarian; observability and DynamoDB/Lambda performance references; idempotency, mutation-probe, debugging, browser-untrusted-content and plan-slicing rules. `leo-security` stays at 0.1.0 (new plugin).

## Unreleased: leo-security plugin
New `plugins/leo-security`, a peer of `leo-qa`, outside `leo-product`: `leo-security-rules` (threat model, resource ownership, personal data, headers, dependencies; adapted from addyosmani/agent-skills, MIT), `leo-security-pre-launch-sweep` and `leo-security-sign-off` (an advisory PASS/BLOCK gate after QA sign-off). `risk-categories.md` gains a forced-critical resource-ownership category; `leo-qa-sign-off` and the `leo-ctpo` agent name the second sign-off.

## Unreleased: setup enables the plugins in settings.local.json
`leo-setup.py apply --install-plugin` (and the TUI Apply) also sets `enabledPlugins` for every `leo-agent-plugins` plugin in the repo's `.claude/settings.local.json`, keeping its other content; `scan` reports `pluginsNotEnabledLocally`.

## Unreleased: setup verifies the hook wiring
`leo-setup.py scan` reports `hooks`: whether `leo-guardians` is installed and enabled, and any hook entry in the repo's `.claude/settings.json` or `settings.local.json` that duplicates the plugin's hooks (it would fire twice). Setup writes no hook entries; the plugin's `hooks.json` is the single wiring.

## Unreleased: setup installs the leo-agent-plugins plugins
`leo-setup.py` reports `missingPlugins` in `scan`, installs them with `apply --install-plugin <name|all>` (dry-run lists them) and lists them on the TUI Apply screen, so the vocabulary table (`leo-constitution`) and the other plugins come with the guardians prerequisites.

## Unreleased: prerequisites moved into leo-guardians
`scripts/setup/prereqs/` and `leo-prereqs.py` moved to `plugins/leo-guardians/prereqs/` and `plugins/leo-guardians/hooks/leo-prereqs.py`, so the session and gate hooks run from an installed copy of the plugin. The vocabulary warning finds the concept table in a sibling `leo-constitution` plugin (repo checkout or the plugin cache) and stays silent when it is absent. `leo-setup.py` and both `leo-install.py` copies, the tests and the docs follow the new paths.

## Unreleased: ts-core and dev-servers hooks dropped
`leo-check-ts-core` (grep heuristics the linter does better; cast, `undefined` and naming rules belong in Biome) and `leo-report-dev-servers` (report-only noise on every Stop; the `leo-soft-skills-dev-servers` skill covers it) are removed from `leo-guardians`. The other four ported guards stay.

## Unreleased: six guards ported into leo-guardians
`leo-guard-git-footguns`, `leo-guard-lockfiles`, `leo-check-ts-core`, `leo-report-push-sha`, `leo-report-dev-servers` and `leo-load-core` (with `rules/leo-constitution.md`, loaded at SessionStart) moved from the vendored Plannix `.agent-catalog/plugins/leo` into `plugins/leo-guardians`, so the vendored copy can be deleted. The `tests/cases/21` count check no longer double-prints `0`.

## Unreleased: emil-* skills vendored as frontend and design craft rules
The 18 `emil-*` skills (Emil Kowalski's design-engineering practice) are consolidated into the existing structure, credited in each skill's `NOTICE.md`. New skills: `leo-product-eng-frontend-craft-rules`, `leo-product-design-visual-foundations-rules`, `leo-product-design-color-rules`, `leo-product-design-typography-rules`, `leo-product-eng-web-pre-launch-sweep`. Merged as references: component API into `leo-product-eng-react-component-rules`, animation guide, patterns and techniques into `leo-product-design-ui-motion-rules`, unslop-writing into `leo-product-design-ui-copy-rules` (with a short plain-voice section), the live variant picker into `leo-product-design-ui-prototype-design`, unslop-design into `leo-product-design-reviewer-critique-review`. `leo-design` and `leo-eng` preload the new skills; stale `emil-*` names in the critique review's code lens now point to the plugin's skills.

## Unreleased: new leo-soft-skills plugin
`leo-manager-onboard`, `leo-manager-playbook` and the four constitution soft skills (`leo-shared-core-agent-behavior-rules`, `leo-shared-core-engineer-roles`, `leo-shared-core-repo-concepts`, `leo-shared-core-superpowers-stand-ins`) moved into `plugins/leo-soft-skills/` — a soft-skills plugin outside the role hierarchy that every agent can rely on. `leo-constitution` is now infrastructure-only (hooks, bin, settings, biome-plugins, no skills). `leo-managing-agent` removed. <!-- renames-skip -->

## Unreleased: shared-core plugin renamed to leo-constitution
The `leo-shared-core` plugin is now `leo-constitution` (folder, `plugin.json` name, the `leo-local` marketplace entry and source path, slash names `/leo-constitution:<skill>`, `tests/lib.sh` `ROOT`, the installer's `PLUGIN` path, and the manifest generator); the row is in `scripts/leo-renames.tsv`. Skill names are unchanged. <!-- renames-skip -->

## Unreleased: plugin renamed to leo-core-plugin, policy split from mechanism
The generic plugin `leo-coding-harness` is now `leo-core-plugin` (folder, both manifests, the marketplace entry, the slash names `/leo-core-plugin:<skill>`, the vendored-copy detection in `hooks/leo-prereqs.py` and `hooks/leo-lib.sh`, and the dependency in `leo-orchestration-helpers`); the row is in `archive/leo-renames.tsv`, so the vendored copies in other repos update with one script run. The repo itself is `leo-agent-plugins`. <!-- renames-skip -->

Skills now split policy from mechanism: `SKILL.md` carries the rules and the output contract, `references/` carries the commands, and `scripts/` carries the code. `leo-qa-ci-failure-fixer` is the first: its `SKILL.md` drops from 9.6 KB to 5.5 KB, the failing-job lookup moves to `skills/leo-qa-ci-failure-fixer/scripts/leo-ci-failures.py` (`--sha`, `--run`, `--pr`, `--json`; it resolves the job id `gh run view --log-failed --job` needs, and exits 1 on error so a failed query is never read as green), and the second pass, fan-out mandate, coordinator merge, targeted verification and push move to `references/ci-diagnosis-execution.md`. `ARCHITECTURE.md` explains the split and the consequences it has for the rest of the repo; `CONTRIBUTING.md` keeps the workflow.

Twenty-one skill descriptions are reworded so their plain YAML scalar holds no `": "` (a dash or a comma instead of a colon), the `argument-hint` values that YAML read as flow sequences are quoted, and `leo-prod-ops-write-support-articles`'s `allowed-tools` becomes the comma-separated string. The frontmatter the harness parses stays `description: Use when ...` unquoted, as the test suite requires.

## Unreleased: leo-product-eng-ddd-cqrs-backend within the skill budget
`leo-product-eng-ddd-cqrs-backend` moved the handler-layout, handler-file and flows-vs-commands rules into `references/cqrs-and-fcis.md` to stay under the 9.5 KB skill budget.

## Unreleased: leo-platform-satellite-app-linking
New skill for creating a satellite app that the main app hands users to, stage by stage: the stage comes from the satellite's own env (never from the visitor), one address per stage, env scoped per branch, the hand-off env var on the main app, sign-in redirects and backend CORS origins per stage, verify and rollback. Hosting steps (project settings, branch aliases, env commands, deploys, reading runtime logs) are in `references/vercel.md`; the repo's own satellite names and addresses stay in its `leo-working-with-<repo>` skill.

## Unreleased: triage skills renamed and split
`leo-plan-fixes` is now `leo-product-operate-prod-error-triage`, with a new sibling `leo-product-operate-nonprod-error-triage` (same references, non-prod scope); `leo-check-learnings` is now `leo-capture-session-learnings`; new `leo-dependabot-pr-triage` (generalized from the old Plannix command, report-only). Rows in `archive/leo-renames.tsv`; the old `leo-capture-session-learnings` to `leo-check-learnings` row is removed so the table has no cycle. <!-- renames-skip -->

## Unreleased: layer placement mode in leo-qa-test-suite-audit
`leo-qa-test-suite-audit` has a fourth mode, `references/layer-placement-mode.md`: rank checks by layer (code, type checker, lint rule, unit, mocked e2e, skills and rules) and move each to the lowest layer that can catch it. It covers the inventory queries (unregistered lint plugins, hook greps, source-scanning tests, runtime tests of type facts, per-package compiler flags), the scope check before deleting a duplicate, counting hits on the glob's files only, fixture-first rules, shrink-only path exclusions, and the PR split.

## 0.6.1: prereq record fixes
`biome-plugin-pack` now has its inventory file and summary row; the orphan `biome-no-as-cast` template, inventory file and row (superseded by the pack) are removed. `leo-product-eng-coding-principles` points at `rules/leo-constitution.md` instead of a nonexistent `leo-constitution` skill.

## 0.6.0: flat skills, split tests and inventory
Skill folders are flat (`skills/<name>/`, one `./skills/` entry in the manifest); the phase of each skill is listed in `docs/skills.md`. `tests/run.sh` is a runner over `tests/lib.sh` and one file per section in `tests/cases/`. `prereqs/INVENTORY.md` keeps the conventions and summary; each prerequisite's details moved to `prereqs/inventory/<id>.md`. `leo-third-party` left the marketplace and lives in `third-party/` (not an installable plugin here). Evals stay in `plugins/<name>/evals` because `claude plugin eval` reads them from below the plugin.

## 0.5.1: corpus review fixes
Fixed the contradictions, duplicated rules, broken pointers and unenforced rules a whole-corpus review found: DDD and forms rules (`find()` returns `null`, explicit nulls in serializers, Row types live in `implementations/`, handlers never compose handlers, module dependencies are legal and asynchronous events are preferred, the submit mapper omits absent fields on an edit), git and testing rules aligned to one owner each, product and repo names removed from generic skills (the test scan now covers more of them), and the Plannix secret and dev-server runbooks merged into one file each that keeps only Plannix values. Consent conflicts settled: umbrella sub-PR coders commit and push with hooks off from their detached worktrees, the back-port after a base merge is automatic while merges to shared branches still ask, a feature branch is pushed without asking (the test-audit rule is scoped to shared branches), and the agent never merges a promotion PR.

## 0.5.0: skills consolidated
21 skills were folded into the skill that already owns their topic (rules copied verbatim into the survivor's `references/`, eval cases moved with them), and two new skills replace five: `leo-product-eng-app-routing-rules` (TanStack Router and Next.js Pages Router) and `leo-platform-sst-stage-ops` (CloudFormation export removal, secret fixes, full stage wipe). Slash names that no longer exist: `leo-pb` (now `leo-rank-next-actions`), `leo-apply-pr-comments` (now `leo-add-coding-rule`), `leo-leo-design-refs` (now `leo-product-design-ui-prototype-design`), `leo-convert-interaction-test` (now `leo-qa-test-architecture-rules`), `leo-platform-retarget-branch` (now `leo-rebase-pr-stack`), `leo-unattended-workflows` (now `leo-shared-core-agent-behavior-rules`), `leo-skill-installation` (now `leo-shared-core-agent-behavior-rules`), `leo-tanstack-router` (now `leo-product-eng-app-routing-rules`), `leo-nextjs` (now `leo-product-eng-app-routing-rules`), `leo-frontend-data-flow` (now `leo-product-eng-reviewer-frontend-load-speed`), `leo-storybook-run` (now `leo-start-dev-servers`), `leo-e2e-spec-drift` (now `leo-qa-test-suite-audit`), `leo-triage-errors` (now `leo-plan-fixes`), `leo-frontend-diff-audit` (now `leo-product-eng-reviewer-convention-audit`), `leo-capture-session-learnings` (now `leo-check-learnings`), `leo-platform-backport` (now `leo-branch-promotion-pr`), `leo-cfn-export-removal` (now `leo-platform-sst-stage-ops`), `leo-fix-secret-issue` (now `leo-platform-sst-stage-ops`), `leo-full-wipe-stage` (now `leo-platform-sst-stage-ops`), `leo-prune-landed-branches` (now `leo-dev-ex-repo-declutter-cleanup`), `leo-release-sequencing` (now `leo-platform-persisted-schema-migration`). Every old name is a row in `archive/leo-renames.tsv`; run the apply script on a repo or memory folder that still names them. <!-- renames-skip -->

## 0.4.0: corpus cleanup
`leo-constitution-repo-concepts` is the one home of the concept map (moved from `leo-platform-git-flow-release/references/repo-concepts.md`) and adds the stop-ask-save protocol and four policy keys (`Typecheck policy`, `CI wait policy`, `Safe agent cap`, `UI PR screenshot policy`).
The `leo-px-*` skills are generic: `leo-write-team-messages`, `leo-storybook-run`, `leo-start-dev-servers`, `leo-fix-secret-issue`, `leo-product-design-ui-prototype-design` (merges the two prototype skills), the corpus refresh in `leo-qa-test-suite-audit`, and the module refactor in `leo-product-eng-ddd-cqrs-backend` (`references/refactor-module.md`). Plannix values live in `leo-working-with-plannix`; the slash names `/leo-plannix:leo-px-*` are gone. `leo-shell-command-safety` is new (split from `leo-shared-core-agent-behavior-rules`); the "moved to" stubs are one-line pointers. <!-- renames-skip -->
Tests now enforce: no product name in generic skills outside an example or a file named for it, descriptions under 300 characters, SKILL.md under 9.5 KB, references resolve. Added concept `Log store`. Skills sit in spec-driven phase folders `skills/0-core` to `skills/7-analysis` (specify, plan, implement, verify, ship, maintain, and analysis tools for refactors and developer experience), listed in `plugin.json`; names and slash names are unchanged.
Second audit (two independent readers, every file): fixed the broken `plannix-keys` fence (8 keys sat outside it), a blank row that split the concept table, find-and-replace damage in `leo-ship-feature-pr`, `leo-dev-ex-repo-declutter-cleanup` and `leo-cfn-export-removal`, and 14 undefined keys (rows added; `Install command` is one name). Conflicts settled to one owner: typecheck scope (`Typecheck policy`; a coder never runs the root check), plans folder (`Plans folder`), umbrella timing (`leo-release-sequencing` owns it), `null` not `undefined` from `find`, handler shape (wiring layer vs DDD handler class), CI wait (`CI wait policy`), human-only statuses, core-test count (exactly one per goal), animation duration, undefined-key protocol (`leo-shared-core-repo-concepts` only). Italian copy and product names in generic skills became language-neutral text and keys (`Issue language`, `Copy language`, `Housekeeping project`). Provenance prose and self-duplicated blocks removed. <!-- renames-skip -->
`leo-cinema-milano` is gone: its rules live in `leo-product-eng-react-component-rules`, `leo-tanstack-router` (`references/start-server-functions.md`), `leo-product-eng-ddd-cqrs-backend`, `leo-product-eng-typescript-rules`, `leo-product-design-ux-rules`, `leo-leo-design-refs`, `leo-product-eng-coder-spec-driven`, `leo-qa-test-architecture-rules` and `leo-qa-debug-bug-fix-verification` (`references/hosting-and-scheduling-gotchas.md`); its repo values are the example block in `docs/repo-values.md` (new keys `Module root`, `Server functions folder`, `Import alias`, `Worktrees folder`). Not carried over: "commit or push only when asked" (it conflicts with the proactivity rule in `leo-core`). <!-- renames-skip -->

## 0.2.0 migration
Agents merged: `leo-rules-reviewer`, `leo-be-guidelines-auditor`, `leo-copy-conformance-reviewer`, `leo-secrets-exposure-reviewer` and `leo-e2e-test-updater` are replaced by `leo-reviewer`; `-v2` variants no longer exist; `leo-fullstack-coder` is new. Naming: skills, commands and agents tied to Plannix are `leo-px-*`, generic ones `leo-*`; every rename is recorded in `archive/leo-renames.tsv` and applied by `python3 archive/leo-apply-renames.py <path>... [--dry-run]` (run it on every repo or memory folder that references the old names; add a row for each future rename). Renamed: `leo-ship-feature-pr`, `leo-branch-promotion-pr`, `leo-production-hotfix-to-staging`, `leo-backport-staging-dev`, `leo-full-wipe-stage`, `leo-cfn-export-removal`, `leo-fix-secret-issue`, `leo-start-dev-servers`, `leo-sentry-triage-*`, `leo-platform-persisted-schema-migration`, `leo-ui-prototype-leo-design-page`, `leo-refactor-wealth-pillar`, `leo-intercom-fin-wiki` and `leo-plannix-tracking-quality` now carry `leo-px-`. <!-- renames-skip --> The orchestrator agent is now `leo-orchestrator` (plugin form `leo:leo-orchestrator`), so a repo that vendors an agent named `orchestrator` does not shadow it. Update any CLAUDE.md `## Orchestrator` section, memory or command that names the old agents. Coders run only the one spec file they wrote or changed (at most 2 workers); the orchestrator proposes context runs and anything wider for the user's consent.

## Earlier: moved from `~/.claude`
- **Typed skills (formerly commands; every former `commands/` entry is a skill and keeps its slash name; all of them are in the `leo-coding-harness` plugin, as `/leo-coding-harness:<name>`):** `/leo-coding-harness:leo-cfn-export-removal`, `leo-fix-secret-issue`, `leo-frontend-checklist`, `leo-full-wipe-stage`, `leo-write-handoff-note`, `leo-production-hotfix`, `leo-plan-fixes` (also builds the umbrella after the go), `leo-product-eng-pr-hygiene-gate` (also lints the PR body), `leo-triage-errors` (Plannix runs `plugins/leo-plannix/scripts/leo-sentry-triage.mjs` through its `Triage script` key; the script reads a user token from `~/.claude/.sentry-triage-token`). Most are Plannix-flavored (stages, `staging`/`dev`, Linear `DEV-` keys, org slug). Also ported from `~/.claude/commands`: `leo-platform-backport`, `leo-start-dev-servers` and `leo-prune-landed-branches`; the `leo-ship-feature-pr` skill ships a PR; the `leo-product-eng-preflight-checks` skill (overlap, AWS account, worktree ownership) and the `leo-e2e-spec-drift` skill (specs a merged src change may have broken) are report-only and agent-invoked (squash-merge, cleanup, back-port); `promote` was already `leo-branch-promotion-pr`. `leo-fix-secret-issue`, `leo-full-wipe-stage` and `leo-production-hotfix` live under `skills/` and run as `/leo-coding-harness:<name>`; `leo-prune-landed-branches` lives under `skills/` and runs as `/leo-coding-harness:<name>` (all user-invoked only, long steps in `references/`). Not ported: `triage-dependabot` (hard-coded home paths). <!-- renames-skip -->
- **Agent:** `leo-orchestrator` is the generic, repo-neutral orchestrator: it reads routing, conventions skill and auditors from the repo's CLAUDE.md `## Orchestrator` section. When the repo owns its own orchestrator (for example Plannix's `plannix:orchestrator`), it defers to it, asks once per conflict and saves the answer in a `leo-working-with-<repo>` skill. `leo-release-sequencing` holds the deploy-gate PR split; `leo-platform-git-flow-release` holds the fallback git flow. <!-- renames-skip -->
- **Rules:** none as always-loaded files; rules live in skills (git and debugging in `leo-qa-debug-bug-fix-verification` and `leo-platform-git-flow-release`, request conduct in `leo-constitution-agent-behavior-rules`, leo-design rules in `leo-product-eng-coding-principles`, TypeScript conventions in `leo-product-eng-typescript-rules`). The Plannix-only tip (duplicate zod versions in the pnpm store) is in `leo-working-with-plannix`.
