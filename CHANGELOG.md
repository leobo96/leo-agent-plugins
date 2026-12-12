# Changelog

## Unreleased: the agent is the module interface
Modules now declare one of three kinds in `modules.md`: role (the agent is the interface, its skills are private implementation reached through declared lanes), library (the interface is the skill or port an alias names) and enforced (`leo-guardians`, nothing to call). Every agent file follows the contract template in `docs/raw_sources/contributing/agent-skeletons.md` (scope, lanes, never, report, handoff; test 38), and the 21 capability aliases that pointed at role-module skills now resolve to the role's agent — the alias stays the intent name, the role picks its lane, and test 34 fails on any capability alias into a role module that targets a skill. Impersonation is the default transport (in-process, lane-load only); spawning is the motivated exception, for independence, real parallelism, context protection or a `tools:` restriction the harness must enforce, with role-switch hygiene in the `role-playing` protocol and test 39 on lead agents. `leo-ctpo` slimmed from 10.2 KB to 8.1 KB, its duplicated rules living in the routing references. Minor version bumps for the ten touched plugins: `leo-admin` 0.5.0, `leo-ctpo` 0.11.0, `leo-dev-ex` 0.5.0, `leo-platform` 0.5.0, `leo-prod-ops` 0.4.0, `leo-product` 0.7.0, `leo-qa` 0.7.0, `leo-registry` 0.2.0, `leo-security` 0.4.0, `leo-shared` 0.10.0. Alias names are unchanged, so vendored callers keep working: a vendored registry from before still resolves its capability aliases to the skills in that copy, and updating it rebinds each intent to the role's agent with no caller edits.
The pre-launch sweep moved from `leo-product` to `leo-qa` and is now `leo-qa-pre-launch-sweep` (was `leo-product-eng-web-pre-launch-sweep`); the rename chain in `scripts/leo-renames.tsv` is collapsed so every historical name converges on the new one. <!-- renames-skip -->

## Unreleased: leo-copywriter copy builder
`leo-copywriter` is now 0.2.0: `leo-copywriter-copy-builder` joins the reviewer, completing the builder/reviewer split. The builder drafts personal-site copy and work notes from a brief and claim ledger only (missing proof becomes a marked placeholder, never prose), hands off draft plus brief/claims/blockers, and never scores its own draft; the reviewer judges in a fresh context, max two rounds. The `copy-build` capability alias resolves to the builder.

## Unreleased: leo-copywriter plugin
New plugin `leo-copywriter` (0.1.0, fifteen plugins) holds `leo-copywriter-copy-reviewer`: one hard copy-review engine (diagnosis, seven sweeps, reader test, claim ledger, findings P0-P3, score) with one reference per content type, scoped to personal-site copy and work notes. It is housed in `leo-agent-plugins` for now and is intended to move to its own repository later. The `copy-review` capability alias resolves to it.

## Unreleased: better-auth skill renamed
`leo-product-eng-better-auth` is now `leo-product-eng-auth` (it holds library-independent auth rules plus the Better Auth docs lookup); the `authentication` alias follows. <!-- renames-skip -->

## Unreleased: email and auth skills keep the general rules, the vendored email corpus goes
The 8 files vendored from a third-party email skill (38 KB, licence unclear) in `leo-product-pm-email-practices` are replaced by three vendor-neutral references written for this repo: `types-and-compliance`, `transactional-catalog` and `capture-and-lists`. `leo-product-eng-email` no longer names a provider: it holds the sending, webhook, suppression, deliverability and testing rules and points at the repo's provider through `library-docs`. `leo-product-eng-better-auth` gains the library-independent session, credential, authorization and secret rules.

