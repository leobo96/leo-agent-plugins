---
name: leo-soft-skills-dependencies
description: Use when you need to know which modules the leo-soft-skills plugin depends on, what each is used for and what to do when one is not bound, or when adding a dependency to this plugin.
---

# leo-soft-skills dependencies

This plugin names no other plugin. Where it needs another capability it says "the `<module>` module", and `leo-composition-root` binds that module to an implementation.

## Modules this plugin depends on
| Module | Operations used | What it provides | Need |
|---|---|---|---|
| `agent-conduct` | behavior-rules | How agents work: token discipline, requests, output, gates. | optional |
| `branch-flow` | git-flow | Git and PR flow: branches, worktrees, rebases, back-ports and merge verdicts. | optional |
| `ci-repair` | - | Diagnose and fix failing CI. | optional |
| `design-review` | critique | Independent design critique and audit reports. | optional |
| `engineering-review` | - | Independent convention audit and frontend load-speed review of code. | optional |
| `implementation` | spec-driven | Backend and frontend implementation; never designs, never reviews its own work. | optional |
| `product-lead` | - | Product team hub: directs and relays between the product roles; impersonates any of them. | optional |
| `release` | schema-migration | Shipping and promotion to prod, hotfixes, schema migrations and stage operations. | optional |
| `repo-vocabulary` | - | The repo-specific values (branches, tools, commands, policies) every skill reads by concept name. | required |
| `superpowers-fallback` | - | Stand-ins for optional superpowers skills. | optional |
| `tech-lead` | - | Sizes changes, routes and briefs work, coordinates review; delegates only to its direct reports. | optional |
| `test-practice` | architecture | Test layers, result-over-interaction style and suite audits. | optional |
| `verification` | debug-and-verify | Proof a change works: debugging, journey walks, pre-launch sweeps. | optional |

## When a module is unbound
A module marked optional that has no binding (or whose plugin is not installed): say which module is missing, skip the step that needs it, and continue. A module marked required stops the work: report it and ask.

## Modules this plugin provides
`management-playbook`, `role-impersonation`, `working-aids`. The binding for each is in `leo-composition-root`.

## Keeping this current
Add a row when a skill in this plugin starts depending on a module; remove it when the last use goes. Do not name another plugin here.
