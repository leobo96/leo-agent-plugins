---
name: leo-ctpo-dependencies
description: Use when you need to know which modules the leo-ctpo plugin depends on, what each is used for and what to do when one is not bound, or when adding a dependency to this plugin.
---

# leo-ctpo dependencies

This plugin names no other plugin. Where it needs another capability it says "the `<module>` module", and `leo-composition-root` binds that module to an implementation.

## Modules this plugin depends on
| Module | Operations used | What it provides | Need |
|---|---|---|---|
| `design` | - | Canvas specs, flows, prototypes and design rules; never production code. | optional |
| `design-review` | - | Independent design critique and audit reports. | optional |
| `developer-experience` | - | Improves agent capabilities and codebase health. | optional |
| `engineering-review` | - | Independent convention audit and frontend load-speed review of code. | optional |
| `implementation` | - | Backend and frontend implementation; never designs, never reviews its own work. | optional |
| `librarian` | - | Docs governance and wiki curation. | optional |
| `management-playbook` | - | Tiers, planning, routing, briefing, issue assignment and onboarding for leads. | optional |
| `platform` | - | Devops, infrastructure and release management. | optional |
| `product-lead` | - | Product team hub: directs and relays between the product roles; impersonates any of them. | optional |
| `product-maintenance` | - | Live-product upkeep: triage, Dependabot and support ops. | optional |
| `product-management` | - | Idea to decided PRD to tracker work. | optional |
| `qa` | - | Independent verification of work before completion. | optional |
| `qa-gate` | - | Blocking QA sign-off before a ship. | optional |
| `repo-vocabulary` | - | The repo-specific values (branches, tools, commands, policies) every skill reads by concept name. | required |
| `role-impersonation` | - | How a lead carries a role itself, or spawns it. | optional |
| `security` | - | Independent security verification of a change. | optional |
| `security-gate` | - | Advisory security sign-off after QA. | optional |
| `superpowers-fallback` | - | Stand-ins for optional superpowers skills. | optional |

## When a module is unbound
A module marked optional that has no binding (or whose plugin is not installed): say which module is missing, skip the step that needs it, and continue. A module marked required stops the work: report it and ask.

## Modules this plugin provides
`management-playbook`, `tech-lead`. The binding for each is in `leo-composition-root`.

## Keeping this current
Add a row when a skill in this plugin starts depending on a module; remove it when the last use goes. Do not name another plugin here.
