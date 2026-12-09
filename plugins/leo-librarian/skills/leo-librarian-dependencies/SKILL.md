---
name: leo-librarian-dependencies
description: Use when you meet "the `<alias>` dependency" in the leo-librarian plugin and need the module and skill or agent it stands for, what to do when it is not installed, or when adding a dependency to this plugin.
---

# leo-librarian dependencies

This plugin refers only to itself. Where it needs another module, its skills and agents say "the `<alias>` dependency", and this skill is the single entry point that defines each alias. The composition of all modules is in `leo-composition-root`.

## Dependencies
| Alias | Module | Resolves to | Need |
|---|---|---|---|
| `design-reviewer-critique-review` | `leo-product` | skill `leo-product-design-reviewer-critique-review` | optional |
| `design-ui-copy-rules` | `leo-product` | skill `leo-product-design-ui-copy-rules` | optional |
| `repo-concepts` | `leo-constitution` | skill `leo-constitution-repo-concepts` | required |
| `write-support-articles` | `leo-prodops` | skill `leo-prodops-write-support-articles` | optional |

## When a dependency is not installed
Optional: say which dependency is missing, skip the step that needs it, and continue. Required: stop the work, report it and ask.

## Keeping this current
Add the alias here first, then use it in text. Remove a row when the last use goes. Do not name another plugin, skill or agent anywhere else in this plugin.
