---
name: leo-constitution-dependencies
description: Use when you need to know which modules the leo-constitution plugin depends on, what each is used for and what to do when one is not bound, or when adding a dependency to this plugin.
---

# leo-constitution dependencies

This plugin names no other plugin. Where it needs another capability it says "the `<module>` module", and `leo-composition-root` binds that module to an implementation.

## Modules this plugin depends on
| Module | Operations used | What it provides | Need |
|---|---|---|---|
| `agent-tooling` | add-skill, cut-text, fold-corpus, new-rule | Rules, skills, corpus folding and prompt audits for agents. | optional |
| `backend-standards` | ddd-cqrs, scaffold-module, serverless | Backend conventions: DDD/CQRS modules, serverless, auth, email. | optional |
| `branch-flow` | backport, git-flow, pr-hygiene, preflight | Git and PR flow: branches, worktrees, rebases, back-ports and merge verdicts. | optional |
| `ci-repair` | - | Diagnose and fix failing CI. | optional |
| `codebase-health` | analytics-tracking, declutter, monorepo | Monorepo health, declutter and analytics-tracking audits. | optional |
| `coding-standards` | principles | Language and security conventions every coder follows. | optional |
| `design` | ui-prototype | Canvas specs, flows, prototypes and design rules; never production code. | optional |
| `design-review` | critique | Independent design critique and audit reports. | optional |
| `developer-experience` | reviewer | Improves agent capabilities and codebase health. | optional |
| `engineering-review` | convention-audit, load-speed | Independent convention audit and frontend load-speed review of code. | optional |
| `error-triage` | nonprod, prod | Triage of error-tracker issues, prod and non-prod. | optional |
| `frontend-standards` | app-routing, react-components | Frontend conventions: components, craft, API layer, routing, stories. | optional |
| `implementation` | spec-driven | Backend and frontend implementation; never designs, never reviews its own work. | optional |
| `management-playbook` | playbook | Tiers, planning, routing, briefing, issue assignment and onboarding for leads. | optional |
| `platform` | - | Devops, infrastructure and release management. | optional |
| `product-lead` | - | Product team hub: directs and relays between the product roles; impersonates any of them. | optional |
| `product-management` | create-tracker-issue, idea-to-prd, prd-to-tracker | Idea to decided PRD to tracker work. | optional |
| `qa` | - | Independent verification of work before completion. | optional |
| `release` | hotfix, promote, schema-migration, ship, stage-ops | Shipping and promotion to prod, hotfixes, schema migrations and stage operations. | optional |
| `security` | - | Independent security verification of a change. | optional |
| `support-content` | - | Support-center articles for the inbox AI agent. | optional |
| `tech-lead` | - | Sizes changes, routes and briefs work, coordinates review; delegates only to its direct reports. | optional |
| `test-practice` | architecture, suite-audit | Test layers, result-over-interaction style and suite audits. | optional |
| `verification` | debug-and-verify | Proof a change works: debugging, journey walks, pre-launch sweeps. | optional |
| `working-aids` | dev-servers, feature-map, team-messages | Helpers every role uses: dev servers, feature map, handoff, what-is-next, team messages, slides. | optional |

## When a module is unbound
A module marked optional that has no binding (or whose plugin is not installed): say which module is missing, skip the step that needs it, and continue. A module marked required stops the work: report it and ask.

## Modules this plugin provides
`agent-conduct`, `repo-vocabulary`, `superpowers-fallback`. The binding for each is in `leo-composition-root`.

## Keeping this current
Add a row when a skill in this plugin starts depending on a module; remove it when the last use goes. Do not name another plugin here.
