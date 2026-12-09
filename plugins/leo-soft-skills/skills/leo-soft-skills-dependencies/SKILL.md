---
name: leo-soft-skills-dependencies
description: Use when you meet "the `<alias>` dependency" in the leo-soft-skills plugin and need the module and skill or agent it stands for, what to do when it is not installed, or when adding a dependency to this plugin.
---

# leo-soft-skills dependencies

This plugin refers only to itself. Where it needs another module, its skills and agents say "the `<alias>` dependency", and this skill is the single entry point that defines each alias. The composition of all modules is in `leo-composition-root`.

## Dependencies
| Alias | Module | Resolves to | Need |
|---|---|---|---|
| `agent-behavior-rules` | `leo-constitution` | skill `leo-constitution-agent-behavior-rules` | optional |
| `ci-failure-fixer` | `leo-qa` | skill `leo-qa-ci-failure-fixer` | optional |
| `ctpo` | `leo-ctpo` | agent `leo-ctpo` | optional |
| `debug-bug-fix-verification` | `leo-qa` | skill `leo-qa-debug-bug-fix-verification` | optional |
| `design-reviewer-critique-review` | `leo-product` | skill `leo-product-design-reviewer-critique-review` | optional |
| `eng` | `leo-product` | agent `leo-eng` | optional |
| `eng-coder-spec-driven` | `leo-product` | skill `leo-product-eng-coder-spec-driven` | optional |
| `eng-reviewer` | `leo-product` | agent `leo-eng-reviewer` | optional |
| `git-flow-release` | `leo-platform` | skill `leo-platform-git-flow-release` | optional |
| `head-of-product` | `leo-product` | agent `leo-head-of-product` | optional |
| `persisted-schema-migration` | `leo-platform` | skill `leo-platform-persisted-schema-migration` | optional |
| `repo-concepts` | `leo-constitution` | skill `leo-constitution-repo-concepts` | required |
| `superpowers-stand-ins` | `leo-constitution` | skill `leo-constitution-superpowers-stand-ins` | optional |
| `test-architecture-rules` | `leo-qa` | skill `leo-qa-test-architecture-rules` | optional |

## When a dependency is not installed
Optional: say which dependency is missing, skip the step that needs it, and continue. Required: stop the work, report it and ask.

## Keeping this current
Add the alias here first, then use it in text. Remove a row when the last use goes. Do not name another plugin, skill or agent anywhere else in this plugin.
