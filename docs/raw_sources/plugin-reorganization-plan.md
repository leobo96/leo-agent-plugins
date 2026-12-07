# Plugin Reorganization Plan — Workflow-Based Structure

## Goal

Reorganize `leo-agent-plugins` from role-based plugins (coder-skills, designer-skills, reviewer-skills, etc.) to **workflow-step-based plugins** that mirror the validated archify dependency map:

```
Core → Orchestrator → {Product, Designer, Coder} (Layer 3, same layer) → Review (sidecar of hands) → Maintain
Factory (independent): Improve Factory → Watch Productivity → Self-Improvement → AI Infrastructure
```

## New Plugin Directory Structure

| New Plugin | Plugin Folder | Workflow Lane | Role |
|---|---|---|---|
| leo-shared-core | `plugins/leo-shared-core/` | Layer 1 — Base | Infra, hooks, rules, settings |
| leo-orchestrator-plan | `plugins/leo-orchestrator-plan/` | Layer 2 — Orchestrator | Routes product vs factory work |
| leo-product-ideate | `plugins/leo-product-ideate/` | Layer 3 — Product: Ideate & Plan | entry → PRD → tracker |
| leo-product-code | `plugins/leo-product-code/` | Layer 3 — Product: Build & Ship | build → test → hygiene → ship → promote |
| leo-product-operate | `plugins/leo-product-operate/` | Layer 3 — Product: Operate & Support | analytics → support |
| leo-designer | `plugins/leo-designer/` | Layer 3 — Designer (hand) | canvas, UI motion, ux, designer-review |
| leo-product-code | `plugins/leo-product-code/` | Layer 3 — Coder (hand) | coder-review, FCIS per coder + backend, frontend |
| leo-reviewer | `plugins/leo-reviewer/` | Layer 3 — Reviewer sidecar | audits designer/coder, reports to maintainer |
| leo-factory-infra | `plugins/leo-factory-infra/` | Layer 3 — Factory (independent) | infra mgmt, improve, watch, self-improve |
| leo-product-operate | `plugins/leo-product-operate/` | Layer 4 — Product · Operate & Maintain | triage, Dependabot, Sentry, error tracking, hotfix |
| leo-shared-commands | `plugins/leo-shared-commands/` | User-only commands | disable-model-invocation: true |
| leo-personal-life | `plugins/leo-personal-life/` | Personal life tooling | unchanged |

## Skill-to-Plugin Mapping

