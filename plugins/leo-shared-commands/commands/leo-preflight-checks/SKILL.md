---
name: leo-preflight-checks
description: Use when starting or shipping a ticket, opening a branch for a tracker issue, or before a hotfix, checking overlapping work on the base branch, stale local base, active cloud account, branch and worktree ownership and issue status — alias for the `leo-product-eng-preflight-checks` skill; see that skill for full rules, steps and output.
disable-model-invocation: true
---

# Preflight checks (alias)

This command is an alias for the `leo-product-eng-preflight-checks` skill. All rules, guard rails, steps and output are defined there:

- `plugins/leo-product/skills/leo-product-eng-preflight-checks/SKILL.md` — policy, guard rails, steps, output
- `plugins/leo-product/skills/leo-product-eng-preflight-checks/references/` — execution mechanics

Invoke the `leo-product-eng-preflight-checks` skill directly rather than this alias when possible.
