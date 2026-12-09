---
name: leo-ship
description: Use when asked to ship or merge and clean up a PR — alias for the `leo-platform-ship` skill; see that skill for full rules, steps and output.
argument-hint: "[PR number, or empty = infer from current branch]"
disable-model-invocation: true
---

# Ship a PR (alias)

This command is an alias for the `leo-platform-ship` skill. All rules, guard rails, steps and output are defined there:

- `plugins/leo-platform/skills/leo-platform-ship/SKILL.md` — policy, guard rails, steps, output
- `plugins/leo-platform/skills/leo-platform-ship/references/` — execution mechanics

Invoke the `leo-platform-ship` skill directly rather than this alias when possible.
