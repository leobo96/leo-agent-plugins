---
name: leo-composition-root
description: Use when you need to see how the modules (plugins) compose: what each provides and which modules it depends on, or when changing how plugins compose.
---

# Composition root

A **module is a plugin**. A module refers only to itself. When one of its skills or agents needs something from another module, it says "the `<alias>` dependency", and the alias is defined in exactly one place: that module's own `<plugin>-dependencies` skill, its single entry point for dependencies. That skill maps the alias to the other module and the skill or agent used, says whether it is required or optional, and what to do when it is not installed.

This skill is the map of the whole: `references/modules.md` describes what every module provides and which modules it depends on. It holds no rule of its own about any module.

## How to resolve a dependency
1. In the asking module, open its `<plugin>-dependencies` skill and find the alias.
2. Load the skill or dispatch the agent it names in the other module.
3. Not installed: apply the fallback in that row (optional: say which dependency is missing, skip the step, continue; required: stop and ask).

## Rules
- **Refer to yourself only.** Outside its dependencies skill, a plugin's text names no other plugin, skill or agent; it uses aliases.
- **One entry point.** A dependency is declared in the dependencies skill or not at all; a new alias is added there first.
- **Hierarchy stays in the architecture doc.** Who directs whom (the tech lead's direct reports, the product hub's roles) is in `ARCHITECTURE.md`; this skill only describes composition.
- **Exact names stay where the harness needs them:** an agent's `skills:` preload, the aliases of `leo-admin-commands`, hook scripts, templates and config values.
