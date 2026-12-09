---
name: leo-librarian-dependencies
description: Use when you need to know which modules the leo-librarian plugin depends on, what each is used for and what to do when one is not bound, or when adding a dependency to this plugin.
---

# leo-librarian dependencies

This plugin names no other plugin. Where it needs another capability it says "the `<module>` module", and `leo-composition-root` binds that module to an implementation.

## Modules this plugin depends on
| Module | Operations used | What it provides | Need |
|---|---|---|---|
| `design` | ui-copy | Canvas specs, flows, prototypes and design rules; never production code. | optional |
| `design-review` | critique | Independent design critique and audit reports. | optional |
| `repo-vocabulary` | - | The repo-specific values (branches, tools, commands, policies) every skill reads by concept name. | required |
| `support-content` | - | Support-center articles for the inbox AI agent. | optional |

## When a module is unbound
A module marked optional that has no binding (or whose plugin is not installed): say which module is missing, skip the step that needs it, and continue. A module marked required stops the work: report it and ask.

## Modules this plugin provides
`librarian`. The binding for each is in `leo-composition-root`.

## Keeping this current
Add a row when a skill in this plugin starts depending on a module; remove it when the last use goes. Do not name another plugin here.
