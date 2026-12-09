---
name: leo-dev-ex-dependencies
description: Use when you need to know which modules the leo-dev-ex plugin depends on, what each is used for and what to do when one is not bound, or when adding a dependency to this plugin.
---

# leo-dev-ex dependencies

This plugin names no other plugin. Where it needs another capability it says "the `<module>` module", and `leo-composition-root` binds that module to an implementation.

## Modules this plugin depends on
| Module | Operations used | What it provides | Need |
|---|---|---|---|
| `backend-standards` | scaffold-module | Backend conventions: DDD/CQRS modules, serverless, auth, email. | optional |
| `branch-flow` | backport, git-flow, pr-hygiene, preflight, retarget | Git and PR flow: branches, worktrees, rebases, back-ports and merge verdicts. | optional |
| `ci-repair` | - | Diagnose and fix failing CI. | optional |
| `coding-standards` | typescript | Language and security conventions every coder follows. | optional |
| `dependency-triage` | - | Verdicts on open Dependabot PRs. | optional |
| `engineering-review` | - | Independent convention audit and frontend load-speed review of code. | optional |
| `frontend-standards` | extract-components | Frontend conventions: components, craft, API layer, routing, stories. | optional |
| `implementation` | spec-driven | Backend and frontend implementation; never designs, never reviews its own work. | optional |
| `management-playbook` | onboard, playbook | Tiers, planning, routing, briefing, issue assignment and onboarding for leads. | optional |
| `platform` | - | Devops, infrastructure and release management. | optional |
| `product-management` | create-tracker-issue | Idea to decided PRD to tracker work. | optional |
| `release` | hotfix, promote, ship | Shipping and promotion to prod, hotfixes, schema migrations and stage operations. | optional |
| `repo-vocabulary` | - | The repo-specific values (branches, tools, commands, policies) every skill reads by concept name. | required |
| `test-practice` | architecture | Test layers, result-over-interaction style and suite audits. | optional |
| `working-aids` | dev-servers | Helpers every role uses: dev servers, feature map, handoff, what-is-next, team messages, slides. | optional |

## When a module is unbound
A module marked optional that has no binding (or whose plugin is not installed): say which module is missing, skip the step that needs it, and continue. A module marked required stops the work: report it and ask.

## Modules this plugin provides
`agent-tooling`, `codebase-health`, `developer-experience`. The binding for each is in `leo-composition-root`.

## Keeping this current
Add a row when a skill in this plugin starts depending on a module; remove it when the last use goes. Do not name another plugin here.
