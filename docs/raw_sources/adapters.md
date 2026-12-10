# Ports and adapters (`leo-adapters`)

How a skill reaches an outside tool (issue tracker, support inbox, error monitor) without naming the vendor or its MCP tools.

## The idea
`leo-adapters` is independent: it depends on no module and names none. The registry only points callers at it; the vendor is injected by the repo's vocabulary key.

- A **port** is a vendor-neutral set of operations, such as `tracker`: get-issue, list-issues, save-issue, save-comment and so on. A skill says "the `tracker` dependency" and uses those operation names.
- An **adapter** binds one port to one product's CLI (Linear, Sentry) or MCP tools (Linear for `tracker`, Intercom for `support-inbox`, Sentry for `error-monitor`). The adapter is the only place MCP tool names, connection steps and vendor quirks live.
- The repo chooses the adapter through the vocabulary key it already has (`Tracker`, `Support inbox`, `Error monitoring`). Swapping vendor means one new adapter skill and one changed key; no role skill changes.

## How a call resolves
1. A role skill says "the `tracker` dependency" (a capability alias, optional).
2. The registry row for `tracker` names the plugin `leo-adapters` (the registry never names a skill for a capability).
3. `leo-adapters-dependencies` has a `## Provides` table that maps `tracker` to the port skill `leo-adapters-tracker`.
4. The port skill lists the operations and a table "`Tracker` value to adapter skill". It reads the repo's `Tracker` key straight from the repo's vocabulary (CLAUDE.md `Repo values`), so the plugin needs no other module.
5. The adapter skill (for example `leo-adapters-linear`) maps each operation to a tool and carries `allowed-tools` for the read-only ones.

If no adapter is bound (key unset, vendor not listed, plugin not installed), the skill follows the registry's optional rule: say which dependency is missing, skip the step, and work from the data the user pastes.

## Permissions
- An adapter's `allowed-tools` lists only read-only tools. Writes (save-issue, save-comment, create-article, update-article, update-issue) are never allowlisted and always prompt.
- A skill's `allowed-tools` applies while that skill is active, so the adapter skill must be the one loaded when the call is made.
- Tool names carry the server's prefix (`mcp__linear__`, `mcp__intercom__`, `mcp__claude_ai_Sentry__`); a workspace's real names carry its server id, so adjust the allowlist if auto-approval does not take effect.

## Rules
- MCP tool names (`mcp__`) appear only in `leo-adapters` (the test `tests/cases/29-capability-wording.sh` and `tests/allowlist-claude-terms.txt` enforce it).
- Role plugins and the router name no tool and no adapter skill; they use the port alias.
- Vendor words in role skills (Linear conventions such as `<KEY>-NNN`) may stay; tool permissions, connection steps and per-tool traps move to the adapter's `references/mechanics.md`.

## Add an adapter for a new product (same port)
1. Create `plugins/leo-adapters/skills/leo-adapters-<product>/SKILL.md`: description "Use when the repo's `<Key>` is <Product>...", `allowed-tools` with the read-only tools, a table "port operation to tool", a Permissions section, and `references/mechanics.md` for traps.
2. Add the product to the port skill's table ("`<Key>` value to adapter skill").
3. Add `eval/leo-adapters-<product>-eval.sh`, a row in `scripts/evals/cases.tsv` (then `python3 -I scripts/evals/generate-cases.py`), rows in `docs/raw_sources/skills.md` and the plugin's section of `modules.md`, and the SKILL.md path in `tests/allowlist-claude-terms.txt` if its body names `mcp__`.
4. Run `bash tests/run.sh`; `tests/cases/34-registry.sh` checks that every adapter a port names exists.

## Add a new port
1. Add a capability row to the registry (`registry.md`): `| <alias> | capability | leo-adapters | - | optional |`.
2. Add a `## Provides` row in `leo-adapters-dependencies` mapping the alias to the new port skill.
3. Write the port skill (operations table with read or write kind, adapter table, fallback line) and at least one adapter.
4. Make a caller use "the `<alias>` dependency"; never name an MCP tool outside `leo-adapters`.

## What is deliberately not here
- No adapter for ActiveCampaign (it had no consumer; add one with the steps above when a skill needs it).
- The vendor conventions inside role skills (issue body format, wiki structure) are product method, not adapter content.

## Who calls an adapter
- When roles are dispatched, only the orchestrator (`leo-ctpo`) calls the adapters. It reads what the task needs through the port and puts it in an `Outside data` section of the brief; the role returns the changes it wants under `Outside requests` in its report; the orchestrator applies them and ends its report with an `Outside writes` log.
- The person is asked, naming the requesting agent, before a delete, more than 5 changes in one run, a target the brief did not name, or a port with no adapter.
- A skill run directly by the person in the main session still calls the port itself, as in "How a call resolves" above.
- Role agents and role skills carry no outside tool; test `tests/cases/36-outside-requests.sh` enforces it. The rule is in the `routing` skill's `references/outside-requests.md`.
- Agent permissions: every role agent has `disallowedTools: mcp__*`. `leo-ctpo`'s `tools:` line allows each adapter's server as `mcp__<server>__*` (a frontmatter cannot point at an adapter skill), and writes still prompt because the adapters pre-approve reads only. Adding an adapter for a new server means adding its `mcp__<server>__*` to `leo-ctpo`'s tools line; test case 36 checks every adapter has its entry.

- Linear and Sentry are CLI-first (`linear`, `sentry-cli` plus the REST scripts in the adapter's `scripts/`); their MCP servers can be denied access (Sentry 403), the CLIs use the developer's own login.
