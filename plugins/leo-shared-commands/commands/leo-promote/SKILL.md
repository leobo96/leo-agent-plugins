---
name: leo-promote
description: Use when opening or updating a promotion draft PR between long-lived branches — alias for the `leo-promote` skill; see that skill for full rules, steps and output.
argument-hint: '[integration | merged]   (default: base to release)'
disable-model-invocation: true
---

# Promotion PR (alias)

This command is an alias for the `leo-promote` skill. All rules, steps and output are defined there:

- `plugins/leo-product-build/skills/leo-promote/SKILL.md` — policy, guard rails, steps, output
- `plugins/leo-product-build/skills/leo-promote/references/` — execution mechanics

Invoke the `leo-promote` skill directly rather than this alias when possible.
