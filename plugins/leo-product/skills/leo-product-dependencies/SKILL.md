---
name: leo-product-dependencies
description: Use when you need to know which modules the leo-product plugin depends on, what each is used for and what to do when one is not bound, or when adding a dependency to this plugin.
---

# leo-product dependencies

This plugin names no other plugin. Where it needs another capability it says "the `<module>` module", and `leo-composition-root` binds that module to an implementation.

## Modules this plugin depends on
| Module | Operations used | What it provides | Need |
|---|---|---|---|
| `agent-conduct` | behavior-rules | How agents work: token discipline, requests, output, gates. | optional |
| `branch-flow` | git-flow, pr-hygiene, preflight | Git and PR flow: branches, worktrees, rebases, back-ports and merge verdicts. | optional |
| `ci-repair` | - | Diagnose and fix failing CI. | optional |
| `codebase-health` | analytics-tracking, monorepo | Monorepo health, declutter and analytics-tracking audits. | optional |
| `dependency-triage` | - | Verdicts on open Dependabot PRs. | optional |
| `error-triage` | prod | Triage of error-tracker issues, prod and non-prod. | optional |
| `management-playbook` | playbook | Tiers, planning, routing, briefing, issue assignment and onboarding for leads. | optional |
| `platform` | - | Devops, infrastructure and release management. | optional |
| `product-maintenance` | - | Live-product upkeep: triage, Dependabot and support ops. | optional |
| `qa` | - | Independent verification of work before completion. | optional |
| `release` | promote, satellite-app, schema-migration, ship | Shipping and promotion to prod, hotfixes, schema migrations and stage operations. | optional |
| `repo-vocabulary` | - | The repo-specific values (branches, tools, commands, policies) every skill reads by concept name. | required |
| `role-impersonation` | - | How a lead carries a role itself, or spawns it. | optional |
| `security` | pre-launch-sweep | Independent security verification of a change. | optional |
| `security-gate` | - | Advisory security sign-off after QA. | optional |
| `superpowers-fallback` | - | Stand-ins for optional superpowers skills. | optional |
| `tech-lead` | - | Sizes changes, routes and briefs work, coordinates review; delegates only to its direct reports. | optional |
| `test-practice` | architecture | Test layers, result-over-interaction style and suite audits. | optional |
| `verification` | debug-and-verify, pre-launch-sweep | Proof a change works: debugging, journey walks, pre-launch sweeps. | optional |
| `working-aids` | team-messages | Helpers every role uses: dev servers, feature map, handoff, what-is-next, team messages, slides. | optional |

## When a module is unbound
A module marked optional that has no binding (or whose plugin is not installed): say which module is missing, skip the step that needs it, and continue. A module marked required stops the work: report it and ask.

## Modules this plugin provides
`backend-standards`, `coding-standards`, `design`, `design-review`, `engineering-review`, `frontend-standards`, `implementation`, `product-lead`, `product-management`. The binding for each is in `leo-composition-root`.

## Keeping this current
Add a row when a skill in this plugin starts depending on a module; remove it when the last use goes. Do not name another plugin here.
