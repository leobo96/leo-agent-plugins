---
name: leo-pr-hygiene-gate
description: Use when running the pre-PR hygiene gate before opening or updating a PR, or linting a PR body — alias for the `leo-product-eng-pr-hygiene-gate` skill; see that skill for full rules, steps and output.
argument-hint: "[PR number | path to body file, to lint the body only]"
disable-model-invocation: true
---

# Pre-PR hygiene gate (alias)

This command is an alias for the `leo-product-eng-pr-hygiene-gate` skill. All rules, guard rails, steps and output are defined there:

- `plugins/leo-product/skills/leo-product-eng-pr-hygiene-gate/SKILL.md` — policy, guard rails, steps, output
- `plugins/leo-product/skills/leo-product-eng-pr-hygiene-gate/references/` — execution mechanics

Invoke the `leo-product-eng-pr-hygiene-gate` skill directly rather than this alias when possible.
