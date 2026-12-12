> **Superseded (historical):** written before the 13-plugin layout (`leo-registry`, `leo-shared`, `leo-ctpo` and others). Plugin names below may be old; see ARCHITECTURE.md and `plugins/leo-registry/skills/leo-registry/references/modules.md` for the current state.

# Plugin Reorganization Plan — Role-Based Structure

## Goal

Reorganize `leo-agent-plugins` into plugins that mirror real company roles. Every skill carries the name of its plugin (`leo-[plugin]-[skill]`; product skills prefixed `leo-product-[role]-`), lives in exactly one plugin, and there are no symlinks or duplicates. Reviewer roles (leo-eng-reviewer, leo-design-reviewer) check that conventions are respected; PM and leo-head-of-product impersonate all roles.

## Plugin directory structure

| Plugin | Real-world role | Folder |
|---|---|---|
| leo-product | Product team (separate agents; PM impersonates all) | `plugins/leo-product/` |
| leo-qa | Independent QA | `plugins/leo-qa/` |
| leo-platform | Platform / DevOps (release manager: promotion to prod, ship PRs, CI/CD) | `plugins/leo-platform/` |
| leo-dev-ex | DevEx | `plugins/leo-dev-ex/` |
| leo-prod-ops | Product Ops / SRE | `plugins/leo-prod-ops/` |
| leo-ctpo | Tech Lead / EM (org-wide orchestrator) | `plugins/leo-ctpo/` |
| leo-soft-skills | Soft skills (outside role hierarchy, every agent relies on them) | `plugins/leo-soft-skills/` |
|| leo-constitution | Cross-cutting infrastructure | `plugins/leo-constitution/` |
||| leo-librarian | Librarian (docs governance: raw_sources as source of truth, wiki curation reads from raw_sources) | `plugins/leo-librarian/` |
||| leo-admin-commands | User-only commands (`disable-model-invocation: true`) | `plugins/leo-admin-commands/` |

Deleted or emptied: `leo-orchestrator-review`, `leo-orchestrator-plan` (replaced by `leo-ctpo`), `leo-product-code`, `leo-product-ideate`, `leo-product-design-ui`.

## Roles inside leo-product

| Role | Agent file |
|---|---|
| leo-pm | `plugins/leo-product/agents/leo-pm.md` |
| leo-design | `plugins/leo-product/agents/leo-design.md` |
| leo-design-reviewer | `plugins/leo-product/agents/leo-design-reviewer.md` |
| leo-eng | `plugins/leo-product/agents/leo-eng.md` |
| leo-eng-reviewer | `plugins/leo-product/agents/leo-eng-reviewer.md` |
| leo-head-of-product | `plugins/leo-product/agents/leo-head-of-product.md` (impersonates leo-pm, leo-design, leo-design-reviewer, leo-eng, leo-eng-reviewer) |

## Skill rename mapping

