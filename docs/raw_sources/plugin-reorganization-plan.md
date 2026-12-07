# Plugin Reorganization Plan — Role-Based Structure

## Goal

Reorganize `leo-agent-plugins` into plugins that mirror real company roles. Every skill carries the name of its plugin (`leo-[plugin]-[skill]`; product skills prefixed `leo-product-[role]-`), lives in exactly one plugin, and there are no symlinks or duplicates. Reviewer roles (eng-reviewer, design-reviewer) check that conventions are respected; PM and team-lead impersonate all roles.

## Plugin directory structure

| Plugin | Real-world role | Folder |
|---|---|---|
| leo-product | Product team (separate agents; PM impersonates all) | `plugins/leo-product/` |
| leo-product-qa | Independent QA | `plugins/leo-product-qa/` |
| leo-platform | Platform / DevOps (release manager: promotion to prod, ship PRs, CI/CD) | `plugins/leo-platform/` |
| leo-dev-ex | DevEx | `plugins/leo-dev-ex/` |
| leo-product-operate | Product Ops / SRE | `plugins/leo-product-operate/` |
| leo-tech-lead | Tech Lead / EM (org-wide orchestrator) | `plugins/leo-tech-lead/` |
| leo-shared-core | Cross-cutting | `plugins/leo-shared-core/` |
| leo-platform-self | Personal | `plugins/leo-platform-self/` |
| leo-shared-commands | User-only commands (`disable-model-invocation: true`) | `plugins/leo-shared-commands/` |

Deleted or emptied: `leo-orchestrator-review`, `leo-orchestrator-plan` (replaced by `leo-tech-lead`), `leo-product-code`, `leo-product-ideate`, `leo-product-design-ui`.

## Roles inside leo-product

| Role | Agent file |
|---|---|
| pm | `plugins/leo-product/agents/pm.md` |
| design | `plugins/leo-product/agents/design.md` |
| design-reviewer | `plugins/leo-product/agents/design-reviewer.md` |
| eng | `plugins/leo-product/agents/eng.md` |
| eng-reviewer | `plugins/leo-product/agents/eng-reviewer.md` |
| team-lead | `plugins/leo-product/agents/team-lead.md` (impersonates pm, design, design-reviewer, eng, eng-reviewer) |

## Skill rename mapping

