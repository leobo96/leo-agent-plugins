---
name: leo-constitution-dependencies
description: Use when you meet "the `<alias>` dependency" in the leo-constitution plugin and need the module and skill or agent it stands for, what to do when it is not installed, or when adding a dependency to this plugin.
---

# leo-constitution dependencies

This plugin refers only to itself. Where it needs another module, its skills and agents say "the `<alias>` dependency", and this skill is the single entry point that defines each alias. The composition of all modules is in `leo-composition-root`.

## Dependencies
| Alias | Module | Resolves to | Need |
|---|---|---|---|
| `add-skill-to-organization` | `leo-dev-ex` | skill `leo-dev-ex-add-skill-to-organization` | optional |
| `analytics-tracking-audit` | `leo-dev-ex` | skill `leo-dev-ex-analytics-tracking-audit` | optional |
| `backport` | `leo-platform` | skill `leo-platform-backport` | optional |
| `ci-failure-fixer` | `leo-qa` | skill `leo-qa-ci-failure-fixer` | optional |
| `ctpo` | `leo-ctpo` | agent `leo-ctpo` | optional |
| `cut-text` | `leo-dev-ex` | skill `leo-dev-ex-cut-text` | optional |
| `debug-bug-fix-verification` | `leo-qa` | skill `leo-qa-debug-bug-fix-verification` | optional |
| `design-reviewer` | `leo-product` | agent `leo-design-reviewer` | optional |
| `design-reviewer-critique-review` | `leo-product` | skill `leo-product-design-reviewer-critique-review` | optional |
| `design-ui-prototype-design` | `leo-product` | skill `leo-product-design-ui-prototype-design` | optional |
| `dev-ex` | `leo-dev-ex` | agent `leo-dev-ex` | optional |
| `dev-ex-add-rule` | `leo-dev-ex` | skill `leo-dev-ex-add-rule` | optional |
| `dev-servers` | `leo-soft-skills` | skill `leo-soft-skills-dev-servers` | optional |
| `docs-governance` | `leo-librarian` | skill `leo-librarian-docs-governance` | optional |
| `eng` | `leo-product` | agent `leo-eng` | optional |
| `eng-app-routing-rules` | `leo-product` | skill `leo-product-eng-app-routing-rules` | optional |
| `eng-coder-spec-driven` | `leo-product` | skill `leo-product-eng-coder-spec-driven` | optional |
| `eng-coding-principles` | `leo-product` | skill `leo-product-eng-coding-principles` | optional |
| `eng-ddd-cqrs-backend` | `leo-product` | skill `leo-product-eng-ddd-cqrs-backend` | optional |
| `eng-react-component-rules` | `leo-product` | skill `leo-product-eng-react-component-rules` | optional |
| `eng-reviewer` | `leo-product` | agent `leo-eng-reviewer` | optional |
| `eng-reviewer-convention-audit` | `leo-product` | skill `leo-product-eng-reviewer-convention-audit` | optional |
| `eng-reviewer-frontend-load-speed` | `leo-product` | skill `leo-product-eng-reviewer-frontend-load-speed` | optional |
| `eng-scaffold-backend-module` | `leo-product` | skill `leo-product-eng-scaffold-backend-module` | optional |
| `eng-serverless-backend` | `leo-product` | skill `leo-product-eng-serverless-backend` | optional |
| `feature-map` | `leo-soft-skills` | skill `leo-soft-skills-feature-map` | optional |
| `fold-corpus-rules` | `leo-dev-ex` | skill `leo-dev-ex-fold-corpus-rules` | optional |
| `git-flow-release` | `leo-platform` | skill `leo-platform-git-flow-release` | optional |
| `head-of-product` | `leo-product` | agent `leo-head-of-product` | optional |
| `hotfix` | `leo-prodops` | skill `leo-prodops-hotfix` | optional |
| `manager-playbook` | `leo-soft-skills` | skill `leo-soft-skills-manager-playbook` | optional |
| `monorepo-health-check` | `leo-dev-ex` | skill `leo-dev-ex-monorepo-health-check` | optional |
| `nonprod-error-triage` | `leo-prodops` | skill `leo-prodops-nonprod-error-triage` | optional |
| `persisted-schema-migration` | `leo-platform` | skill `leo-platform-persisted-schema-migration` | optional |
| `platform` | `leo-platform` | agent `leo-platform` | optional |
| `pm` | `leo-product` | agent `leo-pm` | optional |
| `pm-create-tracker-issue` | `leo-product` | skill `leo-product-pm-create-tracker-issue` | optional |
| `pm-idea-to-prd` | `leo-product` | skill `leo-product-pm-idea-to-prd` | optional |
| `pm-prd-to-tracker-work` | `leo-product` | skill `leo-product-pm-prd-to-tracker-work` | optional |
| `pr-hygiene-gate` | `leo-platform` | skill `leo-platform-pr-hygiene-gate` | optional |
| `preflight-checks` | `leo-platform` | skill `leo-platform-preflight-checks` | optional |
| `prod-error-triage` | `leo-prodops` | skill `leo-prodops-prod-error-triage` | optional |
| `product-maintain` | `leo-prodops` | agent `leo-product-maintain` | optional |
| `promote` | `leo-platform` | skill `leo-platform-promote` | optional |
| `qa` | `leo-qa` | agent `leo-qa` | optional |
| `repo-declutter-cleanup` | `leo-dev-ex` | skill `leo-dev-ex-repo-declutter-cleanup` | optional |
| `reviewer` | `leo-dev-ex` | agent `leo-dev-ex-reviewer` | optional |
| `security` | `leo-security` | agent `leo-security` | optional |
| `ship` | `leo-platform` | skill `leo-platform-ship` | optional |
| `sst-stage-ops` | `leo-platform` | skill `leo-platform-sst-stage-ops` | optional |
| `test-architecture-rules` | `leo-qa` | skill `leo-qa-test-architecture-rules` | optional |
| `test-suite-audit` | `leo-qa` | skill `leo-qa-test-suite-audit` | optional |
| `write-support-articles` | `leo-prodops` | skill `leo-prodops-write-support-articles` | optional |
| `write-team-messages` | `leo-soft-skills` | skill `leo-soft-skills-write-team-messages` | optional |

## When a dependency is not installed
Optional: say which dependency is missing, skip the step that needs it, and continue. Required: stop the work, report it and ask.

## Keeping this current
Add the alias here first, then use it in text. Remove a row when the last use goes. Do not name another plugin, skill or agent anywhere else in this plugin.