| From | To |
|---|---|
| leo-product-idea-to-prd | leo-product-pm-idea-to-prd |
| leo-prd-to-tracker-work | leo-product-pm-prd-to-tracker-work |
| leo-create-tracker-issue | leo-product-pm-create-tracker-issue |
| leo-leo-design-canvas-spec | leo-product-design-canvas-spec |
| leo-ui-motion-rules | leo-product-design-ui-motion-rules |
| leo-ui-prototype-leo-design | leo-product-design-ui-prototype-design |
| leo-user-journey-flow-leo-design | leo-product-design-user-journey-flow-design |
| leo-ux-rules | leo-product-design-ux-rules |
| leo-leo-design-critique-review | leo-product-design-reviewer-critique-review |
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
| leo-satellite-app-handoff | leo-platform-satellite-app-linking |
| leo-ci-failure-fixer | leo-qa-ci-failure-fixer |
| leo-preflight-checks | leo-platform-preflight-checks |
| leo-pr-hygiene-gate | leo-platform-pr-hygiene-gate |
| leo-convention-audit | leo-product-eng-reviewer-convention-audit |
| leo-frontend-load-speed | leo-product-eng-reviewer-frontend-load-speed |
| leo-debug-bug-fix-verification | leo-qa-debug-bug-fix-verification |
| leo-test-architecture-rules | leo-qa-test-architecture-rules |
| leo-test-suite-audit | leo-qa-test-suite-audit |
| leo-ship | leo-platform-ship |
| leo-promote | leo-platform-promote |
| leo-git-flow-release | leo-platform-git-flow-release |
| leo-backport | leo-platform-backport |
| leo-retarget-branch | leo-platform-retarget-branch |
| leo-persisted-schema-migration | leo-platform-persisted-schema-migration |
| leo-sst-stage-ops | leo-platform-sst-stage-ops |
| leo-add-rule | leo-dev-ex-add-skills-to-organization |
| leo-find-enforcement-opportunities | leo-dev-ex-find-enforcement-opportunities |
| leo-add-skills-to-organization | leo-dev-ex-add-skills-to-organization |
| leo-session-prompt-audit | leo-dev-ex-session-prompt-audit |
| leo-monorepo-health-check | leo-dev-ex-monorepo-health-check |
| leo-repo-declutter-cleanup | leo-dev-ex-repo-declutter-cleanup |
| leo-analytics-tracking-audit | leo-dev-ex-analytics-tracking-audit |
| leo-hotfix | leo-platform-hotfix |
| leo-prod-error-triage | leo-prod-ops-prod-error-triage |
| leo-nonprod-error-triage | leo-prod-ops-nonprod-error-triage |
| leo-triage-dependabot | leo-prod-ops-triage-dependabot |
| leo-write-support-articles | leo-prod-ops-write-support-articles |
| leo-orchestrator-playbook-steps | leo-ctpo-manager-playbook |
| leo-orchestrator-sync-personal | leo-ctpo-manager-onboard |
| leo-skill-policy-exec-refactor | leo-dev-ex-skill-policy-exec-refactor |
| leo-repo-concepts | leo-constitution-repo-concepts |
| leo-agent-behavior-rules | leo-constitution-agent-behavior-rules |
| leo-engineer-roles | leo-constitution-engineer-roles |
| leo-superpowers-stand-ins | leo-constitution-superpowers-stand-ins |

`leo-dev-ex-command-to-skill-alias` stays in `leo-dev-ex` (not renamed).

## What to touch per skill rename

1. `git mv` the skill directory to its new name.
2. Patch `SKILL.md` frontmatter `name:` field to the new name.
3. Patch `description:` line to reflect the new plugin/role.
4. Update all internal references to the old skill name (`references/`, alias files under `plugins/leo-admin-commands/commands/`, agent files that reference the skill).

## Global files updated

- `.claude-plugin/marketplace.json` — plugin list and descriptions
- `scripts/create_manifests.py` — plugin entries (regenerates `plugins/*/.claude-plugin/plugin.json`)
- `tests/lib.sh` — `SKILL_PLUGINS` array
- `docs/raw_sources/plugin-reorganization-plan.md` — this file (skill → plugin mapping table)
- `docs/raw_sources/skills.md` — skill phase groups and role annotations; every skill name listed
- Agent files — `plugins/leo-ctpo/agents/leo-ctpo.md` (was `leo-orchestrator-plan.md`), new `plugins/leo-product/agents/{leo-pm,leo-design,leo-design-reviewer,leo-eng,leo-eng-reviewer,leo-head-of-product}.md`
- Shared-command alias files under `plugins/leo-admin-commands/commands/`

## Verification

Run `bash tests/run.sh` — only pre-existing failures allowed (`leo-coder-build`, `leo-product-maintain` name mismatches, `BIOME` unbound). No new failures.

## Constraint verification

- [x] No symlinks
- [x] No duplication — each skill in exactly one plugin
- [x] Reviewer checks conventions are respected (leo-eng-reviewer: convention audit + frontend load speed; leo-design-reviewer: leo-design critique)
- [x] PM and leo-head-of-product impersonate all product roles
