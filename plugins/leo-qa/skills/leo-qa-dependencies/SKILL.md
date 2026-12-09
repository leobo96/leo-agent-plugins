---
name: leo-qa-dependencies
description: Use when you meet "the `<alias>` dependency" in the leo-qa plugin and need the module and skill or agent it stands for, what to do when it is not installed, or when adding a dependency to this plugin.
---

# leo-qa dependencies

This plugin refers only to itself. Where it needs another module, its skills and agents say "the `<alias>` dependency", and this skill is the single entry point that defines each alias. The composition of all modules is in `leo-composition-root`.

## Dependencies
| Alias | Module | Resolves to | Need |
|---|---|---|---|
| `design-color-rules` | `leo-product` | skill `leo-product-design-color-rules` | optional |
| `design-reviewer-critique-review` | `leo-product` | skill `leo-product-design-reviewer-critique-review` | optional |
| `design-typography-rules` | `leo-product` | skill `leo-product-design-typography-rules` | optional |
| `design-ui-copy-rules` | `leo-product` | skill `leo-product-design-ui-copy-rules` | optional |
| `design-ui-motion-rules` | `leo-product` | skill `leo-product-design-ui-motion-rules` | optional |
| `design-ui-prototype-design` | `leo-product` | skill `leo-product-design-ui-prototype-design` | optional |
| `design-visual-foundations-rules` | `leo-product` | skill `leo-product-design-visual-foundations-rules` | optional |
| `eng` | `leo-product` | agent `leo-eng` | optional |
| `eng-coder-spec-driven` | `leo-product` | skill `leo-product-eng-coder-spec-driven` | optional |
| `eng-coding-principles` | `leo-product` | skill `leo-product-eng-coding-principles` | optional |
| `eng-frontend-craft-rules` | `leo-product` | skill `leo-product-eng-frontend-craft-rules` | optional |
| `eng-security-rules` | `leo-product` | skill `leo-product-eng-security-rules` | optional |
| `eng-serverless-backend` | `leo-product` | skill `leo-product-eng-serverless-backend` | optional |
| `git-flow-release` | `leo-platform` | skill `leo-platform-git-flow-release` | optional |
| `merge-gate` | `leo-platform` | skill `leo-platform-merge-gate` | optional |
| `monorepo-health-check` | `leo-dev-ex` | skill `leo-dev-ex-monorepo-health-check` | optional |
| `pm` | `leo-product` | agent `leo-pm` | optional |
| `repo-concepts` | `leo-constitution` | skill `leo-constitution-repo-concepts` | required |
| `security` | `leo-security` | agent `leo-security` | optional |
| `ship` | `leo-platform` | skill `leo-platform-ship` | optional |
| `sign-off` | `leo-security` | skill `leo-security-sign-off` | optional |
| `superpowers-stand-ins` | `leo-constitution` | skill `leo-constitution-superpowers-stand-ins` | optional |

## When a dependency is not installed
Optional: say which dependency is missing, skip the step that needs it, and continue. Required: stop the work, report it and ask.

## Keeping this current
Add the alias here first, then use it in text. Remove a row when the last use goes. Do not name another plugin, skill or agent anywhere else in this plugin.
