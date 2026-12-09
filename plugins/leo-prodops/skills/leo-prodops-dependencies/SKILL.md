---
name: leo-prodops-dependencies
description: Use when you need to know which modules the leo-prodops plugin depends on, what each is used for and what to do when one is not bound, or when adding a dependency to this plugin.
---

# leo-prodops dependencies

This plugin names no other plugin. Where it needs another capability it says "the `<module>` module", and `leo-composition-root` binds that module to an implementation.

## Modules this plugin depends on
| Module | Operations used | What it provides | Need |
|---|---|---|---|
| `branch-flow` | backport, git-flow | Git and PR flow: branches, worktrees, rebases, back-ports and merge verdicts. | optional |
| `developer-experience` | - | Improves agent capabilities and codebase health. | optional |
| `implementation` | - | Backend and frontend implementation; never designs, never reviews its own work. | optional |
| `repo-vocabulary` | - | The repo-specific values (branches, tools, commands, policies) every skill reads by concept name. | required |
| `test-practice` | architecture | Test layers, result-over-interaction style and suite audits. | optional |

## When a module is unbound
A module marked optional that has no binding (or whose plugin is not installed): say which module is missing, skip the step that needs it, and continue. A module marked required stops the work: report it and ask.

## Modules this plugin provides
`dependency-triage`, `error-triage`, `product-maintenance`, `release`, `support-content`. The binding for each is in `leo-composition-root`.

## Keeping this current
Add a row when a skill in this plugin starts depending on a module; remove it when the last use goes. Do not name another plugin here.
