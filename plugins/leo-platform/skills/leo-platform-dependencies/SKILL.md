---
name: leo-platform-dependencies
description: Use when you meet "the `<alias>` dependency" in the leo-platform plugin and need the module and skill or agent it stands for, what to do when it is not installed, or when adding a dependency to this plugin.
---

# leo-platform dependencies

This plugin refers only to itself. Where it needs another module, its skills and agents say "the `<alias>` dependency", and this skill is the single entry point that defines each alias. The composition of all modules is in `leo-composition-root`.

## Dependencies
| Alias | Module | Resolves to | Need |
|---|---|---|---|
| `agent-behavior-rules` | `leo-constitution` | skill `leo-constitution-agent-behavior-rules` | optional |
| `debug-bug-fix-verification` | `leo-qa` | skill `leo-qa-debug-bug-fix-verification` | optional |
| `eng` | `leo-product` | agent `leo-eng` | optional |
| `eng-reviewer` | `leo-product` | agent `leo-eng-reviewer` | optional |
| `eng-serverless-backend` | `leo-product` | skill `leo-product-eng-serverless-backend` | optional |
| `journey-walk` | `leo-qa` | skill `leo-qa-journey-walk` | optional |
| `pm-create-tracker-issue` | `leo-product` | skill `leo-product-pm-create-tracker-issue` | optional |
| `prod-error-triage` | `leo-prodops` | skill `leo-prodops-prod-error-triage` | optional |
| `qa-sign-off` | `leo-qa` | skill `leo-qa-sign-off` | optional |
| `repo-concepts` | `leo-constitution` | skill `leo-constitution-repo-concepts` | required |
| `security-sign-off` | `leo-security` | skill `leo-security-sign-off` | optional |

## When a dependency is not installed
Optional: say which dependency is missing, skip the step that needs it, and continue. Required: stop the work, report it and ask.

## Keeping this current
Add the alias here first, then use it in text. Remove a row when the last use goes. Do not name another plugin, skill or agent anywhere else in this plugin.
