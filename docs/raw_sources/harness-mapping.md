# Harness mapping

Skill, agent and rule text names capabilities, not one vendor's tools. Each harness maps the words once, here. Only the Claude Code column is filled in; the others are `unmapped` until a harness is chosen. Nothing here has been tested outside Claude Code.

| Capability word | Meaning | Claude Code | Other harness |
|---|---|---|---|
| `ask-user` | Put a question to the person with 2-4 options, recommended first, and wait | `AskUserQuestion` tool | unmapped |
| delegate to a subagent | Hand a bounded task to a separate agent with its own context | `Agent` tool | unmapped |
| `cheap` model | Mechanical edits of 1-2 files, bulk reads | `haiku` | unmapped |
| `standard` model | Integration work, per-task review | `sonnet` | unmapped |
| `strong` model | Architecture, whole-branch review | `opus` | unmapped |

The Claude Code column is injected at session start by `plugins/leo-guardians/hooks/guards/leo-load-core.sh` from `plugins/leo-guardians/rules/leo-harness-mapping.md`, so Claude still sees the explicit tool and model names.

## Adding a harness

1. Add a column to the table above and fill in each row; leave `unmapped` where the harness has no equivalent.
2. Provide the mapping to the agent the way that harness loads standing instructions (its instructions file or session hook).
3. Hooks are a separate seam: see `plugins/leo-guardians/hooks/leo-guard-contract.md`.

## Permanent exceptions

Files that legitimately name the Claude names are listed in `tests/allowlist-claude-terms.txt`: the mapping rule file, the always-loaded core, the Claude-only ask-user guard, the Claude transcript auditor and the Claude settings template. Agent and skill frontmatter (`tools:`, `model:`, `allowed-tools:`) is Claude-specific by design.
