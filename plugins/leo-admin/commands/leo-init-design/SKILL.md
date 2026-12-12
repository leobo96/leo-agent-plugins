---
name: leo-init-design
description: Use when initializing or updating a project's DESIGN.md visual identity layer from its real code and assets — alias for the `leo-visual-init-design-context` skill; see that skill for full rules, steps and output.
argument-hint: <project path>
disable-model-invocation: true
---

# Init DESIGN.md (alias)

This command is an alias for the `leo-visual-init-design-context` skill. All rules, guard rails, steps and output are defined there:

- `plugins/leo-visual/skills/leo-visual-init-design-context/SKILL.md` — policy, guard rails, steps, output
- `plugins/leo-visual/skills/leo-visual-init-design-context/references/` — DESIGN.md format and validation

Invoke the `leo-visual-init-design-context` skill directly rather than this alias when possible.
