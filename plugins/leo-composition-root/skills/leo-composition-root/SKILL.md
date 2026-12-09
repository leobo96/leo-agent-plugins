---
name: leo-composition-root
description: Use when a skill or agent refers to a role (product hub, coder, engineering reviewer, QA, platform, a stand-in skill) and you must know which agent, skill or plugin implements it here, or when changing how plugins compose.
---

# Composition root

Plugins are independent: none names another plugin, its paths or its scripts. They name a **role**. This skill is the one place that maps each role to the actual implementation, so a plugin can be swapped, added or removed by editing this table alone. A role with no row here is not installed: say so and continue without it.

## Agents (roles that take work)
The product hub's subordinates (PM, designer, design reviewer, coder, engineering reviewer) are reached only through the hub; DevEx's reviewer only through DevEx.
| Role | Implementation | Plugin |
|---|---|---|
| Product hub | agent `leo-head-of-product` | `leo-product` |
| PM | agent `leo-pm` | `leo-product` |
| Designer | agent `leo-design` | `leo-product` |
| Design reviewer | agent `leo-design-reviewer` | `leo-product` |
| Coder | agent `leo-eng` | `leo-product` |
| Engineering reviewer | agent `leo-eng-reviewer` | `leo-product` |
| QA (verification, sign-off gate) | agent `leo-qa` | `leo-qa` |
| Security (sweep, sign-off gate) | agent `leo-security` | `leo-security` |
| Product maintainer (error triage, Dependabot, support ops) | agent `leo-product-maintain` | `leo-prodops` |
| Platform and release manager (devops, ship, promote) | agent `leo-platform` | `leo-platform` |
| DevEx (agent capabilities, rules, codebase health) | agent `leo-dev-ex` | `leo-dev-ex` |
| DevEx reviewer (dev-ex output) | agent `leo-dev-ex-reviewer` | `leo-dev-ex` |
| Tech lead (sizing, routing, briefing) | agent `leo-ctpo` | `leo-ctpo` |

## Gates and skills (roles that give a verdict or a method)
| Role | Implementation | Plugin |
|---|---|---|
| QA sign-off gate | skill `leo-qa-sign-off` | `leo-qa` |
| Security sign-off gate | skill `leo-security-sign-off` | `leo-security` |
| Issue assignment | skill `leo-ctpo-assign-issue` | `leo-ctpo` |
| Management playbook (tiers, plan, route, brief, CI, git) | skill `leo-soft-skills-manager-playbook` | `leo-soft-skills` |
| Impersonating a role (impersonate vs spawn, loading its skills) | skill `leo-soft-skills-impersonate-role` | `leo-soft-skills` |
| Librarian (docs governance, wiki curation) | skills `leo-librarian-docs-governance` and `leo-librarian-curate-wiki`; no agent, so the lead impersonates the role | `leo-librarian` |
| Superpowers stand-ins | skill `leo-constitution-superpowers-stand-ins` | `leo-constitution` |
| Coder spec-driven (TDD, Red first) | skill `leo-product-eng-coder-spec-driven` | `leo-product` |
| Coding principles (plan Summary) | skill `leo-product-eng-coding-principles` | `leo-product` |
| Debug and verification | skill `leo-qa-debug-bug-fix-verification` | `leo-qa` |
| Test architecture (layers, e2e runs) | skill `leo-qa-test-architecture-rules` | `leo-qa` |
| Persisted schema migration (backfills, projections, schema) | skill `leo-platform-persisted-schema-migration` | `leo-platform` |
| CI failure fixer | skill `leo-qa-ci-failure-fixer` | `leo-qa` |
| Design critique | skill `leo-product-design-reviewer-critique-review` | `leo-product` |
| Git-flow release (worktrees, finishing a branch, umbrella sub-PRs) | skill `leo-platform-git-flow-release` | `leo-platform` |
| Error triage (prod) | skill `leo-prodops-prod-error-triage` | `leo-prodops` |

## Enforcement and always-loaded rules
| Concern | Implementation | Plugin |
|---|---|---|
| Destructive, long-running or background commands, env files, lockfiles, test invocation | guard hooks in `hooks/guards/` | `leo-guardians` |
| Always-loaded core rules | SessionStart hook injecting the rules `leo-constitution` defines | `leo-guardians` |

Skills state a rule in plain words and name no guard script: the guards enforce it where installed.

## Phrase index
Every role phrase that plugins use, resolved. A phrase here is the only thing a plugin says; the name in the second column is what to load or dispatch.

