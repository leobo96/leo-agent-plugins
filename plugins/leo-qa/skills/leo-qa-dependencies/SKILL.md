---
name: leo-qa-dependencies
description: Use when you meet "the `<alias>` dependency" in the leo-qa plugin and need the module and skill or agent it stands for, what to do when it is not installed, or when adding a dependency to this plugin.
---

# leo-qa dependencies

This plugin refers only to itself. Where it needs another module, its skills and agents say "the `<alias>` dependency", and this skill is the single entry point that defines each alias. The composition of all modules is in `leo-composition-root`.

## Dependencies
| Alias | Module | Resolves to | Need |
|---|---|---|---|
| `branch-workflow` | `leo-platform` | skill `leo-platform-git-flow-release` | optional |
| `coder` | `leo-product` | agent `leo-eng` | optional |
| `launch-readiness` | `leo-product` | skill `leo-product-eng-pre-launch-sweep` | optional |
| `merge-decision` | `leo-platform` | skill `leo-platform-merge-gate` | optional |
| `repo-vocabulary` | `leo-constitution` | skill `leo-constitution-repo-concepts` | required |
| `security-assurance` | `leo-security` | agent `leo-security` | optional |
| `security-gate` | `leo-security` | skill `leo-security-sign-off` | optional |
| `shipping` | `leo-platform` | skill `leo-platform-ship` | optional |
| `spec-driven-coding` | `leo-product` | skill `leo-product-eng-coder-spec-driven` | optional |
| `workflow-fallbacks` | `leo-constitution` | skill `leo-constitution-superpowers-stand-ins` | optional |
| `workspace-health` | `leo-dev-ex` | skill `leo-dev-ex-monorepo-health-check` | optional |

## When a dependency is not installed
Optional: say which dependency is missing, skip the step that needs it, and continue. Required: stop the work, report it and ask.

## Keeping this current
Add the alias here first, then use it in text. Remove a row when the last use goes. Do not name another plugin, skill or agent anywhere else in this plugin.