## Unreleased: the browser for every role that may need it, vendors out of non-adapter skills
`mcp__claude-in-chrome__*` (plus `ToolSearch`, which loads it) is now in the `tools` line of leo-eng, leo-eng-reviewer, leo-design, leo-design-reviewer, both prototype agents, leo-qa, leo-security, leo-platform and leo-product-maintain; their `disallowedTools: mcp__*` is removed because it would block it. leo-pm, leo-pm-reviewer and both dev-ex agents keep the deny. Test 36 allows only the browser server outside the orchestrator. Outside the adapters, `linear`, `sentry-cli` and `fin` commands and vendor names became port operations (`tracker`, `error-monitor`, `support-inbox`) or vocabulary keys; the Sentry triage notes moved into `leo-adapters-sentry`, the wiki reference is `support-knowledge-wiki.md`, the internal-note command lives in the Intercom adapter, and a new `library-docs` alias points at the Context7 adapter.

## Unreleased: CTPO names adapters by capability, Linear states syntax
`leo-ctpo` no longer names adapter skills (the registry check `tests/cases/34` flagged four names, and the agent file passes the 10 KB check again); the outside-systems block names capabilities, CLIs and aliases only. In `leo-adapters-linear` the list-statuses command is `linear team states <KEY>` (the team is positional, not `--team`).

## Unreleased: the gateway chain evals, DevEx reviewer reports up
Five behavioral evals for the outside-requests chain are added under `leo-shared-routing`. `leo-dev-ex-reviewer` now reports to `leo-ctpo` like every other role (`leo-dev-ex` 0.4.5), and `leo-ctpo` dispatches it directly. The stale product hub `leo-head-of-product` is removed from `communication.md`, `layout.md`, `skills.md` and both `org-model.md` pages.

## Unreleased: the Linear adapter covers more operations
`leo-adapters-linear` gains rows for list-statuses (`linear team states`), attachments, image extraction, comment update and moving status, and allowlists `linear cycle` and `linear user` for reads.

## Unreleased: adapters use CLIs, not MCP
`leo-ctpo` keeps only the Chrome driver MCP; the Intercom adapter drops its MCP fallback. New adapters `leo-adapters-context7` (`ctx7`), `leo-adapters-slack` and `leo-adapters-airtable` (curl scripts, token through stdin). `leo-setup.py apply --configure-tools` reads the repo's gitignored `.env` (`SLACK_TOKEN`, `AIRTABLE_TOKEN`, `SENTRY_AUTH_TOKEN`, `INTERCOM_TOKEN`, `LD_ACCESS_TOKEN`) and configures Slack, Airtable, `sentry-cli`, `fin` and `ldcli`; it reports key names and statuses, never a token.

## Unreleased: triage-inbox runs to completion
The triage-inbox skill now investigates every row before its first report and asks nothing mid-run: reference data and a customer's own records are read read-only in the same run, a staging reproduction and a recompute of any moving number are required checks, resolved rows and created issues follow autonomy rules (log-only rows resolved in the monitor, one parent issue per run with sub-issues, specs with a "Next concrete steps" section). The Intercom adapter pulls only `Dev ticket` tickets (`fin tickets search`) and records where the customer's text lives; the root-cause checks moved to `references/triage-inbox-execution.md` to keep `SKILL.md` under 9.5 KB.

## Unreleased: simplification umbrella 9
Reverted the cross-plugin `skips/prompt.md` symlinks of umbrella 6: in an isolated copy of one plugin the link dangled and `claude plugin eval` could not load the case ("Couldn't load 1 case file"). The seven files are real copies again and `scripts/evals/shared/` is gone. Links inside one plugin (the two leo-prod-ops ones) resolve in isolation and stay.

## Unreleased: simplification umbrella 8
The QA test-suite-audit rubric, calibration and class definitions now live once in `references/corpus/rubric-and-classes.md`; `corpus-mode.md`, the read-pass and classifier briefs (which tell their subagents to read it, via a `{{skill dir}}` placeholder) and the refresh procedure point to it instead of repeating them.