| Phrase used in plugins | Implementation | Plugin |
|---|---|---|
| the agent-behavior-rules skill | skill `leo-constitution-agent-behavior-rules` | `leo-constitution` |
| the engineer-roles skill | skill `leo-constitution-engineer-roles` | `leo-constitution` |
| the repo-concepts skill | skill `leo-constitution-repo-concepts` | `leo-constitution` |
| the superpowers stand-ins skill | skill `leo-constitution-superpowers-stand-ins` | `leo-constitution` |
| the tech lead | agent `leo-ctpo` | `leo-ctpo` |
| the issue-assignment skill | skill `leo-ctpo-assign-issue` | `leo-ctpo` |
| the DevEx agent | agent `leo-dev-ex` | `leo-dev-ex` |
| the rule-adding skill | skill `leo-dev-ex-add-rule` | `leo-dev-ex` |
| the add-skill-to-organization skill | skill `leo-dev-ex-add-skill-to-organization` | `leo-dev-ex` |
| the analytics-tracking-audit skill | skill `leo-dev-ex-analytics-tracking-audit` | `leo-dev-ex` |
| the command-to-skill-alias skill | skill `leo-dev-ex-command-to-skill-alias` | `leo-dev-ex` |
| the cut-text skill | skill `leo-dev-ex-cut-text` | `leo-dev-ex` |
| the enforcement-opportunities skill | skill `leo-dev-ex-find-enforcement-opportunities` | `leo-dev-ex` |
| the fold-corpus-rules skill | skill `leo-dev-ex-fold-corpus-rules` | `leo-dev-ex` |
| the monorepo-health-check skill | skill `leo-dev-ex-monorepo-health-check` | `leo-dev-ex` |
| the repo-declutter skill | skill `leo-dev-ex-repo-declutter-cleanup` | `leo-dev-ex` |
| the DevEx reviewer | agent `leo-dev-ex-reviewer` | `leo-dev-ex` |
| the session-prompt-audit skill | skill `leo-dev-ex-session-prompt-audit` | `leo-dev-ex` |
| the policy/exec refactor skill | skill `leo-dev-ex-skill-policy-exec-refactor` | `leo-dev-ex` |
| the curate-wiki skill | skill `leo-librarian-curate-wiki` | `leo-librarian` |
| the docs-governance skill | skill `leo-librarian-docs-governance` | `leo-librarian` |
| the personal-preferences skill | skill `leo-personal-preferences` | `leo-personal` |
| the platform manager | agent `leo-platform` | `leo-platform` |
| the back-port skill | skill `leo-platform-backport` | `leo-platform` |
| the git-flow release skill | skill `leo-platform-git-flow-release` | `leo-platform` |
| the merge-gate skill | skill `leo-platform-merge-gate` | `leo-platform` |
| the persisted-schema-migration skill | skill `leo-platform-persisted-schema-migration` | `leo-platform` |
| the PR hygiene gate skill | skill `leo-platform-pr-hygiene-gate` | `leo-platform` |
| the preflight-checks skill | skill `leo-platform-preflight-checks` | `leo-platform` |
| the promotion skill | skill `leo-platform-promote` | `leo-platform` |
| the branch-retargeting skill | skill `leo-platform-retarget-branch` | `leo-platform` |
| the satellite-app handoff skill | skill `leo-platform-satellite-app-handoff` | `leo-platform` |
| the ship skill | skill `leo-platform-ship` | `leo-platform` |
| the stage-ops skill | skill `leo-platform-sst-stage-ops` | `leo-platform` |
| the hotfix skill | skill `leo-prodops-hotfix` | `leo-prodops` |
| the non-prod error-triage skill | skill `leo-prodops-nonprod-error-triage` | `leo-prodops` |
| the prod error-triage skill | skill `leo-prodops-prod-error-triage` | `leo-prodops` |
| the Dependabot triage skill | skill `leo-prodops-triage-dependabot` | `leo-prodops` |
| the support-articles skill | skill `leo-prodops-write-support-articles` | `leo-prodops` |
| the product maintainer | agent `leo-product-maintain` | `leo-prodops` |
| the design reviewer | agent `leo-design-reviewer` | `leo-product` |
| the coder | agent `leo-eng` | `leo-product` |
| the engineering reviewer | agent `leo-eng-reviewer` | `leo-product` |
| the product hub | agent `leo-head-of-product` | `leo-product` |
| the PM | agent `leo-pm` | `leo-product` |
| the canvas-spec skill | skill `leo-product-design-canvas-spec` | `leo-product` |
| the color-rules skill | skill `leo-product-design-color-rules` | `leo-product` |
| the design-critique skill | skill `leo-product-design-reviewer-critique-review` | `leo-product` |
| the typography-rules skill | skill `leo-product-design-typography-rules` | `leo-product` |
| the UI-copy skill | skill `leo-product-design-ui-copy-rules` | `leo-product` |
| the UI-motion skill | skill `leo-product-design-ui-motion-rules` | `leo-product` |
| the UI-prototype skill | skill `leo-product-design-ui-prototype-design` | `leo-product` |
| the user-journey-flow skill | skill `leo-product-design-user-journey-flow-design` | `leo-product` |
| the UX-rules skill | skill `leo-product-design-ux-rules` | `leo-product` |
| the visual-foundations skill | skill `leo-product-design-visual-foundations-rules` | `leo-product` |
| the app-routing skill | skill `leo-product-eng-app-routing-rules` | `leo-product` |
| the better-auth skill | skill `leo-product-eng-better-auth` | `leo-product` |
| the coder spec-driven skill | skill `leo-product-eng-coder-spec-driven` | `leo-product` |
| the coding-principles skill | skill `leo-product-eng-coding-principles` | `leo-product` |
| the DDD/CQRS backend skill | skill `leo-product-eng-ddd-cqrs-backend` | `leo-product` |
| the email-engineering skill | skill `leo-product-eng-email` | `leo-product` |
| the extract-components skill | skill `leo-product-eng-extract-components` | `leo-product` |
| the frontend-API-layer skill | skill `leo-product-eng-frontend-api-layer` | `leo-product` |
| the frontend-craft skill | skill `leo-product-eng-frontend-craft-rules` | `leo-product` |
| the React-component-rules skill | skill `leo-product-eng-react-component-rules` | `leo-product` |
| the convention-audit skill | skill `leo-product-eng-reviewer-convention-audit` | `leo-product` |
| the frontend load-speed skill | skill `leo-product-eng-reviewer-frontend-load-speed` | `leo-product` |
| the backend-module scaffold skill | skill `leo-product-eng-scaffold-backend-module` | `leo-product` |
| the security-rules skill | skill `leo-product-eng-security-rules` | `leo-product` |
| the serverless-backend skill | skill `leo-product-eng-serverless-backend` | `leo-product` |
| the Storybook-rules skill | skill `leo-product-eng-storybook-rules` | `leo-product` |
| the TypeScript-rules skill | skill `leo-product-eng-typescript-rules` | `leo-product` |
| the Zod-schema skill | skill `leo-product-eng-zod-schema-rules` | `leo-product` |
| the create-tracker-issue skill | skill `leo-product-pm-create-tracker-issue` | `leo-product` |
| the email-practices skill | skill `leo-product-pm-email-practices` | `leo-product` |
| the idea-to-PRD skill | skill `leo-product-pm-idea-to-prd` | `leo-product` |
| the PLG skill | skill `leo-product-pm-plg` | `leo-product` |
| the PRD-to-tracker skill | skill `leo-product-pm-prd-to-tracker-work` | `leo-product` |
| the PM-reviewer skill | skill `leo-product-pm-reviewer` | `leo-product` |
| the PRD-review skill | skill `leo-product-pm-reviewer-prd-review` | `leo-product` |
| the QA agent | agent `leo-qa` | `leo-qa` |
| the CI failure fixer skill | skill `leo-qa-ci-failure-fixer` | `leo-qa` |
| the debug-and-verification skill | skill `leo-qa-debug-bug-fix-verification` | `leo-qa` |
| the journey-walk skill | skill `leo-qa-journey-walk` | `leo-qa` |
| the QA pre-launch sweep skill | skill `leo-qa-pre-launch-sweep` | `leo-qa` |
| the QA sign-off | skill `leo-qa-sign-off` | `leo-qa` |
| the test-architecture skill | skill `leo-qa-test-architecture-rules` | `leo-qa` |
| the test-suite-audit skill | skill `leo-qa-test-suite-audit` | `leo-qa` |
| the Security agent | agent `leo-security` | `leo-security` |
| the security pre-launch sweep skill | skill `leo-security-pre-launch-sweep` | `leo-security` |
| the security sign-off | skill `leo-security-sign-off` | `leo-security` |
| the slides-artifact skill | skill `leo-soft-skills-create-slides-artifact` | `leo-soft-skills` |
| the dev-servers skill | skill `leo-soft-skills-dev-servers` | `leo-soft-skills` |
| the feature-map skill | skill `leo-soft-skills-feature-map` | `leo-soft-skills` |
| the handoff skill | skill `leo-soft-skills-handoff` | `leo-soft-skills` |
| the impersonation skill | skill `leo-soft-skills-impersonate-role` | `leo-soft-skills` |
| the manager-onboard skill | skill `leo-soft-skills-manager-onboard` | `leo-soft-skills` |
| the management playbook skill | skill `leo-soft-skills-manager-playbook` | `leo-soft-skills` |
| the whats-next skill | skill `leo-soft-skills-whats-next` | `leo-soft-skills` |
| the team-messages skill | skill `leo-soft-skills-write-team-messages` | `leo-soft-skills` |

## Rules
- **Resolve a role here, never from memory.** An agent or skill named in a plugin's text is a role to look up, not a path to open.
- **A role with a row but a plugin that is not installed** is reported as not installed, and the step that needs it is skipped or asked.
- **Add or change an implementation here only.** When a plugin gains an agent or skill another plugin relies on, add its row; when one is renamed, change its row and nothing else.
