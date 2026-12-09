---
name: leo-dev-ex-dependencies
description: Use when you meet "the `<alias>` dependency" in the leo-dev-ex plugin and need the module and skill or agent it stands for, what to do when it is not installed, or when adding a dependency to this plugin.
---

# leo-dev-ex dependencies

This plugin refers only to itself. Where it needs another module, its skills and agents say "the `<alias>` dependency", and this skill is the single entry point that defines each alias. The composition of all modules is in `leo-composition-root`.

## Dependencies
| Alias | Module | Resolves to | Need |
|---|---|---|---|
| `backport` | `leo-platform` | skill `leo-platform-backport` | optional |
| `ci-failure-fixer` | `leo-qa` | skill `leo-qa-ci-failure-fixer` | optional |
| `dev-servers` | `leo-soft-skills` | skill `leo-soft-skills-dev-servers` | optional |
| `eng-coder-spec-driven` | `leo-product` | skill `leo-product-eng-coder-spec-driven` | optional |
| `eng-extract-components` | `leo-product` | skill `leo-product-eng-extract-components` | optional |
| `eng-reviewer` | `leo-product` | agent `leo-eng-reviewer` | optional |
| `eng-scaffold-backend-module` | `leo-product` | skill `leo-product-eng-scaffold-backend-module` | optional |
| `eng-typescript-rules` | `leo-product` | skill `leo-product-eng-typescript-rules` | optional |
| `git-flow-release` | `leo-platform` | skill `leo-platform-git-flow-release` | optional |
| `hotfix` | `leo-prodops` | skill `leo-prodops-hotfix` | optional |
| `manager-onboard` | `leo-soft-skills` | skill `leo-soft-skills-manager-onboard` | optional |
| `manager-playbook` | `leo-soft-skills` | skill `leo-soft-skills-manager-playbook` | optional |
| `platform` | `leo-platform` | agent `leo-platform` | optional |
| `platform-retarget-branch` | `leo-platform` | skill `leo-platform-retarget-branch` | optional |
| `pm-create-tracker-issue` | `leo-product` | skill `leo-product-pm-create-tracker-issue` | optional |
| `pr-hygiene-gate` | `leo-platform` | skill `leo-platform-pr-hygiene-gate` | optional |
| `preflight-checks` | `leo-platform` | skill `leo-platform-preflight-checks` | optional |
| `promote` | `leo-platform` | skill `leo-platform-promote` | optional |
| `repo-concepts` | `leo-constitution` | skill `leo-constitution-repo-concepts` | required |
| `ship` | `leo-platform` | skill `leo-platform-ship` | optional |
| `test-architecture-rules` | `leo-qa` | skill `leo-qa-test-architecture-rules` | optional |
| `triage-dependabot` | `leo-prodops` | skill `leo-prodops-triage-dependabot` | optional |

## When a dependency is not installed
Optional: say which dependency is missing, skip the step that needs it, and continue. Required: stop the work, report it and ask.

## Keeping this current
Add the alias here first, then use it in text. Remove a row when the last use goes. Do not name another plugin, skill or agent anywhere else in this plugin.
