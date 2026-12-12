---
name: leo-init-product
description: Use when initializing or updating a project's PRODUCT.md context layer — alias for the `leo-product-pm-init-product-context` skill; see that skill for full rules, steps and output.
argument-hint: <project path>
disable-model-invocation: true
---

# Init PRODUCT.md (alias)

This command is an alias for the `leo-product-pm-init-product-context` skill. All rules, guard rails, steps and output are defined there:

- `plugins/leo-product/skills/leo-product-pm-init-product-context/SKILL.md` — policy, guard rails, steps, output
- `plugins/leo-product/skills/leo-product-pm-init-product-context/references/` — init protocol and template

Invoke the `leo-product-pm-init-product-context` skill directly rather than this alias when possible.
