---
name: leo-constitution-dependencies
description: Use when you meet "the `<alias>` dependency" in the leo-constitution plugin and need the module and skill or agent it stands for, what to do when it is not installed, or when adding a dependency to this plugin.
---

# leo-constitution dependencies

This plugin refers only to itself. Where it needs another module, its skills and agents say "the `<alias>` dependency", and this skill is the single entry point that defines each alias. The composition of all modules is in `leo-composition-root`.

## Dependencies
| Alias | Module | Resolves to | Need |
|---|---|---|---|
| `app-navigation` | `leo-product` | skill `leo-product-eng-app-routing-rules` | optional |
| `backend-architecture` | `leo-product` | skill `leo-product-eng-ddd-cqrs-backend` | optional |
| `backend-scaffolding` | `leo-product` | skill `leo-product-eng-scaffold-backend-module` | optional |
| `branch-workflow` | `leo-platform` | skill `leo-platform-git-flow-release` | optional |
| `bug-diagnosis` | `leo-qa` | skill `leo-qa-debug-bug-fix-verification` | optional |
| `change-propagation` | `leo-platform` | skill `leo-platform-backport` | optional |
| `code-reviewer` | `leo-product` | agent `leo-eng-reviewer` | optional |
| `codebase-map` | `leo-soft-skills` | skill `leo-soft-skills-feature-map` | optional |
| `coder` | `leo-product` | agent `leo-eng` | optional |
| `convention-review` | `leo-product` | skill `leo-product-eng-reviewer-convention-audit` | optional |
| `data-migration` | `leo-platform` | skill `leo-platform-persisted-schema-migration` | optional |
| `design-critique` | `leo-product` | skill `leo-product-design-reviewer-critique-review` | optional |
| `design-reviewer` | `leo-product` | agent `leo-design-reviewer` | optional |
| `developer-experience` | `leo-dev-ex` | agent `leo-dev-ex` | optional |
| `developer-experience-reviewer` | `leo-dev-ex` | agent `leo-dev-ex-reviewer` | optional |
| `docs-policy` | `leo-librarian` | skill `leo-librarian-docs-governance` | optional |
| `environment-operations` | `leo-platform` | skill `leo-platform-sst-stage-ops` | optional |
| `general-coding` | `leo-product` | skill `leo-product-eng-coding-principles` | optional |
| `issue-creation` | `leo-product` | skill `leo-product-pm-create-tracker-issue` | optional |
| `load-speed-review` | `leo-product` | skill `leo-product-eng-reviewer-frontend-load-speed` | optional |
| `local-servers` | `leo-soft-skills` | skill `leo-soft-skills-dev-servers` | optional |
| `maintainer` | `leo-prodops` | agent `leo-product-maintain` | optional |
| `management-practice` | `leo-soft-skills` | skill `leo-soft-skills-manager-playbook` | optional |
| `pipeline-repair` | `leo-qa` | skill `leo-qa-ci-failure-fixer` | optional |
| `platform-operator` | `leo-platform` | agent `leo-platform` | optional |
| `pr-readiness` | `leo-platform` | skill `leo-platform-pr-hygiene-gate` | optional |
| `pre-work-checks` | `leo-platform` | skill `leo-platform-preflight-checks` | optional |
| `product-hub` | `leo-product` | agent `leo-head-of-product` | optional |
| `product-manager` | `leo-product` | agent `leo-pm` | optional |
| `production-error-handling` | `leo-prodops` | skill `leo-prodops-prod-error-triage` | optional |
| `promotion` | `leo-platform` | skill `leo-platform-promote` | optional |
| `prototyping` | `leo-product` | skill `leo-product-design-ui-prototype-design` | optional |
| `quality-assurance` | `leo-qa` | agent `leo-qa` | optional |
| `repo-cleanup` | `leo-dev-ex` | skill `leo-dev-ex-repo-declutter-cleanup` | optional |
| `requirements-drafting` | `leo-product` | skill `leo-product-pm-idea-to-prd` | optional |
| `rule-authoring` | `leo-dev-ex` | skill `leo-dev-ex-add-rule` | optional |
| `rule-consolidation` | `leo-dev-ex` | skill `leo-dev-ex-fold-corpus-rules` | optional |
| `security-assurance` | `leo-security` | agent `leo-security` | optional |
| `serverless-hosting` | `leo-product` | skill `leo-product-eng-serverless-backend` | optional |
| `shipping` | `leo-platform` | skill `leo-platform-ship` | optional |
| `skill-onboarding` | `leo-dev-ex` | skill `leo-dev-ex-add-skill-to-organization` | optional |
| `spec-driven-coding` | `leo-product` | skill `leo-product-eng-coder-spec-driven` | optional |
| `staging-error-handling` | `leo-prodops` | skill `leo-prodops-nonprod-error-triage` | optional |
| `support-content` | `leo-prodops` | skill `leo-prodops-write-support-articles` | optional |
| `team-messaging` | `leo-soft-skills` | skill `leo-soft-skills-write-team-messages` | optional |
| `tech-lead` | `leo-ctpo` | agent `leo-ctpo` | optional |
| `test-strategy` | `leo-qa` | skill `leo-qa-test-architecture-rules` | optional |
| `test-suite-review` | `leo-qa` | skill `leo-qa-test-suite-audit` | optional |
| `text-trimming` | `leo-dev-ex` | skill `leo-dev-ex-cut-text` | optional |
| `tracking-audit` | `leo-dev-ex` | skill `leo-dev-ex-analytics-tracking-audit` | optional |
| `ui-components` | `leo-product` | skill `leo-product-eng-react-component-rules` | optional |
| `urgent-fix` | `leo-prodops` | skill `leo-prodops-hotfix` | optional |
| `work-planning` | `leo-product` | skill `leo-product-pm-prd-to-tracker-work` | optional |
| `workspace-health` | `leo-dev-ex` | skill `leo-dev-ex-monorepo-health-check` | optional |

## When a dependency is not installed
Optional: say which dependency is missing, skip the step that needs it, and continue. Required: stop the work, report it and ask.

## Keeping this current
Add the alias here first, then use it in text. Remove a row when the last use goes. Do not name another plugin, skill or agent anywhere else in this plugin.
