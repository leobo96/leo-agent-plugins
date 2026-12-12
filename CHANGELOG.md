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

