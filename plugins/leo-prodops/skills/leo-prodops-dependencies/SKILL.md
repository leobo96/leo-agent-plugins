---
name: leo-prodops-dependencies
description: Use when you meet "the `<alias>` dependency" in the leo-prodops plugin and need the module and skill or agent it stands for, what to do when it is not installed, or when adding a dependency to this plugin.
---

# leo-prodops dependencies

This plugin refers only to itself. Where it needs another module, its skills and agents say "the `<alias>` dependency", and this skill is the single entry point that defines each alias. The composition of all modules is in `leo-composition-root`.

## Dependencies
| Alias | Module | Resolves to | Need |
|---|---|---|---|
| `branch-workflow` | `leo-platform` | skill `leo-platform-git-flow-release` | optional |
| `change-propagation` | `leo-platform` | skill `leo-platform-backport` | optional |
| `coder` | `leo-product` | agent `leo-eng` | optional |
| `developer-experience` | `leo-dev-ex` | agent `leo-dev-ex` | optional |
| `repo-vocabulary` | `leo-constitution` | skill `leo-constitution-repo-concepts` | required |
| `test-strategy` | `leo-qa` | skill `leo-qa-test-architecture-rules` | optional |

## When a dependency is not installed
Optional: say which dependency is missing, skip the step that needs it, and continue. Required: stop the work, report it and ask.

## Keeping this current
Add the alias here first, then use it in text. Remove a row when the last use goes. Do not name another plugin, skill or agent anywhere else in this plugin.