| From | To |
|---|---|
| leo-product-idea-to-prd | leo-product-pm-idea-to-prd |
| leo-prd-to-tracker-work | leo-product-pm-prd-to-tracker-work |
| leo-create-tracker-issue | leo-product-pm-create-tracker-issue |
| leo-design-canvas-spec | leo-product-design-canvas-spec |
| leo-ui-motion-rules | leo-product-design-ui-motion-rules |
| leo-ui-prototype-design | leo-product-design-ui-prototype-design |
| leo-user-journey-flow-design | leo-product-design-user-journey-flow-design |
| leo-ux-rules | leo-product-design-ux-rules |
| leo-design-critique-review | leo-product-design-reviewer-critique-review |
| leo-coder-spec-driven | leo-product-eng-coder-spec-driven |
| leo-ddd-cqrs-backend | leo-product-eng-ddd-cqrs-backend |
| leo-serverless-backend | leo-product-eng-serverless-backend |
| leo-frontend-api-layer | leo-product-eng-frontend-api-layer |
| leo-react-component-rules | leo-product-eng-react-component-rules |
| leo-app-routing-rules | leo-product-eng-app-routing-rules |
| leo-typescript-rules | leo-product-eng-typescript-rules |
| leo-zod-schema-rules | leo-product-eng-zod-schema-rules |
| leo-coding-principles | leo-product-eng-coding-principles |
| leo-scaffold-backend-module | leo-product-eng-scaffold-backend-module |
| leo-extract-components | leo-product-eng-extract-components |
| leo-satellite-app-handoff | leo-product-eng-satellite-app-handoff |
| leo-ci-failure-fixer | leo-product-eng-ci-failure-fixer |
| leo-preflight-checks | leo-product-eng-preflight-checks |
| leo-pr-hygiene-gate | leo-product-eng-pr-hygiene-gate |
| leo-convention-audit | leo-product-eng-reviewer-convention-audit |
| leo-frontend-load-speed | leo-product-eng-reviewer-frontend-load-speed |
| leo-debug-bug-fix-verification | leo-product-qa-debug-bug-fix-verification |
| leo-test-architecture-rules | leo-product-qa-test-architecture-rules |
| leo-test-suite-audit | leo-product-qa-test-suite-audit |
| leo-qa-sign-off | leo-product-qa-qa-sign-off |
| leo-ship | leo-platform-ship |
| leo-promote | leo-platform-promote |
| leo-git-flow-release | leo-platform-git-flow-release |
| leo-backport | leo-platform-backport |
| leo-retarget-branch | leo-platform-retarget-branch |
| leo-persisted-schema-migration | leo-platform-persisted-schema-migration |
| leo-sst-stage-ops | leo-platform-sst-stage-ops |
| leo-add-rule | leo-dev-ex-add-rule |
| leo-find-enforcement-opportunities | leo-dev-ex-find-enforcement-opportunities |
| leo-fold-corpus-rules | leo-dev-ex-fold-corpus-rules |
| leo-session-prompt-audit | leo-dev-ex-session-prompt-audit |
| leo-monorepo-health-check | leo-dev-ex-monorepo-health-check |
| leo-repo-declutter-cleanup | leo-dev-ex-repo-declutter-cleanup |
| leo-analytics-tracking-audit | leo-product-operate-analytics-tracking-audit |
| leo-hotfix | leo-product-operate-hotfix |
| leo-prod-error-triage | leo-product-operate-prod-error-triage |
| leo-nonprod-error-triage | leo-product-operate-nonprod-error-triage |
| leo-triage-dependabot | leo-product-operate-triage-dependabot |
| leo-write-support-articles | leo-product-operate-write-support-articles |
| leo-orchestrator-playbook-steps | leo-tech-lead-orchestrator-playbook-steps |
| leo-orchestrator-sync-personal | leo-tech-lead-orchestrator-sync-personal |
| leo-skill-policy-exec-refactor | leo-tech-lead-skill-policy-exec-refactor |
| leo-repo-concepts | leo-shared-core-repo-concepts |
| leo-agent-behavior-rules | leo-shared-core-agent-behavior-rules |
| leo-engineer-roles | leo-shared-core-engineer-roles |
| leo-superpowers-stand-ins | leo-platform-self-superpowers-stand-ins |

`leo-command-to-skill-alias` stays in `leo-dev-ex` (not renamed).

## What to touch per skill rename

1. `git mv` the skill directory to its new name.
2. Patch `SKILL.md` frontmatter `name:` field to the new name.
3. Patch `description:` line to reflect the new plugin/role.
4. Update all internal references to the old skill name (`references/`, alias files under `plugins/leo-shared-commands/commands/`, agent files that reference the skill).

## Global files updated

- `.claude-plugin/marketplace.json` — plugin list and descriptions
- `scripts/create_manifests.py` — plugin entries (regenerates `plugins/*/.claude-plugin/plugin.json`)
- `tests/lib.sh` — `SKILL_PLUGINS` array
- `docs/raw_sources/plugin-reorganization-plan.md` — this file (skill → plugin mapping table)
- `docs/raw_sources/skills.md` — skill phase groups and role annotations; every skill name listed
- Agent files — `plugins/leo-tech-lead/agents/leo-tech-lead.md` (was `leo-orchestrator-plan.md`), new `plugins/leo-product/agents/{pm,design,design-reviewer,eng,eng-reviewer,team-lead}.md`
- Shared-command alias files under `plugins/leo-shared-commands/commands/`

## Verification

Run `bash tests/run.sh` — only pre-existing failures allowed (`leo-coder-build`, `leo-product-maintain` name mismatches, `BIOME` unbound). No new failures.

## Constraint verification

- [x] No symlinks
- [x] No duplication — each skill in exactly one plugin
- [x] Reviewer checks conventions are respected (eng-reviewer: convention audit + frontend load speed; design-reviewer: design critique)
- [x] PM and team-lead impersonate all product roles
