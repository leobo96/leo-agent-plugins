---
name: leo-security-dependencies
description: Use when you need to know which modules the leo-security plugin depends on, what each is used for and what to do when one is not bound, or when adding a dependency to this plugin.
---

# leo-security dependencies

This plugin names no other plugin. Where it needs another capability it says "the `<module>` module", and `leo-composition-root` binds that module to an implementation.

## Modules this plugin depends on
| Module | Operations used | What it provides | Need |
|---|---|---|---|
| `backend-standards` | auth | Backend conventions: DDD/CQRS modules, serverless, auth, email. | optional |
| `coding-standards` | security-rules | Language and security conventions every coder follows. | optional |
| `dependency-triage` | - | Verdicts on open Dependabot PRs. | optional |
| `engineering-review` | convention-audit | Independent convention audit and frontend load-speed review of code. | optional |
| `implementation` | - | Backend and frontend implementation; never designs, never reviews its own work. | optional |
| `qa-gate` | - | Blocking QA sign-off before a ship. | optional |
| `release` | ship | Shipping and promotion to prod, hotfixes, schema migrations and stage operations. | optional |

## When a module is unbound
A module marked optional that has no binding (or whose plugin is not installed): say which module is missing, skip the step that needs it, and continue. A module marked required stops the work: report it and ask.

## Modules this plugin provides
`security`, `security-gate`. The binding for each is in `leo-composition-root`.

## Keeping this current
Add a row when a skill in this plugin starts depending on a module; remove it when the last use goes. Do not name another plugin here.
