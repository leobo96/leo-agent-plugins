# Skills and agents

Agents (preloaded skills per agent are in each plugin's `agents/` folder): `leo-tech-lead` (`plugins/leo-tech-lead/agents/leo-tech-lead.md`, org-wide Tech Lead / EM orchestrator); `pm`, `design`, `design-reviewer`, `eng`, `eng-reviewer`, `team-lead` (`plugins/leo-product/agents/` — product team; `pm` and `team-lead` impersonate every product role); `leo-platform` (`plugins/leo-platform/agents/leo-platform.md`, release manager / DevOps); `leo-dev-ex` and `leo-dev-ex-reviewer` (`plugins/leo-dev-ex/agents/`, DevEx and its reviewer sidecar); `leo-product-maintain` (`plugins/leo-product-operate/agents/leo-product-maintain.md`).

## Skill → plugin → role mapping

| Skill | Plugin | Role |
|---|---|---|
| `leo-product-pm-idea-to-prd` | leo-product | pm |
| `leo-product-pm-prd-to-tracker-work` | leo-product | pm |
| `leo-product-pm-create-tracker-issue` | leo-product | pm |
| `leo-product-design-canvas-spec` | leo-product | design |
| `leo-product-design-ui-motion-rules` | leo-product | design |
| `leo-product-design-ui-prototype-design` | leo-product | design |
| `leo-product-design-user-journey-flow-design` | leo-product | design |
| `leo-product-design-ux-rules` | leo-product | design |
| `leo-product-design-reviewer-critique-review` | leo-product | design-reviewer |
| `leo-product-eng-coder-spec-driven` | leo-product | eng |
| `leo-product-eng-ddd-cqrs-backend` | leo-product | eng |
| `leo-product-eng-serverless-backend` | leo-product | eng |
| `leo-product-eng-frontend-api-layer` | leo-product | eng |
| `leo-product-eng-react-component-rules` | leo-product | eng |
| `leo-product-eng-app-routing-rules` | leo-product | eng |
| `leo-product-eng-typescript-rules` | leo-product | eng |
| `leo-product-eng-zod-schema-rules` | leo-product | eng |
| `leo-product-eng-coding-principles` | leo-product | eng |
| `leo-product-eng-scaffold-backend-module` | leo-product | eng |
| `leo-product-eng-extract-components` | leo-product | eng |
| `leo-product-eng-satellite-app-handoff` | leo-product | eng |
| `leo-product-eng-ci-failure-fixer` | leo-product | eng |
| `leo-product-eng-preflight-checks` | leo-product | eng |
| `leo-product-eng-pr-hygiene-gate` | leo-product | eng |
| `leo-product-eng-reviewer-convention-audit` | leo-product | eng-reviewer |
| `leo-product-eng-reviewer-frontend-load-speed` | leo-product | eng-reviewer |
| `leo-product-qa-debug-bug-fix-verification` | leo-product-qa | QA |
| `leo-product-qa-test-architecture-rules` | leo-product-qa | QA |
| `leo-product-qa-test-suite-audit` | leo-product-qa | QA |
| `leo-product-qa-qa-sign-off` | leo-product-qa | QA |
| `leo-product-operate-analytics-tracking-audit` | leo-product-operate | Product Ops |
| `leo-product-operate-hotfix` | leo-product-operate | Product Ops |
| `leo-product-operate-nonprod-error-triage` | leo-product-operate | Product Ops |
| `leo-product-operate-prod-error-triage` | leo-product-operate | Product Ops |
| `leo-product-operate-triage-dependabot` | leo-product-operate | Product Ops |
| `leo-product-operate-write-support-articles` | leo-product-operate | Product Ops |
| `leo-platform-ship` | leo-platform | platform |
| `leo-platform-promote` | leo-platform | platform |
| `leo-platform-git-flow-release` | leo-platform | platform |
| `leo-platform-backport` | leo-platform | platform |
| `leo-platform-retarget-branch` | leo-platform | platform |
| `leo-platform-persisted-schema-migration` | leo-platform | platform |
| `leo-platform-sst-stage-ops` | leo-platform | platform |
| `leo-dev-ex-add-rule` | leo-dev-ex | DevEx |
| `leo-dev-ex-find-enforcement-opportunities` | leo-dev-ex | DevEx |
| `leo-dev-ex-fold-corpus-rules` | leo-dev-ex | DevEx |
| `leo-dev-ex-monorepo-health-check` | leo-dev-ex | DevEx |
| `leo-dev-ex-repo-declutter-cleanup` | leo-dev-ex | DevEx |
| `leo-dev-ex-session-prompt-audit` | leo-dev-ex | DevEx |
| `leo-platform-self-superpowers-stand-ins` | leo-platform-self | platform self |
| `leo-tech-lead-orchestrator-playbook-steps` | leo-tech-lead | Tech Lead / EM |
| `leo-tech-lead-orchestrator-sync-personal` | leo-tech-lead | Tech Lead / EM |
| `leo-tech-lead-skill-policy-exec-refactor` | leo-tech-lead | Tech Lead / EM |
| `leo-shared-core-repo-concepts` | leo-shared-core | shared core |
| `leo-shared-core-agent-behavior-rules` | leo-shared-core | shared core |
| `leo-shared-core-engineer-roles` | leo-shared-core | shared core |
| `leo-command-to-skill-alias` | leo-dev-ex | DevEx (meta) |

Commands that stay as commands (user-invoked, no skill counterpart): `leo-check-learnings`, `leo-curate-wiki`, `leo-dev-servers`, `leo-handoff`, `leo-install-prerequisites`, `leo-shell-command-safety`, `leo-test-writing-conventions`, `leo-triage-sentry-nonprod`, `leo-triage-sentry-prod`, `leo-ui-copy-storybook`, `leo-whats-next`, `leo-write-team-messages`. Alias commands (same name as their skill, thin wrappers in `plugins/leo-shared-commands/commands/`): `leo-hotfix`, `leo-ship`, `leo-promote`, `leo-backport`, `leo-retarget-branch`, `leo-create-tracker-issue`, `leo-extract-components`, `leo-pr-hygiene-gate`, `leo-preflight-checks`, `leo-scaffold-backend-module`, `leo-session-prompt-audit`, `leo-triage-dependabot`, `leo-qa-sign-off`, `leo-find-enforcement-opportunities`, `leo-fold-corpus-rules`.

## Skill notes

- **Vocabulary:** `leo-shared-core-repo-concepts` (every concept a skill may name, its `## Orchestrator` key, and the stop-ask-save protocol for an undefined key).
- **Language and schemas:** `leo-product-eng-typescript-rules`, `leo-product-eng-zod-schema-rules`.
- **Frontend:** `leo-product-eng-react-component-rules`, `leo-product-eng-frontend-api-layer`, `leo-ui-copy-storybook`, `leo-product-eng-app-routing-rules`, `leo-product-design-ux-rules`, `leo-product-eng-reviewer-frontend-load-speed` (eng-reviewer), `leo-product-qa-test-architecture-rules` (QA).
- **Backend:** `leo-product-eng-ddd-cqrs-backend`, `leo-product-eng-serverless-backend`.
- **Context and CI:** `leo-shared-core-agent-behavior-rules` (weigh per-session token cost; also scheduled, headless and cloud-run work), `leo-product-eng-ci-failure-fixer` (parallel CI diagnose-and-fix).
- **Git flow by repo roles:** `leo-product-eng-preflight-checks` (report-only checks before a ticket), `leo-product-operate-hotfix`, `leo-platform-backport` (merges the base into the integration branch); they read the base, integration and release branches and the tool keys from the repo's `## Orchestrator` section (concepts in `leo-shared-core-repo-concepts`).
- **Generalized:** `leo-platform-ship` (ship a PR end to end by repo roles), `leo-product-operate-prod-error-triage`, `leo-product-operate-nonprod-error-triage`, `leo-product-operate-triage-dependabot`, `leo-product-operate-analytics-tracking-audit`, `leo-product-pm-idea-to-prd`, `leo-product-pm-prd-to-tracker-work`, `leo-product-operate-write-support-articles`, `leo-product-qa-test-suite-audit`, `leo-platform-persisted-schema-migration` (also PR split and release sequencing), `leo-platform-sst-stage-ops` (CloudFormation export removal, secret fixes, full stage wipe); each reads its tools and paths from the repo's `## Orchestrator` keys.
- **New apps:** `leo-product-eng-satellite-app-handoff`.
- **Shell and environment:** `leo-shell-command-safety`.
- **Working style:** `leo-product-eng-coding-principles`, `leo-product-qa-debug-bug-fix-verification` (QA), `leo-shared-core-agent-behavior-rules`, `leo-dev-ex-monorepo-health-check` (dev-ex), `leo-shared-core-engineer-roles`.
- **Session:** `leo-check-learnings` (capture learnings; also triages the /insights report).
- **Feature work:** `leo-product-design-ui-prototype-design` (after `leo-product-pm-idea-to-prd`, before `leo-product-pm-prd-to-tracker-work`).
- **Orchestration and review:** `leo-tech-lead-orchestrator-playbook-steps` (long-form steps of the orchestrator agent), `leo-dev-ex-add-rule` (add a rule to a skill; also turns PR review comments into rules and applies them).
- **Test corpus and strategy:** `leo-product-qa-test-suite-audit` (QA; strategy, layer placement, corpus and import-time modes; also e2e spec drift after merges).
- **Setup:** `leo-install-prerequisites` (installs missing prerequisites).
- **Superpowers fallback:** `leo-platform-self-superpowers-stand-ins` (coverage map and stand-ins when `superpowers` is absent).
- **Coders:** `leo-product-eng-coder-spec-driven` (research, scope, test-first, verify and report rules shared by every coder agent).
- **Feature work:** `leo-product-design-ui-prototype-design` (after `leo-product-pm-idea-to-prd`, before `leo-product-pm-prd-to-tracker-work`).
- **Design references:** `leo-product-design-ui-prototype-design` carries the Mobbin and Refero reference search and the reference-first method in its references.
- **Wiki curation:** `plannix-curate-wiki` (propose and approve wiki updates from raw sources, user-invoked) reads the repo's `Wiki ...` keys.
- **Ported from `~/.claude`:** `leo-product-eng-extract-components` (extract, set up and audit a component library; long detail in references); the `leo-tech-lead-orchestrator-sync-personal` skill (in `leo-tech-lead`) layers a personal orchestrator on a repo's own one.
- **Typed skills and utilities:** `leo-handoff` (note for a teammate taking over), `leo-product-eng-pr-hygiene-gate` (pre-PR hygiene gate and PR body lint), `leo-platform-persisted-schema-migration` (platform; when a change must split into separate PRs), `leo-platform-sst-stage-ops` (missing or unbound secret), `leo-dev-ex-repo-declutter-cleanup` (dev-ex; delete landed branches and worktrees); the long steps live in each skill's `references/`.
- **Design motion and method:** `leo-product-design-ui-motion-rules` (animation decisions, easing, springs, gestures, performance, reduced motion).
- **Generalized from repo rules:** `leo-product-eng-reviewer-frontend-load-speed` (perceived speed), `leo-product-eng-react-component-rules` → `references/loading-states.md`, `leo-product-qa-test-architecture-rules` → `references/test-value.md`.
- **Stack skills from repo style guides:** `leo-product-eng-app-routing-rules` (code-based routes, layout guards, typed navigation, the link wrapper); the `Formatter settings` key is in `leo-shared-core-repo-concepts`.
- **Vendored third-party skills (with licences):** `find-skills` (vercel-labs/skills, MIT) is vendored as `leo-skill-discovery-installer`; the resume/cover-letter skills moved to the separate `leo-personal-life-plugin` repository.

## Skills by phase

The skill folders are flat (`skills/<name>/`); each skill's spec-driven development phase is listed here.

- **0-core:** `leo-handoff`, `leo-shell-command-safety`, `leo-superpowers-stand-ins`, `leo-write-team-messages`, `leo-shared-core-repo-concepts`, `leo-whats-next`
- **1-specify:** `leo-product-pm-idea-to-prd`, `leo-product-design-ui-prototype-design`, `leo-product-operate-write-support-articles`, `leo-product-design-ux-rules`
- **2-plan:** `leo-product-pm-create-tracker-issue`, `leo-product-eng-coding-principles`, `leo-product-pm-prd-to-tracker-work`, `leo-product-operate-prod-error-triage`, `leo-product-operate-nonprod-error-triage`, `leo-product-eng-preflight-checks`, `leo-platform-persisted-schema-migration` (platform)
- **3-implement:** `leo-product-eng-serverless-backend`, `leo-product-eng-coder-spec-driven`, `leo-product-eng-ddd-cqrs-backend`, `leo-product-design-ui-motion-rules`, `leo-product-eng-reviewer-frontend-load-speed`, `leo-product-eng-scaffold-backend-module`, `leo-product-eng-react-component-rules`, `leo-product-eng-frontend-api-layer`, `leo-product-eng-app-routing-rules`, `leo-ui-copy-storybook`, `leo-product-eng-typescript-rules`, `leo-product-eng-zod-schema-rules`
- **4-verify:** `leo-product-eng-reviewer-convention-audit` (eng-reviewer), `leo-product-qa-debug-bug-fix-verification` (QA), `leo-product-design-reviewer-critique-review` (design-reviewer), `leo-product-eng-pr-hygiene-gate`, `leo-product-qa-test-architecture-rules` (QA)
- **5-ship:** `leo-platform-git-flow-release` (platform), `leo-platform-backport` (platform), `leo-platform-retarget-branch` (platform); `leo-platform-ship`, `leo-platform-promote` (platform — release manager); `leo-product-qa-qa-sign-off` (QA — independent sign-off before ship)
- **6-maintain:** `leo-install-prerequisites`, `leo-curate-wiki`, `leo-product-operate-hotfix` (product-operate); `leo-product-eng-ci-failure-fixer`, `leo-platform-sst-stage-ops` (platform)
- **7-analysis:** `leo-product-eng-extract-components`, `leo-dev-ex-repo-declutter-cleanup` (dev-ex), `leo-dev-ex-monorepo-health-check` (dev-ex), `leo-product-qa-test-suite-audit`, `leo-product-operate-analytics-tracking-audit`
- **8-agent-improvement:** `leo-dev-ex-add-rule` (dev-ex), `leo-shared-core-agent-behavior-rules`, `leo-dev-ex-session-prompt-audit` (dev-ex), `leo-check-learnings`, `leo-dev-ex-find-enforcement-opportunities` (dev-ex)

## Deleted plugins

`leo-orchestrator-review`, `leo-orchestrator-plan` (replaced by `leo-tech-lead`), `leo-product-code`, `leo-product-ideate` and `leo-product-design-ui` are deleted; their skills moved to `leo-tech-lead`, `leo-product` and `leo-shared-core` per the mapping above. See `docs/raw_sources/plugin-reorganization-plan.md`.
