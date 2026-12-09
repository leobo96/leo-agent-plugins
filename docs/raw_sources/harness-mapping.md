# Harness mapping

Skill, agent and rule text names capabilities, not one vendor's tools. Each harness maps the words once, here. Only the Claude Code column is filled in; the others are `unmapped` until a harness is chosen. Nothing here has been tested outside Claude Code.

| Capability word | Meaning | Claude Code | Other harness |
|---|---|---|---|
| `ask-user` | Put a question to the person with 2-4 options, recommended first, and wait | `AskUserQuestion` tool | unmapped |
| delegate to a subagent | Hand a bounded task to a separate agent with its own context | `Agent` tool | unmapped |
| `cheap` model | Mechanical edits of 1-2 files, bulk reads | `haiku` | unmapped |
| `standard` model | Integration work, per-task review | `sonnet` | unmapped |
| `strong` model | Architecture, whole-branch review | `opus` | unmapped |

The Claude Code column is carried in the `leo-router` agent prompt (always loaded when it is the default agent) and in `plugins/leo-constitution/skills/leo-composition-root-repo-concepts/references/harness-mapping.md`, so Claude still sees the explicit tool and model names.

## Overriding the names per repo

The names are also optional vocabulary keys (`Ask-user tool`, `Cheap model`, `Standard model`, `Strong model`, listed under "Optional keys" in the concept table). Define one in the repo's `AGENTS.md` `## Orchestrator` and the `leo-router` agent uses it in place of the default name. Unset, the Claude Code names above apply. Setup and the session warning never require them.

## Adding a harness

1. Add a column to the table above and fill in each row; leave `unmapped` where the harness has no equivalent.
2. Provide the mapping to the agent the way that harness loads standing instructions (its instructions file or session hook).
3. Hooks are a separate seam: see `plugins/leo-guardians/hooks/leo-guard-contract.md`.

## Install paths

- **Claude Code:** `.claude-plugin/marketplace.json` and `claude plugin install <name>@leo-agent-plugins`; hooks come from each plugin's `hooks/hooks.settings.json`.
- **Anything else:** read the plain `SKILL.md` files and the repo's `AGENTS.md` directly. Repo values resolve from `AGENTS.md`, then `CLAUDE.md`, then `.claude/repo-values.json` (`leo-lib.sh`, `scripts/setup`). The guards are not wired; `plugins/leo-guardians/hooks/leo-guard-contract.md` says what each needs.
- **Hermes:** each plugin carries an Agent Plugins v1 `plugin.json` at its root (`ARCHITECTURE.md`, Decision 3); `tests/cases/07` keeps its name and version in step with the Claude manifest. No Hermes install has been tested.

## Permanent exceptions

Files that legitimately name the Claude names are listed in `tests/allowlist-claude-terms.txt`: the mapping rule file, the always-loaded core, the Claude-only ask-user guard, the Claude transcript auditor and the Claude settings template. Agent and skill frontmatter (`tools:`, `model:`, `allowed-tools:`) is Claude-specific by design.
