---
name: leo-composition-root
description: Use when you need to see how the modules (plugins) compose: what each provides and which modules it depends on, or when changing how plugins compose.
---

# Composition root

A **module is a plugin**. A module refers only to itself and depends only on this registry. When one of its skills or agents needs something from another module, it says "the `<alias>` dependency", and the alias is defined in exactly one place: the registry table in `references/registry.md`. That table maps the alias to the other module and the skill or agent used, and says whether it is required or optional. The repo vocabulary (`leo-composition-root-repo-concepts`) lives in this plugin too, so the one required alias, `repo-vocabulary`, resolves here.

This skill is the map of the whole: `references/modules.md` describes what every module provides, and `references/registry.md` resolves aliases. It holds no rule of its own about any module.

## How to resolve a dependency
1. Open `references/registry.md` and find the alias; its Type says how to resolve it.
2. **capability**: the row names only the owning plugin. Open that plugin's dependencies skill, find the alias in its `## Provides` table, and dispatch the agent or load the skill it names. **knowledge**: the row names the skill; load it.
3. Not installed: apply the row's Need (optional: say which dependency is missing, skip the step, continue; required: stop and ask).

## Rules
- **Refer to yourself only.** Outside this plugin, a plugin's text names no other plugin, skill or agent; it uses aliases. A test (`tests/cases/34`) fails when it does.
- **One table.** An alias is defined in `references/registry.md` or not at all; a new alias is added there first. Every plugin's dependencies skill is the single `registry` row.
- **Hierarchy stays in the architecture doc.** Who directs whom (the tech lead's direct reports, the product hub's roles) is in `ARCHITECTURE.md`; this skill only describes composition.
- **Exact names stay where the harness needs them:** an agent's `skills:` preload, the `leo-admin` commands, hook scripts, templates and config values. The registry lists the commands; `tests/registry-name-allowlist.txt` lists the file-level exceptions, each with a reason.
