---
name: leo-dev-ex-dependencies
description: Use when you meet "the `<alias>` dependency" in the leo-dev-ex plugin and need the module and skill or agent it stands for, what to do when it is not installed, or when adding a dependency to this plugin.
---

# leo-dev-ex dependencies

This plugin refers only to itself. Where it needs another module, its skills and agents say "the `<alias>` dependency", and this skill is the single entry point that defines each alias. The composition of all modules is in `leo-composition-root`.

## Dependencies
| Alias | Module | Resolves to | Need |
|---|---|---|---|
| `backend-scaffolding` | `leo-product` | skill `leo-product-eng-scaffold-backend-module` | optional |
| `branch-retargeting` | `leo-platform` | skill `leo-platform-retarget-branch` | optional |
| `branch-workflow` | `leo-platform` | skill `leo-platform-git-flow-release` | optional |
| `change-propagation` | `leo-platform` | skill `leo-platform-backport` | optional |
| `code-reviewer` | `leo-product` | agent `leo-eng-reviewer` | optional |
| `component-extraction` | `leo-product` | skill `leo-product-eng-extract-components` | optional |
| `dependency-update-review` | `leo-prodops` | skill `leo-prodops-triage-dependabot` | optional |
| `issue-creation` | `leo-product` | skill `leo-product-pm-create-tracker-issue` | optional |
| `local-servers` | `leo-soft-skills` | skill `leo-soft-skills-dev-servers` | optional |
| `management-practice` | `leo-soft-skills` | skill `leo-soft-skills-manager-playbook` | optional |
| `manager-setup` | `leo-soft-skills` | skill `leo-soft-skills-manager-onboard` | optional |
| `pipeline-repair` | `leo-qa` | skill `leo-qa-ci-failure-fixer` | optional |
| `platform-operator` | `leo-platform` | agent `leo-platform` | optional |
| `pr-readiness` | `leo-platform` | skill `leo-platform-pr-hygiene-gate` | optional |
| `pre-work-checks` | `leo-platform` | skill `leo-platform-preflight-checks` | optional |
| `promotion` | `leo-platform` | skill `leo-platform-promote` | optional |
| `repo-vocabulary` | `leo-constitution` | skill `leo-constitution-repo-concepts` | required |
| `shipping` | `leo-platform` | skill `leo-platform-ship` | optional |
| `spec-driven-coding` | `leo-product` | skill `leo-product-eng-coder-spec-driven` | optional |
| `test-strategy` | `leo-qa` | skill `leo-qa-test-architecture-rules` | optional |
| `typed-language-rules` | `leo-product` | skill `leo-product-eng-typescript-rules` | optional |
| `urgent-fix` | `leo-prodops` | skill `leo-prodops-hotfix` | optional |

## When a dependency is not installed
Optional: say which dependency is missing, skip the step that needs it, and continue. Required: stop the work, report it and ask.

## Keeping this current
Add the alias here first, then use it in text. Remove a row when the last use goes. Do not name another plugin, skill or agent anywhere else in this plugin.
