---
name: leo-retarget-branch
description: Use when a PR is CONFLICTING and must be rebased, or when a feature branch and its PR must move to another base — alias for the `leo-platform-retarget-branch` skill; see that skill for full rules, steps and output.
disable-model-invocation: true
---

# Rebasing a PR that has another PR stacked on it (alias)

This command is an alias for the `leo-platform-retarget-branch` skill. All rules, steps and output are defined there:

- `plugins/leo-platform/skills/leo-platform-retarget-branch/SKILL.md` — policy, guard rails, steps, output
- `plugins/leo-platform/skills/leo-platform-retarget-branch/references/` — execution mechanics

Invoke the `leo-platform-retarget-branch` skill directly rather than this alias when possible.
