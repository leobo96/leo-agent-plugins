---
name: leo-platform-dependencies
description: Use when you meet "the `<alias>` dependency" in the leo-platform plugin and need the module and skill or agent it stands for, what to do when it is not installed, or when adding a dependency to this plugin.
---

# leo-platform dependencies

This plugin refers only to itself. Where it needs another module, its skills and agents say "the `<alias>` dependency", and this skill is the single entry point that defines each alias. The composition of all modules is in `leo-composition-root`.

## Dependencies
| Alias | Module | Resolves to | Need |
|---|---|---|---|
| `agent-conduct` | `leo-constitution` | skill `leo-constitution-agent-behavior-rules` | optional |
| `bug-diagnosis` | `leo-qa` | skill `leo-qa-debug-bug-fix-verification` | optional |
| `code-reviewer` | `leo-product` | agent `leo-eng-reviewer` | optional |
| `coder` | `leo-product` | agent `leo-eng` | optional |
| `issue-creation` | `leo-product` | skill `leo-product-pm-create-tracker-issue` | optional |
| `production-error-handling` | `leo-prod-ops` | skill `leo-prod-ops-prod-error-triage` | optional |
| `quality-gate` | `leo-qa` | skill `leo-qa-sign-off` | optional |
| `repo-vocabulary` | `leo-constitution` | skill `leo-constitution-repo-concepts` | required |
| `security-gate` | `leo-security` | skill `leo-security-sign-off` | optional |
| `serverless-hosting` | `leo-product` | skill `leo-product-eng-serverless-backend` | optional |
| `user-journey-check` | `leo-qa` | skill `leo-qa-journey-walk` | optional |

## When a dependency is not installed
Optional: say which dependency is missing, skip the step that needs it, and continue. Required: stop the work, report it and ask.

## Keeping this current
Add the alias here first, then use it in text. Remove a row when the last use goes. Do not name another plugin, skill or agent anywhere else in this plugin.