## Unreleased: simplification umbrella 7
Condensed the remaining pre-launch sweep lanes (motion, forms, marketing, stability and states, mobile, content and leftovers, theming) and the baseline reference, and the QA test-suite-audit `corpus-mode.md` (its moved-section stubs became one reference list), `layer-placement-mode.md` and `import-time-mode.md`. Check IDs, severities, hunt lines and hard values are kept. The QA corpus briefs stay as they are: they are pasted into subagents that do not load `corpus-mode.md`, so their repeated rubric and class text is deliberate.

## Unreleased: simplification umbrella 6
The identical `skips/prompt.md` files that spanned plugins (3 across leo-adapters and leo-platform, 4 across leo-admin, leo-registry and leo-shared) are symlinks to `scripts/evals/shared/skips-prompt-1.md` and `skips-prompt-2.md`. `claude plugin eval` follows the links; if a packaging step does not, copy the shared file back into the case folder.

## Unreleased: simplification umbrella 5
The `skips/prompt.md` of `leo-prod-ops-triage-inbox` and `leo-prod-ops-triage-pr-comments` are symlinks to the identical file of `leo-prod-ops-triage-dependabot` (`claude plugin eval` still passes). Other duplicate groups span plugins, and a link into another plugin would break when plugins are packaged separately, so they stay as copies; `NOTICE.md` files stay real files.

## Unreleased: simplification umbrella 4
Merged the critique-review `scoring-canvas`, `scoring-static` and `scoring-built-ui` files into `scoring-modes.md` (references updated) and condensed the security-rules SKILL.md. `claude plugin eval` trigger cases pass 3/3 for critique-review, visual-foundations, pre-launch-sweep, extract-components, prototype-design and typescript-rules; the typescript-rules `quality` case scores 0.00 before and after this work (the skill is not loaded for a code-only prompt).

## Unreleased: simplification umbrella 3
Condensed the pre-launch sweep accessibility and performance lanes (same checks, IDs, severities and hunts; shorter wording and fewer code samples).

## Unreleased: LaunchDarkly adapter
New `leo-adapters-launchdarkly` skill binds flag reads and writes to `ldcli` (token in `~/.config/ldcli` or `LD_ACCESS_TOKEN`, project and environment via `LD_PROJECT` and `LD_ENV`). `ld-flag-get.sh` is allowlisted; `ld-flag-set.sh` and any `ldcli flags update` prompt. The skill records why a progressive rollout does not fit a flag read as a percentage with one fixed context.

## Unreleased: simplification umbrella 2
The 109 identical `eval/*-eval.sh` scripts are replaced by one `tests/skill-structure-check.sh` that test 27 runs on every skill; 5 skills with behavioral smoke tests keep their own eval. Removed: the 11 per-guard `.md` files, the folded `scripts/setup/prereqs/inventory` docs, the module and es-module generators with `leo-product-eng-scaffold-backend-module`, its `leo-scaffold-backend-module` command and alias `backend-scaffolding` (test 13 became `13-skill-linking`), `leo-shared-superpowers-stand-ins` with alias `workflow-fallbacks` and test 31 (superpowers is now required, see README), and `leo-dev-ex-skill-policy-exec-refactor` (its rule stays in `generic-check.md`). `leo-eng-reviewer` preloads 3 skills and loads the convention skills on demand. `modules.md` lists names only. `CHANGELOG.md` keeps the latest 10 entries. Condensed `mobile-native.md`, `sweep-method.md` (its Hard Rule numbers moved, references updated), `animation-guide.md`, the typography guide, both unslop references, extract-components `standards.md`, `variant-picker.md`, the QA `optimal-process.md`, the critique-review `evals.md`, `surfaces.md`, `foundations.md`, extract-components `advanced.md` and the typescript, coding-principles and test-architecture SKILL.md bullets; deleted the QA `first-run-evidence.md` post-mortem; routed six orphaned references; the prod-ops Sentry reference follows the CLI-first adapter.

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

