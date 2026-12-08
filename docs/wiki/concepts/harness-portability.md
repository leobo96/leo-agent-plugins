# Harness portability: one payload, more than one agent harness

**TL;DR:** skill and agent text names capabilities (`ask-user`, `cheap`/`standard`/`strong` model), one mapping table turns them into each harness's names, and guard scripts follow a harness-neutral contract; only Claude Code is wired today.

## What it does

The plugins were written for Claude Code. The owner wants a hedge against lock-in without picking a second harness yet. The goal is that adding one costs a mapping column and a hook wiring, not a rewrite. Claude Code behaves exactly as before.

## How it is built

- **Capability words.** Text says "ask the user" or "a `strong` model", not a tool or model name. `docs/raw_sources/harness-mapping.md` maps each word; the Claude Code column says `AskUserQuestion`, `Agent`, `haiku`, `sonnet`, `opus`. A repo can override a name with an optional vocabulary key.
- **Neutral repo values.** Values are read from `AGENTS.md` first, then `CLAUDE.md`, then `.claude/CLAUDE.md`, then `.claude/repo-values.json`, so a harness that reads `AGENTS.md` sees the same facts.
- **Guard contract.** Every guard reads one JSON object on stdin and answers with an exit code or a small JSON decision (allow, block, ask/deny, context). Parsing is isolated in `leo-lib.sh`, so another harness only needs to call the same scripts.
- **Two manifests.** Each plugin has `.claude-plugin/plugin.json` for Claude Code and an Agent Plugins v1 `plugin.json` at its root for Hermes; a test keeps name and version in step. Frontmatter stays plain YAML (unquoted `description`, comma-separated `allowed-tools`) so both parsers accept it.
- **Superpowers is optional.** When the `superpowers` plugin is absent, `leo-constitution-superpowers-stand-ins` maps each of its skills to a leo stand-in.
- **Allowed exceptions.** A few files must name Claude terms (the mapping itself, the Claude-only ask-user guard, the settings template); they are listed in `tests/allowlist-claude-terms.txt`.

## Flows

**Adding a harness**
1. Add a column to the mapping table; leave `unmapped` where it has no equivalent.
2. Load the mapping the way that harness loads standing instructions.
3. Wire the guard scripts to its events per the guard contract.

**Status.** Approach A ("neutral core, adapters later") was chosen over a data-only change and over building two harnesses at once. No second harness has been installed or tested.

## Where the code lives

*Verify against the live tree; this may be stale.*
- `docs/raw_sources/harness-mapping.md`: the mapping and install paths
- `plugins/leo-guardians/hooks/leo-guard-contract.md`, `plugins/leo-guardians/hooks/leo-lib.sh`
- `plugins/*/plugin.json`, `tests/cases/07-marketplace-manifest.sh`
- Raw sources: `docs/raw_sources/superpowers/specs/2026-12-08-harness-portability-design.md`, `docs/raw_sources/superpowers/plans/2026-12-08-harness-portability.md`, `docs/raw_sources/companions.md`
