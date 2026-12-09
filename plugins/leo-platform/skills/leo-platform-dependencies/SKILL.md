---
name: leo-platform-dependencies
description: Use when you need to know which modules the leo-platform plugin depends on, what each is used for and what to do when one is not bound, or when adding a dependency to this plugin.
---

# leo-platform dependencies

This plugin names no other plugin. Where it needs another capability it says "the `<module>` module", and `leo-composition-root` binds that module to an implementation.

## Modules this plugin depends on
| Module | Operations used | What it provides | Need |
|---|---|---|---|
| `agent-conduct` | behavior-rules | How agents work: token discipline, requests, output, gates. | optional |
| `backend-standards` | serverless | Backend conventions: DDD/CQRS modules, serverless, auth, email. | optional |
| `engineering-review` | - | Independent convention audit and frontend load-speed review of code. | optional |
| `error-triage` | prod | Triage of error-tracker issues, prod and non-prod. | optional |
| `implementation` | - | Backend and frontend implementation; never designs, never reviews its own work. | optional |
| `product-management` | create-tracker-issue | Idea to decided PRD to tracker work. | optional |
| `qa-gate` | - | Blocking QA sign-off before a ship. | optional |
| `repo-vocabulary` | - | The repo-specific values (branches, tools, commands, policies) every skill reads by concept name. | required |
| `security-gate` | - | Advisory security sign-off after QA. | optional |
| `verification` | debug-and-verify, journey-walk | Proof a change works: debugging, journey walks, pre-launch sweeps. | optional |

## When a module is unbound
A module marked optional that has no binding (or whose plugin is not installed): say which module is missing, skip the step that needs it, and continue. A module marked required stops the work: report it and ask.

## Modules this plugin provides
`branch-flow`, `platform`, `release`. The binding for each is in `leo-composition-root`.

## Keeping this current
Add a row when a skill in this plugin starts depending on a module; remove it when the last use goes. Do not name another plugin here.
