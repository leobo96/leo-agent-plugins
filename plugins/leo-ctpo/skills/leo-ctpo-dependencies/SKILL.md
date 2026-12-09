---
name: leo-ctpo-dependencies
description: Use when you meet "the `<alias>` dependency" in the leo-ctpo plugin and need the module and skill or agent it stands for, what to do when it is not installed, or when adding a dependency to this plugin.
---

# leo-ctpo dependencies

This plugin refers only to itself. Where it needs another module, its skills and agents say "the `<alias>` dependency", and this skill is the single entry point that defines each alias. The composition of all modules is in `leo-composition-root`.

## Dependencies
| Alias | Module | Resolves to | Need |
|---|---|---|---|
| `curate-wiki` | `leo-librarian` | skill `leo-librarian-curate-wiki` | optional |
| `dev-ex` | `leo-dev-ex` | agent `leo-dev-ex` | optional |
| `docs-governance` | `leo-librarian` | skill `leo-librarian-docs-governance` | optional |
| `eng` | `leo-product` | agent `leo-eng` | optional |
| `eng-reviewer` | `leo-product` | agent `leo-eng-reviewer` | optional |
| `head-of-product` | `leo-product` | agent `leo-head-of-product` | optional |
| `impersonate-role` | `leo-soft-skills` | skill `leo-soft-skills-impersonate-role` | optional |
| `manager-playbook` | `leo-soft-skills` | skill `leo-soft-skills-manager-playbook` | optional |
| `platform` | `leo-platform` | agent `leo-platform` | optional |
| `pm` | `leo-product` | agent `leo-pm` | optional |
| `product-maintain` | `leo-prodops` | agent `leo-product-maintain` | optional |
| `qa` | `leo-qa` | agent `leo-qa` | optional |
| `qa-sign-off` | `leo-qa` | skill `leo-qa-sign-off` | optional |
| `security` | `leo-security` | agent `leo-security` | optional |
| `security-sign-off` | `leo-security` | skill `leo-security-sign-off` | optional |
| `superpowers-stand-ins` | `leo-constitution` | skill `leo-constitution-superpowers-stand-ins` | optional |

## When a dependency is not installed
Optional: say which dependency is missing, skip the step that needs it, and continue. Required: stop the work, report it and ask.

## Keeping this current
Add the alias here first, then use it in text. Remove a row when the last use goes. Do not name another plugin, skill or agent anywhere else in this plugin.
