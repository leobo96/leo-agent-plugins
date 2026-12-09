---
name: leo-composition-root
description: Use when a skill or agent refers to a module (a plugin it depends on, such as the `leo-platform` module) and you must know what that module provides and which modules compose with it, or when changing how plugins compose.
---

# Composition root

A **module is a plugin**. Plugins are independent units: a plugin reaches another only through a dependency it declares in its own `<plugin>-dependencies` skill, and in text says "the `<plugin>` module" with the skill or agent it needs in parentheses, for example "the `leo-platform` module (git-flow-release)". This skill describes how the modules compose: what each one provides and which modules it depends on. It holds no rule of its own about the modules.

## How to resolve
1. Find the module in `references/modules.md` and read what it provides (agents and skills, by short name).
2. The parenthesised name is the short name. Try the plugin name plus `-` plus it first (`git-flow-release` in `leo-platform` is the skill `leo-platform-git-flow-release`), then the name itself (`leo-head-of-product` in `leo-product` is the agent of that name). No parentheses means the module's own agent, named like the module.
3. Load a skill, dispatch an agent. A module that is not installed is **unbound**: say so, apply the fallback the asking plugin's dependencies skill gives, and continue without it.

## Rules
- **Declare before use.** A plugin names a module in text only if its dependencies skill lists it; the dependencies skill is the plugin's whole contract with the others.
- **Replace a module here, once.** To swap an implementation, install the plugin that provides the same short names under the same module, and bind it in `references/modules.md`.
- **Hierarchy stays in the architecture doc.** Who directs whom (the tech lead's direct reports, the product hub's roles) is in `ARCHITECTURE.md`; this skill only describes composition.
- **Exact names stay where the harness needs them:** an agent's `skills:` preload, the aliases of `leo-admin-commands`, hook scripts, templates and config values.
