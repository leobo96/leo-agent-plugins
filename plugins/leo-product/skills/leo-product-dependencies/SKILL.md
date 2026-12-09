---
name: leo-product-dependencies
description: Use when you meet "the `<alias>` dependency" in the leo-product plugin and need the module and skill or agent it stands for, what to do when it is not installed, or when adding a dependency to this plugin.
---

# leo-product dependencies

This plugin refers only to itself. Where it needs another module, its skills and agents say "the `<alias>` dependency", and this skill is the single entry point that defines each alias. The composition of all modules is in `leo-composition-root`.

## Dependencies
| Alias | Module | Resolves to | Need |
|---|---|---|---|
| `agent-conduct` | `leo-constitution` | skill `leo-constitution-agent-behavior-rules` | optional |
| `branch-workflow` | `leo-platform` | skill `leo-platform-git-flow-release` | optional |
| `bug-diagnosis` | `leo-qa` | skill `leo-qa-debug-bug-fix-verification` | optional |
| `companion-app-setup` | `leo-platform` | skill `leo-platform-satellite-app-handoff` | optional |
| `data-migration` | `leo-platform` | skill `leo-platform-persisted-schema-migration` | optional |
| `dependency-update-review` | `leo-prodops` | skill `leo-prodops-triage-dependabot` | optional |
| `launch-readiness` | `leo-qa` | skill `leo-qa-pre-launch-sweep` | optional |
| `maintainer` | `leo-prodops` | agent `leo-product-maintain` | optional |
| `management-practice` | `leo-soft-skills` | skill `leo-soft-skills-manager-playbook` | optional |
| `pipeline-repair` | `leo-qa` | skill `leo-qa-ci-failure-fixer` | optional |
| `platform-operator` | `leo-platform` | agent `leo-platform` | optional |
| `pr-readiness` | `leo-platform` | skill `leo-platform-pr-hygiene-gate` | optional |
| `pre-work-checks` | `leo-platform` | skill `leo-platform-preflight-checks` | optional |
| `production-error-handling` | `leo-prodops` | skill `leo-prodops-prod-error-triage` | optional |
| `promotion` | `leo-platform` | skill `leo-platform-promote` | optional |
| `quality-assurance` | `leo-qa` | agent `leo-qa` | optional |
| `repo-vocabulary` | `leo-constitution` | skill `leo-constitution-repo-concepts` | required |
| `role-playing` | `leo-soft-skills` | skill `leo-soft-skills-impersonate-role` | optional |
| `security-gate` | `leo-security` | skill `leo-security-sign-off` | optional |
| `security-readiness` | `leo-security` | skill `leo-security-pre-launch-sweep` | optional |
| `shipping` | `leo-platform` | skill `leo-platform-ship` | optional |
| `team-messaging` | `leo-soft-skills` | skill `leo-soft-skills-write-team-messages` | optional |
| `tech-lead` | `leo-ctpo` | agent `leo-ctpo` | optional |
| `test-strategy` | `leo-qa` | skill `leo-qa-test-architecture-rules` | optional |
| `tracking-audit` | `leo-dev-ex` | skill `leo-dev-ex-analytics-tracking-audit` | optional |
| `workflow-fallbacks` | `leo-constitution` | skill `leo-constitution-superpowers-stand-ins` | optional |
| `workspace-health` | `leo-dev-ex` | skill `leo-dev-ex-monorepo-health-check` | optional |

## When a dependency is not installed
Optional: say which dependency is missing, skip the step that needs it, and continue. Required: stop the work, report it and ask.

## Keeping this current
Add the alias here first, then use it in text. Remove a row when the last use goes. Do not name another plugin, skill or agent anywhere else in this plugin.
