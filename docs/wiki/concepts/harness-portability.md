# Harness portability

Skill and agent text names capabilities rather than tools, one table maps them to each agent harness, and guard scripts follow a harness-neutral contract. Only Claude Code is wired today.

## What it does

The plugins were written for Claude Code. The owner wants a hedge against lock-in without picking a second harness yet. The goal is that adding one costs a mapping column and some hook wiring, not a rewrite. Claude Code behaves exactly as before.

## How it is built

Text says "ask the user" or "a strong model", never a tool or model name. The mapping table in `docs/raw_sources/harness-mapping.md` turns each capability word into a harness's own name; for Claude Code, "ask the user" becomes `AskUserQuestion` and the cheap, standard and strong models become haiku, sonnet and opus. A repo can override a name with an optional vocabulary key.

Repo values are read from `AGENTS.md` first, then `CLAUDE.md`, `.claude/CLAUDE.md` and `.claude/repo-values.json`, so a harness that reads `AGENTS.md` sees the same facts. Every guard script reads one JSON object on standard input and answers with an exit code or a small JSON decision: allow, block, ask or add context. Parsing is isolated in one library, so another harness only needs to call the same scripts.

Each plugin ships two manifests: `.claude-plugin/plugin.json` for Claude Code and an Agent Plugins v1 `plugin.json` at its root for Hermes. A test keeps their name and version in step. Frontmatter stays plain YAML, with an unquoted description and comma-separated tool lists, so both parsers accept it.

The superpowers plugin is optional. When it is absent, the leo-constitution-superpowers-stand-ins skill maps each of its skills to a leo stand-in. A few files must name Claude terms, such as the mapping itself, the Claude-only ask-user guard and the settings template; they are listed in `tests/allowlist-claude-terms.txt`.

## Flows

### Adding a harness
1. Add a column to the mapping table, writing `unmapped` where it has no equivalent.
2. Give the agent the mapping the way that harness loads standing instructions, such as its instructions file or a session hook.
3. Wire the guard scripts to its events according to the guard contract.

### Where it stands
Of three approaches, the owner chose a neutral core with adapters later, over a data-only change or building two harnesses at once. No second harness has been installed or tested.

## Where the code lives

*Verify against the live tree; this may be stale.*

- `docs/raw_sources/harness-mapping.md`: the mapping and install paths
- `plugins/leo-guardians/hooks/leo-guard-contract.md` and `plugins/leo-guardians/hooks/leo-lib.sh`: the guard contract and its parser
- `plugins/*/plugin.json` and `tests/cases/07-marketplace-manifest.sh`: the second manifest and its check
- `docs/raw_sources/superpowers/specs/2026-12-08-harness-portability-design.md`: the design, with its plan beside it in `plans/`
