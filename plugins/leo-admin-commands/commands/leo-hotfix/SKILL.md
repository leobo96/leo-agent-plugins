---
name: leo-hotfix
description: Use when a fix must reach production without waiting for the next integration-to-base promotion — alias for the `leo-prodops-hotfix` skill; see that skill for full rules, steps and output.
disable-model-invocation: true
---

# Hotfix straight to the base branch (alias)

This command is an alias for the `leo-prodops-hotfix` skill. All rules, steps and output are defined there:

- `plugins/leo-prodops/skills/leo-prodops-hotfix/SKILL.md` — policy, guard rails, steps, output
- `plugins/leo-prodops/skills/leo-prodops-hotfix/references/` — execution mechanics

Invoke the `leo-prodops-hotfix` skill directly rather than this alias when possible.
