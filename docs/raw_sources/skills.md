# Skills and agents

Agents (preloaded skills per agent are in each plugin's `agents/` folder): `leo-ctpo` (`plugins/leo-ctpo/agents/leo-ctpo.md`, org-wide Tech Lead / EM orchestrator); `leo-pm`, `leo-pm-reviewer`, `leo-design`, `leo-design-reviewer`, `leo-eng`, `leo-eng-reviewer` (`plugins/leo-product/agents/` — product team; `leo-ctpo` dispatches each product role directly); `leo-platform` (`plugins/leo-platform/agents/leo-platform.md`, release manager / DevOps); `leo-dev-ex` and `leo-dev-ex-reviewer` (`plugins/leo-dev-ex/agents/`, DevEx and its reviewer sidecar); `leo-product-maintain` (`plugins/leo-prod-ops/agents/leo-product-maintain.md`).

## Skill → plugin → role mapping

| Skill | Plugin | Role |
|---|---|---|
| `leo-product-pm-idea-to-prd` | leo-product | leo-pm |
| `leo-product-pm-init-product-context` | leo-product | leo-pm |
| `leo-product-pm-prd-to-tracker-work` | leo-product | leo-pm |
| `leo-product-pm-create-tracker-issue` | leo-product | leo-pm |
| `leo-product-pm-reviewer` | leo-product | leo-pm |
| `leo-product-pm-email-practices` | leo-product | leo-design |
| `leo-product-eng-auth` | leo-product | leo-eng |
| `leo-product-eng-email` | leo-product | leo-eng |
| `leo-product-pm-plg` | leo-product | leo-pm |
| `leo-product-design-canvas-spec` | leo-product | leo-design |
| `leo-product-design-ui-motion-rules` | leo-product | leo-design |
| `leo-product-design-ui-prototype-design` | leo-product | leo-design |
| `leo-visual-foundations-rules` | leo-visual | library (visual foundations) |
| `leo-visual-color-rules` | leo-visual | library (visual foundations) |
| `leo-visual-typography-rules` | leo-visual | library (visual foundations) |
| `leo-visual-web-design-rules` | leo-visual | library (web design) |
| `leo-visual-slide-design-rules` | leo-visual | library (slide design) |
| `leo-visual-reviewer-critique-review` | leo-visual | library (visual review) |
| `leo-visual-init-design-context` | leo-visual | library (DESIGN.md init) |
| `leo-init-product` (alias command) | leo-admin | leo-pm |
| `leo-init-design` (alias command) | leo-admin | library (DESIGN.md init) |
| `leo-product-design-user-journey-flow-design` | leo-product | leo-design |
| `leo-product-design-ux-rules` | leo-product | leo-design |
| `leo-product-design-reviewer-critique-review` | leo-product | leo-design-reviewer |
| `leo-product-eng-coder-spec-driven` | leo-product | leo-eng |
| `leo-product-eng-ddd-cqrs-backend` | leo-product | leo-eng |
| `leo-product-eng-serverless-backend` | leo-product | leo-eng |
| `leo-product-eng-frontend-api-layer` | leo-product | leo-eng |
| `leo-product-eng-react-component-rules` | leo-product | leo-eng |
| `leo-product-eng-frontend-craft-rules` | leo-product | leo-eng |
| `leo-product-eng-app-routing-rules` | leo-product | leo-eng |
| `leo-product-eng-typescript-rules` | leo-product | leo-eng |
| `leo-product-eng-zod-schema-rules` | leo-product | leo-eng |
| `leo-product-eng-coding-principles` | leo-product | leo-eng |
| `leo-product-eng-scaffold-backend-module` | leo-product | leo-eng |
| `leo-product-eng-extract-components` | leo-product | leo-eng |
| `leo-platform-satellite-app-linking` | leo-product | leo-eng |
| `leo-qa-ci-failure-fixer` | leo-product | leo-eng |
| `leo-platform-preflight-checks` | leo-product | leo-eng |
| `leo-platform-pr-hygiene-gate` | leo-product | leo-eng |
| `leo-product-eng-reviewer-convention-audit` | leo-product | leo-eng-reviewer |
| `leo-product-eng-reviewer-frontend-load-speed` | leo-product | leo-eng-reviewer |
| `leo-qa-debug-bug-fix-verification` | leo-qa | QA |
| `leo-qa-test-architecture-rules` | leo-qa | QA |
| `leo-qa-test-suite-audit` | leo-qa | QA |
| `leo-qa-sign-off` | leo-qa | QA |
| `leo-qa-pre-launch-sweep` | leo-qa | QA |
| `leo-qa-journey-walk` | leo-qa | QA |
| `leo-product-eng-security-rules` | leo-product | leo-eng |
| `leo-security-pre-launch-sweep` | leo-security | Security |
| `leo-security-sign-off` | leo-security | Security |
| `leo-dev-ex-analytics-tracking-audit` | leo-dev-ex | DevEx |
| `leo-platform-hotfix` | leo-prod-ops | Product Ops |
| `leo-prod-ops-nonprod-error-triage` | leo-prod-ops | Product Ops |
| `leo-prod-ops-prod-error-triage` | leo-prod-ops | Product Ops |
| `leo-prod-ops-triage-dependabot` | leo-prod-ops | Product Ops |
| `leo-prod-ops-triage-inbox` | leo-prod-ops | Product Ops |
| `leo-prod-ops-triage-pr-comments` | leo-prod-ops | Product Ops |
| `leo-prod-ops-write-support-articles` | leo-prod-ops | Product Ops |
| `leo-platform-ship` | leo-platform | platform |
| `leo-admin-preferences` | leo-admin | Personal |
| `leo-admin-dependencies` | leo-admin | Dependencies |
| `leo-ctpo-dependencies` | leo-ctpo | Dependencies |
| `leo-shared-dependencies` | leo-shared | Dependencies |
| `leo-comms-dependencies` | leo-comms | Dependencies |
| `leo-comms-handoff` | leo-comms | Communication |
| `leo-comms-write-team-messages` | leo-comms | Communication |
| `leo-comms-create-slides-artifact` | leo-comms | Communication |
| `leo-dev-ex-dependencies` | leo-dev-ex | Dependencies |
| `leo-adapters-dependencies` | leo-adapters | Adapters |
| `leo-adapters-tracker` | leo-adapters | Adapters |
| `leo-adapters-support-inbox` | leo-adapters | Adapters |
| `leo-adapters-error-monitor` | leo-adapters | Adapters |
| `leo-adapters-linear` | leo-adapters | Adapters |
| `leo-adapters-intercom` | leo-adapters | Adapters |
| `leo-adapters-sentry` | leo-adapters | Adapters |
| `leo-adapters-launchdarkly` | leo-adapters | Adapters |
| `leo-adapters-context7` | leo-adapters | Adapters |
| `leo-adapters-slack` | leo-adapters | Adapters |
| `leo-adapters-airtable` | leo-adapters | Adapters |
| `leo-librarian-dependencies` | leo-librarian | Dependencies |
| `leo-platform-dependencies` | leo-platform | Dependencies |
| `leo-prod-ops-dependencies` | leo-prod-ops | Dependencies |
| `leo-product-dependencies` | leo-product | Dependencies |
| `leo-qa-dependencies` | leo-qa | Dependencies |
| `leo-security-dependencies` | leo-security | Dependencies |
| `leo-shared-dependencies` | leo-shared | Dependencies |
| `leo-registry-dependencies` | leo-registry | Dependencies |
| `leo-registry` | leo-registry | Registry |
| `leo-shared-impersonate-role` | leo-shared | Soft skills |
| `leo-platform-merge-gate` | leo-platform | platform |
| `leo-platform-promote` | leo-platform | platform |
| `leo-platform-git-flow-release` | leo-platform | platform |
| `leo-platform-backport` | leo-platform | platform |
| `leo-platform-retarget-branch` | leo-platform | platform |
| `leo-platform-persisted-schema-migration` | leo-platform | platform |
| `leo-platform-sst-stage-ops` | leo-platform | platform |
| `leo-dev-ex-add-skills-to-organization` | leo-dev-ex | DevEx |
| `leo-dev-ex-cut-text` | leo-dev-ex | DevEx |
| `leo-add-skills-to-organization` (alias command) | leo-admin | DevEx |
| `leo-add-rule` (alias command) | leo-admin | DevEx |
| `leo-dev-ex-find-enforcement-opportunities` | leo-dev-ex | DevEx |
| `leo-dev-ex-monorepo-health-check` | leo-dev-ex | DevEx |
| `leo-dev-ex-repo-declutter-cleanup` | leo-dev-ex | DevEx |
| `leo-dev-ex-session-prompt-audit` | leo-dev-ex | DevEx |
| `leo-shared-routing` | leo-shared | Soft skills |
| `leo-ctpo-manager-onboard` | leo-ctpo | Soft skills |
| `leo-shared-agent-behavior-rules` | leo-shared | Soft skills |
| `leo-shared-engineer-roles` | leo-shared | Soft skills |
| `leo-registry-repo-concepts` | leo-registry | Registry |
| `leo-shared-superpowers-stand-ins` | leo-shared | Soft skills |
| `leo-shared-dev-servers` | leo-shared | Soft skills |
| `leo-shared-feature-map` | leo-shared | Soft skills |
| `leo-dev-ex-skill-policy-exec-refactor` | leo-dev-ex | DevEx (meta) |
| `leo-dev-ex-command-to-skill-alias` | leo-dev-ex | DevEx (meta) |
| `leo-librarian-curate-wiki` | leo-librarian | Librarian (wiki curation) |
| `leo-ctpo-assign-issue` | leo-ctpo | Tech Lead / EM |
| `leo-librarian-docs-governance` | leo-librarian | Librarian (docs governance) |
| `leo-copywriter-copy-builder` | leo-copywriter | Personal copy |
| `leo-copywriter-copy-reviewer` | leo-copywriter | Personal copy |

Every command in `plugins/leo-admin/commands/` is a thin alias of a skill. `leo-triage-sentry-nonprod` and `leo-triage-sentry-prod` alias `leo-prod-ops-nonprod-error-triage` and `leo-prod-ops-prod-error-triage`, `leo-add-skills-to-organization` and `leo-add-rule` alias `leo-dev-ex-add-skills-to-organization` (the latter its add-one-rule mode). `leo-init-product` and `leo-init-design` alias `leo-product-pm-init-product-context` and `leo-visual-init-design-context`. `leo-triage-inbox` and `leo-triage-pr-comments` alias `leo-prod-ops-triage-inbox` and `leo-prod-ops-triage-pr-comments`. Commands that share their skill's name: `leo-curate-wiki`, `leo-hotfix`, `leo-ship`, `leo-promote`, `leo-backport`, `leo-retarget-branch`, `leo-create-tracker-issue`, `leo-extract-components`, `leo-scaffold-backend-module`, `leo-session-prompt-audit`, `leo-triage-dependabot`, `leo-find-enforcement-opportunities`.

## Skill notes

- **Vocabulary:** `leo-registry-repo-concepts` (every concept a skill may name, its vocabulary key, and the stop-ask-save protocol for an undefined key).
- **Language and schemas:** `leo-product-eng-typescript-rules`, `leo-product-eng-zod-schema-rules`.
- **Frontend:** `leo-product-eng-react-component-rules`, `leo-product-eng-frontend-api-layer`, `leo-product-eng-storybook-rules`, `leo-product-design-ui-copy-rules`, `leo-product-eng-app-routing-rules`, `leo-product-design-ux-rules`, `leo-product-eng-reviewer-frontend-load-speed` (leo-eng-reviewer), `leo-qa-test-architecture-rules` (QA).
- **Backend:** `leo-product-eng-ddd-cqrs-backend`, `leo-product-eng-serverless-backend`.
- **Context and CI:** `leo-shared-agent-behavior-rules` (weigh per-session token cost; also scheduled, headless and cloud-run work), `leo-qa-ci-failure-fixer` (parallel CI diagnose-and-fix).
- **Git flow by repo roles:** `leo-platform-preflight-checks` (report-only checks before a ticket), `leo-platform-hotfix`, `leo-platform-backport` (merges the base into the integration branch); they read the base, integration and release branches and the tool keys from the repo's vocabulary (concepts in `leo-registry-repo-concepts`).
- **Generalized:** `leo-platform-ship` (ship a PR end to end by repo roles), `leo-prod-ops-prod-error-triage`, `leo-prod-ops-nonprod-error-triage`, `leo-prod-ops-triage-dependabot`, `leo-dev-ex-analytics-tracking-audit`, `leo-product-pm-idea-to-prd`, `leo-product-pm-prd-to-tracker-work`, `leo-prod-ops-write-support-articles`, `leo-qa-test-suite-audit`, `leo-platform-persisted-schema-migration` (also PR split and release sequencing), `leo-platform-sst-stage-ops` (CloudFormation export removal, secret fixes, full stage wipe); each reads its tools and paths from the repo's vocabulary keys.
- **New apps:** `leo-platform-satellite-app-linking`.
- **Shell and environment:** `plugins/leo-guardians/hooks/guards/` (`leo-guard-prod-curl-pkill.sh`, `leo-guard-aws-stripe-destructive.sh`, `leo-guard-lockfiles.sh`, `leo-guard-worktree-rm.sh`, `leo-guard-test-invocation.sh`).
- **Working style:** `leo-product-eng-coding-principles`, `leo-qa-debug-bug-fix-verification` (QA), `leo-shared-agent-behavior-rules`, `leo-dev-ex-monorepo-health-check` (dev-ex), `leo-shared-engineer-roles`.
- **Session:** capture learnings (see `leo-shared-agent-behavior-rules` for session reflection).
- **Feature work:** `leo-product-design-ui-prototype-design` (after `leo-product-pm-idea-to-prd`, before `leo-product-pm-prd-to-tracker-work`).
- **Orchestration and review:** `leo-shared-routing` (long-form steps of the orchestrator agent), `leo-dev-ex-add-skills-to-organization` (the knowledge-entry skill: place skills, fold corpora, extract external packages, add one rule).
- **Test corpus and strategy:** `leo-qa-test-suite-audit` (QA; strategy, layer placement, corpus and import-time modes; also e2e spec drift after merges).
- **Setup:** `scripts/setup/leo-setup.py` (vocabulary keys, prerequisites and plugins; a tool, not a plugin skill).
- **Superpowers fallback:** `leo-shared-superpowers-stand-ins` (coverage map and stand-ins when `superpowers` is absent).
- **Coders:** `leo-product-eng-coder-spec-driven` (research, scope, test-first, verify and report rules shared by every coder agent).
- **Craft rules (vendored from the emil-* skills, Emil Kowalski's design-engineering practice):** `leo-product-eng-frontend-craft-rules` (performance, forms, touch and keyboard, mobile-web, AI-code cleanup, UI review standards), `leo-visual-foundations-rules` (hierarchy, spacing, states, surfaces, polish), `leo-visual-color-rules`, `leo-visual-typography-rules`, `leo-qa-pre-launch-sweep` (QA). Merged into existing skills as references: component API into `leo-product-eng-react-component-rules`, animation guide into `leo-product-design-ui-motion-rules`, unslop-writing into `leo-product-design-ui-copy-rules`, live variant picker into `leo-product-design-ui-prototype-design`, unslop-design into `leo-product-design-reviewer-critique-review`.
- **Design references:** `leo-product-design-ui-prototype-design` carries the Mobbin and Refero reference search and the reference-first method in its references.
- **Wiki curation:** `leo-librarian-curate-wiki` (propose and approve wiki updates from raw sources, user-invoked) reads the repo's `Wiki ...` keys via its alias command `leo-curate-wiki`; governed by `leo-librarian-docs-governance` which enforces that all docs live in `docs/raw_sources/` first.
- **Ported from `~/.claude`:** `leo-product-eng-extract-components` (extract, set up and audit a component library; long detail in references); the `leo-ctpo-manager-onboard` skill (in `leo-shared`) layers a personal orchestrator on a repo's own one.
- **Typed skills and utilities:** `leo-comms-handoff` (note for a teammate taking over), `leo-platform-pr-hygiene-gate` (pre-PR hygiene gate and PR body lint), `leo-platform-persisted-schema-migration` (platform; when a change must split into separate PRs), `leo-platform-sst-stage-ops` (missing or unbound secret), `leo-dev-ex-repo-declutter-cleanup` (dev-ex; delete landed branches and worktrees); the long steps live in each skill's `references/`.
- **Design motion and method:** `leo-product-design-ui-motion-rules` (animation decisions, easing, springs, gestures, performance, reduced motion).
- **Generalized from repo rules:** `leo-product-eng-reviewer-frontend-load-speed` (perceived speed), `leo-product-eng-react-component-rules` → `references/loading-states.md`, `leo-qa-test-architecture-rules` → `references/test-value.md`.
- **Stack skills from repo style guides:** `leo-product-eng-app-routing-rules` (code-based routes, layout guards, typed navigation, the link wrapper); the `Formatter settings` key is in `leo-registry-repo-concepts`.
- **Personal copy:** `leo-copywriter-copy-builder` (drafts personal-site copy and work notes from a brief and claim ledger; only ledger claims may appear) and `leo-copywriter-copy-reviewer` (hard copy review; one engine, one reference per content type). Builder/reviewer split: the reviewer runs in a fresh context, max two rounds. The `leo-copywriter` plugin is housed in this repo for now and is intended to move to its own repository later.
- **Moved out:** the resume/cover-letter skills live in the separate `leo-personal-life-plugin` repository.

## Skills by phase

The skill folders are flat (`skills/<name>/`); each skill's spec-driven development phase is listed here.

- **0-core:** `leo-comms-create-slides-artifact`, `leo-comms-handoff`, `leo-shared-superpowers-stand-ins`, `leo-comms-write-team-messages`, `leo-registry-repo-concepts`, `leo-shared-whats-next`
- **1-specify:** `leo-product-pm-idea-to-prd`, `leo-product-design-ui-prototype-design`, `leo-prod-ops-write-support-articles`, `leo-product-design-ux-rules`
- **2-plan:** `leo-product-pm-create-tracker-issue`, `leo-product-eng-coding-principles`, `leo-product-pm-prd-to-tracker-work`, `leo-prod-ops-prod-error-triage`, `leo-prod-ops-nonprod-error-triage`, `leo-platform-preflight-checks`, `leo-platform-persisted-schema-migration` (platform)
- **3-implement:** `leo-product-eng-serverless-backend`, `leo-product-eng-coder-spec-driven`, `leo-product-eng-ddd-cqrs-backend`, `leo-product-design-ui-motion-rules`, `leo-product-eng-reviewer-frontend-load-speed`, `leo-product-eng-scaffold-backend-module`, `leo-product-eng-react-component-rules`, `leo-product-eng-frontend-api-layer`, `leo-product-eng-app-routing-rules`, `leo-product-eng-storybook-rules`, `leo-product-eng-typescript-rules`, `leo-product-eng-zod-schema-rules`
- **4-verify:** `leo-product-eng-reviewer-convention-audit` (leo-eng-reviewer), `leo-qa-debug-bug-fix-verification` (QA), `leo-product-design-reviewer-critique-review` (leo-design-reviewer), `leo-platform-pr-hygiene-gate`, `leo-qa-test-architecture-rules` (QA) `leo-qa-pre-launch-sweep` (QA; whole-app ship check before a launch), `leo-product-eng-frontend-craft-rules` (leo-eng-reviewer; UI diff standards).
- **5-ship:** `leo-platform-git-flow-release` (platform), `leo-platform-backport` (platform), `leo-platform-retarget-branch` (platform); `leo-platform-ship`, `leo-platform-promote` (platform — release manager); `leo-qa-sign-off` (QA — independent sign-off before ship)
- **6-maintain:** `leo-librarian-curate-wiki`, `leo-platform-hotfix` (prod-ops); `leo-qa-ci-failure-fixer`, `leo-platform-sst-stage-ops` (platform)
- **7-analysis:** `leo-product-eng-extract-components`, `leo-dev-ex-repo-declutter-cleanup` (dev-ex), `leo-dev-ex-monorepo-health-check` (dev-ex), `leo-qa-test-suite-audit`, `leo-dev-ex-analytics-tracking-audit`, `leo-librarian-docs-governance` (librarian)
- **8-agent-improvement:** `leo-dev-ex-add-skills-to-organization` (dev-ex), `leo-shared-agent-behavior-rules`, `leo-dev-ex-session-prompt-audit` (dev-ex), `leo-dev-ex-find-enforcement-opportunities` (dev-ex)

## Deleted plugins

`leo-orchestrator-review`, `leo-orchestrator-plan` (replaced by `leo-ctpo`), `leo-product-code`, `leo-product-ideate` and `leo-product-design-ui` are deleted; their skills moved to `leo-ctpo`, `leo-product` and `leo-shared` per the mapping above. See `docs/raw_sources/plugin-reorganization-plan.md`.
