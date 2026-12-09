---
name: leo-ctpo-dependencies
description: Use when you need to know which modules (plugins) the leo-ctpo plugin depends on, what it uses from each and what to do when one is not installed, or when adding a dependency to this plugin.
---

# leo-ctpo dependencies

This plugin is a module. It reaches another module only through the dependencies listed here, and in text says "the `<module>` module (<short name>)". What each module provides is in `leo-composition-root`.

## Modules this plugin depends on
| Module | Used for | Need |
|---|---|---|
| `leo-constitution` | `repo-concepts`, `superpowers-stand-ins` | required |
| `leo-dev-ex` | its agent | optional |
| `leo-librarian` | `curate-wiki`, `docs-governance` | optional |
| `leo-platform` | its agent | optional |
| `leo-prodops` | `leo-product-maintain` | optional |
| `leo-product` | `leo-eng`, `leo-eng-reviewer`, `leo-head-of-product`, `leo-pm` | optional |
| `leo-qa` | its agent, `sign-off` | optional |
| `leo-security` | its agent | optional |
| `leo-soft-skills` | `impersonate-role`, `manager-playbook` | optional |

## When a module is not installed
An optional module that is missing: say which one, skip the step that needs it, and continue. A required module that is missing stops the work: report it and ask.

## Keeping this current
Add a row when a skill in this plugin starts using another module; remove it when the last use goes.
