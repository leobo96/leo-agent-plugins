# Harness mapping (Claude Code)

Skill text uses capability words. In this harness:
- `ask-user` is the AskUserQuestion tool: 2-4 options, recommended first.
- Model tiers: `cheap` is haiku, `standard` is sonnet, `strong` is opus. Pass the Claude name in the Agent tool's `model` parameter.
- A subagent dispatch is the Agent tool.
- If the repo's Orchestrator defines `Ask-user tool`, `Cheap model`, `Standard model` or `Strong model`, use that name instead.
