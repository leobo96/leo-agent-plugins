---
name: leo-qa-sign-off
description: Use when asked to sign off a PR before shipping to prod — independent QA verification that the change is tested, verified, and safe to release. Blocks ship until QA signs off. — alias for the `leo-product-qa-qa-sign-off` skill; see that skill for full rules, steps and output.
argument-hint: '[PR number or branch]'
disable-model-invocation: true
---

# QA sign-off (alias)

This command is an alias for the `leo-product-qa-qa-sign-off` skill. All rules, guard rails, steps and output are defined there:

- `plugins/leo-product-qa/skills/leo-product-qa-qa-sign-off/SKILL.md` — policy, guard rails, steps, output
- `plugins/leo-product-qa/skills/leo-product-qa-qa-sign-off/references/` — execution mechanics

Invoke the `leo-product-qa-qa-sign-off` skill directly rather than this alias when possible.
