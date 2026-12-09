---
name: leo-qa-dependencies
description: Use when you need to know which modules the leo-qa plugin depends on, what each is used for and what to do when one is not bound, or when adding a dependency to this plugin.
---

# leo-qa dependencies

This plugin names no other plugin. Where it needs another capability it says "the `<module>` module", and `leo-composition-root` binds that module to an implementation.

## Modules this plugin depends on
| Module | Operations used | What it provides | Need |
|---|---|---|---|
| `backend-standards` | serverless | Backend conventions: DDD/CQRS modules, serverless, auth, email. | optional |
| `branch-flow` | git-flow, merge-gate | Git and PR flow: branches, worktrees, rebases, back-ports and merge verdicts. | optional |
| `codebase-health` | monorepo | Monorepo health, declutter and analytics-tracking audits. | optional |
| `coding-standards` | principles, security-rules | Language and security conventions every coder follows. | optional |
| `design` | color-rules, typography-rules, ui-copy, ui-motion, ui-prototype, visual-foundations | Canvas specs, flows, prototypes and design rules; never production code. | optional |
| `design-review` | critique | Independent design critique and audit reports. | optional |
| `frontend-standards` | frontend-craft | Frontend conventions: components, craft, API layer, routing, stories. | optional |
| `implementation` | spec-driven | Backend and frontend implementation; never designs, never reviews its own work. | optional |
| `product-management` | - | Idea to decided PRD to tracker work. | optional |
| `release` | ship | Shipping and promotion to prod, hotfixes, schema migrations and stage operations. | optional |
| `repo-vocabulary` | - | The repo-specific values (branches, tools, commands, policies) every skill reads by concept name. | required |
| `security` | - | Independent security verification of a change. | optional |
| `security-gate` | - | Advisory security sign-off after QA. | optional |
| `superpowers-fallback` | - | Stand-ins for optional superpowers skills. | optional |

## When a module is unbound
A module marked optional that has no binding (or whose plugin is not installed): say which module is missing, skip the step that needs it, and continue. A module marked required stops the work: report it and ask.

## Modules this plugin provides
`ci-repair`, `qa`, `qa-gate`, `test-practice`, `verification`. The binding for each is in `leo-composition-root`.

## Keeping this current
Add a row when a skill in this plugin starts depending on a module; remove it when the last use goes. Do not name another plugin here.
