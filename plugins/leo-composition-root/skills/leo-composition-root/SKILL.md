---
name: leo-composition-root
description: Use when a skill or agent refers to a module (a capability such as branch-flow, engineering-review or qa-gate) and you must know which agent, skill or plugin implements it here, or when changing how plugins compose.
---

# Composition root

Plugins are independent. None names another plugin, its paths or its scripts. A plugin depends on **modules**: named capability contracts. Each plugin lists the modules it needs in its own `<plugin>-dependencies` skill, and says "the `<module>` module" (with an operation in parentheses when the module has several) wherever it needs one. This skill is the one place that binds each module to the agent, skill or plugin that implements it, so an implementation can be swapped, added or removed by editing this table alone.

## How to resolve
1. Find the module in `references/modules.md`. The operation in parentheses picks the row; with no operation, the row with an empty operation (an agent) or the module's only row.
2. Load or dispatch the implementation named in that row, in the way its kind says (a skill is loaded, an agent is dispatched).
3. A module with no row, or whose plugin is not installed, is **unbound**: say so, apply the fallback the asking plugin's dependencies skill gives, and continue without it.

## Modules
The full table (module, contract, operation, implementation, plugin, when to use) is `references/modules.md`. Read it before resolving a module.

## Rules
- **Resolve a module here, never from memory.** A name in a plugin's text is a module to look up, not a path to open.
- **Add or change an implementation here only.** When a plugin gains an agent or skill another plugin relies on, add its row; when one is renamed, change its row and nothing else.
- **A plugin declares what it needs in its own dependencies skill**, not here; this skill declares what satisfies a need.
- **Hierarchy stays in the architecture doc.** Who directs whom (the tech lead's direct reports, the product hub's roles) is in `ARCHITECTURE.md`; this skill only binds names.
