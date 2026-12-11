# Changelog

Only the latest 10 entries are kept here; older history is in `git log` (`git log -p -- CHANGELOG.md`).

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
