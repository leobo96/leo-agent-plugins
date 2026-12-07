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
| leo-core | `plugins/leo-core/` | Layer 1 — Base | Infra, hooks, rules, settings |
| leo-orchestrator | `plugins/leo-orchestrator/` | Layer 2 — Orchestrator | Routes product vs factory work |
| leo-ideation | `plugins/leo-ideation/` | Layer 3 — Product: Ideate & Plan | entry → PRD → tracker |
| leo-implementation | `plugins/leo-implementation/` | Layer 3 — Product: Build & Ship | build → test → hygiene → ship → promote |
| leo-deployment | `plugins/leo-deployment/` | Layer 3 — Product: Operate & Support | analytics → support |
| leo-designer | `plugins/leo-designer/` | Layer 3 — Designer (hand) | canvas, UI motion, ux, designer-review |
| leo-coder | `plugins/leo-coder/` | Layer 3 — Coder (hand) | coder-review, FCIS per coder + backend, frontend |
| leo-reviewer | `plugins/leo-reviewer/` | Layer 3 — Reviewer sidecar | audits designer/coder, reports to maintainer |
| leo-factory | `plugins/leo-factory/` | Layer 3 — Factory (independent) | infra mgmt, improve, watch, self-improve |
| leo-maintainer | `plugins/leo-maintainer/` | Layer 4 — Maintain | triage, Dependabot, Sentry |
| leo-commands | `plugins/leo-commands/` | User-only commands | disable-model-invocation: true |
| leo-personal-life | `plugins/leo-personal-life/` | Personal life tooling | unchanged |

## Skill-to-Plugin Mapping

| Skill | New Plugin | Workflow Lane |
|---|---|---|
| leo-product-idea-to-prd | leo-ideation | Product · Ideate & Plan |
| leo-prd-to-tracker-work | leo-ideation | Product · Ideate & Plan |
| leo-coder-spec-driven | leo-implementation | Product · Build & Ship |
| leo-debug-bug-fix-verification | leo-implementation | Product · Build & Ship |
| leo-test-writing-conventions | leo-verification | Shared · Verify |
| leo-pr-hygiene-gate | leo-verification | Shared · Pre-PR gate |
| leo-ship-feature-pr | leo-deployment | Product · Ship PR |
| leo-branch-promotion-pr | leo-deployment | Product · Promote |
| leo-analytics-tracking-audit | leo-deployment | Product · Operate · Analytics |
| leo-write-support-articles | leo-deployment | Product · Operate · Support |
| leo-design-canvas-spec | leo-designer | Designer · Canvas spec |
| leo-design-critique-review | leo-designer | Designer · Designer-review |
| leo-ui-motion-rules | leo-designer | Designer · UI motion |
| leo-ui-prototype-design | leo-designer | Designer · Prototype |
| leo-user-journey-flow-design | leo-designer | Designer · User journey |
| leo-ux-rules | leo-designer | Designer · UX rules |
| leo-coder-skills (merge target) | leo-coder | Coder · Coder hand |
| leo-ddd-cqrs-backend | leo-coder | Coder · FCIS |
| leo-app-routing-rules | leo-coder | Coder · Routing |
| leo-react-component-rules | leo-coder | Coder · Components |
| leo-frontend-api-layer | leo-coder | Coder · Frontend API |
| leo-serverless-backend | leo-coder | Coder · Backend |
| leo-preflight-checks | leo-verification | Shared · Preflight |
| leo-repo-concepts | leo-core | Core · Vocabulary |
| leo-typescript-rules | leo-core | Core · Type rules |
| leo-agent-behavior-rules | leo-core | Core · Agent behavior |
| leo-engineer-roles | leo-core | Core · Role definitions |
| leo-skill-discovery-installer | leo-personal-life-plugin | Personal-life · Skill discovery |
| leo-convention-audit | leo-reviewer | Reviewer sidecar · Convention audit |
| leo-ci-failure-fixer | leo-reviewer | Reviewer sidecar · CI fix |
| leo-frontend-load-speed | leo-reviewer | Reviewer sidecar · Load speed |
| leo-monorepo-health-check | leo-reviewer | Reviewer sidecar · Monorepo health |
| leo-test-suite-audit | leo-reviewer | Reviewer sidecar · Test suite audit |
| leo-session-prompt-audit | leo-reviewer | Reviewer sidecar · Session audit |
| leo-repo-declutter-cleanup | leo-reviewer | Reviewer sidecar · Declutter |
| leo-dependabot-pr-triage | leo-maintainer | Maintain · Dependabot |
| leo-nonprod-error-triage | leo-maintainer | Maintain · Non-prod triage |
| leo-prod-error-triage | leo-maintainer | Maintain · Prod triage |
| leo-orchestrator-playbook-steps | leo-orchestrator | Orchestrator · Playbook |
| leo-orchestrator-sync-personal | leo-orchestrator | Orchestrator · Sync personal |
| leo-skill-policy-exec-refactor | leo-orchestrator | Orchestrator · Policy/exec refactor |
| leo-add-coding-rule | leo-commands | Commands · Add rule |
| leo-merge-base-to-integration | leo-commands | Commands · Merge base |
| leo-curate-knowledge-wiki | leo-commands | Commands · Curate wiki |
| leo-find-enforcement-opportunities | leo-commands | Commands · Find enforcement |
| leo-write-handoff-note | leo-commands | Commands · Handoff note |
| leo-production-hotfix | leo-commands | Commands · Production hotfix |
| leo-scaffold-backend-module | leo-commands | Commands · Scaffold backend |
| leo-rebase-pr-stack | leo-commands | Commands · Rebase PR stack |
| leo-sst-stage-ops | leo-commands | Commands · SST stage ops |
| leo-capture-session-learnings | leo-commands | Commands · Capture learnings |
| leo-rank-next-actions | leo-commands | Commands · Rank next actions |
| leo-write-team-messages | leo-commands | Commands · Team messages |
| leo-shell-command-safety | leo-commands | Commands · Shell safety |
| leo-start-dev-servers | leo-commands | Commands · Start dev servers |
| leo-superpowers-stand-ins | leo-commands | Commands · Superpowers stand-ins |
| leo-ui-copy-storybook | leo-commands | Commands · UI copy/storybook |
| leo-zod-schema-rules | leo-commands | Commands · Zod schemas |
| leo-create-tracker-issue | leo-commands | Commands · Create tracker issue |
| leo-extract-shared-ui-components | leo-commands | Commands · Extract shared UI |
| leo-git-flow-release | leo-commands | Commands · Git flow release |
| leo-install-prerequisites | leo-commands | Commands · Install prerequisites |
| leo-persisted-schema-migration | leo-commands | Commands · Persisted schema migration |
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
| `leo-shell-command-safety` | Destructive/background shell commands — workflow-adjacent, not product/factory core | `references/shell-safety.md` in leo-commands |
| `leo-superpowers-stand-ins` | Stand-ins for missing superpowers — utility, not workflow step | `references/superpowers-stand-ins.md` in leo-commands |
| `leo-extract-shared-ui-components` | Extraction utility — not a workflow step | `references/extract-shared-ui.md` in leo-commands |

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
