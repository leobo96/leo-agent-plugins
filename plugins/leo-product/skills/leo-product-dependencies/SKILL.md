---
name: leo-product-dependencies
description: Use when you meet "the `<alias>` dependency" in the leo-product plugin and need the module and skill or agent it stands for, what to do when it is not installed, or when adding a dependency to this plugin.
---

# leo-product dependencies

This plugin refers only to itself. Where it needs another module, its skills and agents say "the `<alias>` dependency", and this skill is the single entry point that defines each alias. The composition of all modules is in `leo-composition-root`.

## Dependencies
| Alias | Module | Resolves to | Need |
|---|---|---|---|
| `agent-behavior-rules` | `leo-constitution` | skill `leo-constitution-agent-behavior-rules` | optional |
| `analytics-tracking-audit` | `leo-dev-ex` | skill `leo-dev-ex-analytics-tracking-audit` | optional |
| `ci-failure-fixer` | `leo-qa` | skill `leo-qa-ci-failure-fixer` | optional |
| `ctpo` | `leo-ctpo` | agent `leo-ctpo` | optional |
| `debug-bug-fix-verification` | `leo-qa` | skill `leo-qa-debug-bug-fix-verification` | optional |
| `git-flow-release` | `leo-platform` | skill `leo-platform-git-flow-release` | optional |
| `impersonate-role` | `leo-soft-skills` | skill `leo-soft-skills-impersonate-role` | optional |
| `manager-playbook` | `leo-soft-skills` | skill `leo-soft-skills-manager-playbook` | optional |
| `monorepo-health-check` | `leo-dev-ex` | skill `leo-dev-ex-monorepo-health-check` | optional |
| `persisted-schema-migration` | `leo-platform` | skill `leo-platform-persisted-schema-migration` | optional |
| `platform` | `leo-platform` | agent `leo-platform` | optional |
| `pr-hygiene-gate` | `leo-platform` | skill `leo-platform-pr-hygiene-gate` | optional |
| `preflight-checks` | `leo-platform` | skill `leo-platform-preflight-checks` | optional |
| `prod-error-triage` | `leo-prodops` | skill `leo-prodops-prod-error-triage` | optional |
| `product-maintain` | `leo-prodops` | agent `leo-product-maintain` | optional |
| `promote` | `leo-platform` | skill `leo-platform-promote` | optional |
| `qa` | `leo-qa` | agent `leo-qa` | optional |
| `qa-pre-launch-sweep` | `leo-qa` | skill `leo-qa-pre-launch-sweep` | optional |
| `repo-concepts` | `leo-constitution` | skill `leo-constitution-repo-concepts` | required |
| `satellite-app-handoff` | `leo-platform` | skill `leo-platform-satellite-app-handoff` | optional |
| `security-pre-launch-sweep` | `leo-security` | skill `leo-security-pre-launch-sweep` | optional |
| `ship` | `leo-platform` | skill `leo-platform-ship` | optional |
| `sign-off` | `leo-security` | skill `leo-security-sign-off` | optional |
| `superpowers-stand-ins` | `leo-constitution` | skill `leo-constitution-superpowers-stand-ins` | optional |
| `test-architecture-rules` | `leo-qa` | skill `leo-qa-test-architecture-rules` | optional |
| `triage-dependabot` | `leo-prodops` | skill `leo-prodops-triage-dependabot` | optional |
| `write-team-messages` | `leo-soft-skills` | skill `leo-soft-skills-write-team-messages` | optional |

## When a dependency is not installed
Optional: say which dependency is missing, skip the step that needs it, and continue. Required: stop the work, report it and ask.

## Keeping this current
Add the alias here first, then use it in text. Remove a row when the last use goes. Do not name another plugin, skill or agent anywhere else in this plugin.
