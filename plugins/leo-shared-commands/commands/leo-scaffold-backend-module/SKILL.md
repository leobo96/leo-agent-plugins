---
name: leo-scaffold-backend-module
description: Use when scaffolding a new backend module (gen:module) or, with the es argument, a new event-sourced subdomain — alias for the `leo-scaffold-backend-module` skill; see that skill for full rules, steps and output.
argument-hint: '[es] <name, kebab, plural> [--prefix <id prefix>]'
disable-model-invocation: true
---

# New module (alias)

This command is an alias for the `leo-scaffold-backend-module` skill. All rules, steps and output are defined there:

- `plugins/leo-product-build/skills/leo-scaffold-backend-module/SKILL.md` — policy, guard rails, steps, output
- `plugins/leo-product-build/skills/leo-scaffold-backend-module/references/` — execution mechanics

Invoke the `leo-scaffold-backend-module` skill directly rather than this alias when possible.