| Skill | New Plugin | Workflow Lane |
|---|---|---|
| leo-product-idea-to-prd | leo-product-ideate | Product · Ideate & Plan |
| leo-prd-to-tracker-work | leo-product-ideate | Product · Ideate & Plan |
| leo-coder-spec-driven | leo-product-code | Product · Build & Ship |
| leo-debug-bug-fix-verification | leo-product-code | Product · Build & Ship |
| leo-test-architecture-rules | leo-orchestrator-review | Shared · Verify |
| leo-pr-hygiene-gate | leo-orchestrator-review | Shared · Pre-PR gate |
| leo-ship | leo-product-operate | Product · Ship PR |
| leo-branch-promotion-pr | leo-product-operate | Product · Promote |
| leo-analytics-tracking-audit | leo-factory-watch | Factory watch · Analytics |
| leo-write-support-articles | leo-product-operate | Product · Operate · Support |
| leo-design-canvas-spec | leo-designer | Designer · Canvas spec |
| leo-design-critique-review | leo-designer | Designer · Designer-review |
| leo-ui-motion-rules | leo-designer | Designer · UI motion |
| leo-ui-prototype-design | leo-designer | Designer · Prototype |
| leo-user-journey-flow-design | leo-designer | Designer · User journey |
| leo-ux-rules | leo-designer | Designer · UX rules |
| leo-coder-skills (merge target) | leo-product-code | Coder · Coder hand |
| leo-ddd-cqrs-backend | leo-product-code | Coder · FCIS |
| leo-app-routing-rules | leo-product-code | Coder · Routing |
| leo-react-component-rules | leo-product-code | Coder · Components |
| leo-frontend-api-layer | leo-product-code | Coder · Frontend API |
| leo-serverless-backend | leo-product-code | Coder · Backend |
| leo-preflight-checks | leo-orchestrator-review | Shared · Preflight |
| leo-repo-concepts | leo-shared-core | Core · Vocabulary |
| leo-typescript-rules | leo-shared-core | Core · Type rules |
| leo-agent-behavior-rules | leo-shared-core | Core · Agent behavior |
| leo-engineer-roles | leo-shared-core | Core · Role definitions |
| leo-skill-discovery-installer | leo-shared-core | Core · Skill discovery |
| leo-convention-audit | leo-reviewer | Reviewer sidecar · Convention audit |
| leo-ci-failure-fixer | leo-factory-watch | Factory watch · CI fix |
| leo-frontend-load-speed | leo-reviewer | Reviewer sidecar · Load speed |
| leo-monorepo-health-check | leo-reviewer | Reviewer sidecar · Monorepo health |
| leo-test-suite-audit | leo-reviewer | Reviewer sidecar · Test suite audit |
| leo-session-prompt-audit | leo-factory-improve | Factory improve · Session audit |
| leo-repo-declutter-cleanup | leo-reviewer | Reviewer sidecar · Declutter |
| leo-triage-dependabot | leo-product-operate | Product · Dependabot |
| leo-prod-error-triage | leo-product-operate | Maintain · Prod triage |
| leo-nonprod-error-triage | leo-product-operate | Maintain · Non-prod triage |
| leo-orchestrator-playbook-steps | leo-orchestrator-plan | Orchestrator · Playbook |
| leo-orchestrator-sync-personal | leo-orchestrator-plan | Orchestrator · Sync personal |
| leo-skill-policy-exec-refactor | leo-orchestrator-plan | Orchestrator · Policy/exec refactor |
| leo-add-rule | leo-factory-improve | Factory improve · Add rule |
| leo-backport | leo-shared-commands | Commands · Merge base |
| leo-curate-wiki | leo-shared-commands | Commands · Curate wiki |
| leo-find-enforcement-opportunities | leo-factory-improve | Factory improve · Find enforcement |
| leo-fold-corpus-rules | leo-factory-improve | Factory improve · Fold corpus |
| leo-handoff | leo-shared-commands | Commands · Handoff note |
| leo-hotfix | leo-shared-commands | Commands · Production hotfix |
| leo-scaffold-backend-module | leo-shared-commands | Commands · Scaffold backend |
| leo-retarget-branch | leo-shared-commands | Commands · Rebase PR stack |
| leo-sst-stage-ops | leo-factory-infra | Factory infra · SST stage ops |
| leo-check-learnings | leo-shared-commands | Commands · Capture learnings |
| leo-whats-next | leo-shared-commands | Commands · Rank next actions |
| leo-write-team-messages | leo-shared-commands | Commands · Team messages |
| leo-shell-command-safety | leo-shared-commands | Commands · Shell safety |
| leo-start-dev-servers | leo-shared-commands | Commands · Start dev servers |
| leo-superpowers-stand-ins | leo-factory-self | Factory self · Superpowers stand-ins |
| leo-ui-copy-storybook | leo-shared-commands | Commands · UI copy/storybook |
| leo-zod-schema-rules | leo-shared-commands | Commands · Zod schemas |
| leo-create-tracker-issue | leo-shared-commands | Commands · Create tracker issue |
| leo-extract-components | leo-shared-commands | Commands · Extract shared UI |
| leo-git-flow-release | leo-product-code | Product · Build & Ship |
| leo-install-prerequisites | leo-shared-commands | Commands · Install prerequisites |
| leo-persisted-schema-migration | leo-shared-commands | Commands · Persisted schema migration |
| leo-terminal-notion | leo-personal-life | Personal · Terminal notion |
| leo-terminal-todoist | leo-personal-life | Personal · Terminal todoist |
| leo-tech-resume-writer | leo-personal-life | Personal · Tech resume writer |
| leo-resume-ats-optimizer | leo-personal-life | Personal · Resume ATS optimizer |
| leo-cover-letter-writer | leo-personal-life | Personal · Cover letter writer |
| leo-archify | leo-personal-life | Personal · Archify diagrams |

**Total: 71 skills**

## Skills Not Fitting Current Workflow (Extracted to References)

| Skill | Reason | Extraction Target |
|---|---|---|
| `leo-shell-command-safety` | Destructive/background shell commands — workflow-adjacent, not product/factory core | `references/shell-safety.md` in leo-shared-commands |
| `leo-superpowers-stand-ins` | Stand-ins for missing superpowers — utility, not workflow step | `references/superpowers-stand-ins.md` in leo-factory-self |
| `leo-extract-components` | Extraction utility — not a workflow step | `references/extract-shared-ui.md` in leo-product-code |

## Implementation Steps

1. Create `docs/raw_sources/plugin-reorganization-plan.md` (this file)
2. Create new plugin directories with `.claude-plugin/` manifests
3. `git mv` skills from old plugins to new plugins
4. Patch each `SKILL.md` frontmatter `name:` field if renamed
5. Patch all cross-references between skills
6. Update `.claude-plugin/marketplace.json`
7. Update `tests/lib.sh` paths
8. Run `bash tests/run.sh` — all green
9. Commit

## Constraint Verification

- [ ] No symlinks
- [ ] No duplication — each skill in exactly one plugin
- [ ] Product lane: 0 gaps (all steps covered)
- [ ] Reviewer is sidecar of hands (designer/coder), not downstream
- [ ] Designer and coder in same layer as product
- [ ] FCIS (ddd-cqrs-backend) in coder layer
- [ ] Factory independent (no edges to/from product)
- [ ] All skill-related tests pass
