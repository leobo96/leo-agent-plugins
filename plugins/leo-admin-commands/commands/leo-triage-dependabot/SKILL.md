---
name: leo-triage-dependabot
description: Use when asked to triage open Dependabot PRs, giving one verdict per PR — alias for the `leo-product-operate-triage-dependabot` skill; see that skill for full rules, steps and output.
argument-hint: "[PR numbers, or empty = every open Dependabot PR]"
disable-model-invocation: true
---

# Triage Dependabot PRs (alias)

This command is an alias for the `leo-product-operate-triage-dependabot` skill. All rules, guard rails, steps and output are defined there:

- `plugins/leo-product-operate/skills/leo-product-operate-triage-dependabot/SKILL.md` — policy, guard rails, steps, output
- `plugins/leo-product-operate/skills/leo-product-operate-triage-dependabot/references/` — execution mechanics

Invoke the `leo-product-operate-triage-dependabot` skill directly rather than this alias when possible.
