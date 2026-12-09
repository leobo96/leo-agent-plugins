---
name: leo-librarian-dependencies
description: Use when you need to know which modules (plugins) the leo-librarian plugin depends on, what it uses from each and what to do when one is not installed, or when adding a dependency to this plugin.
---

# leo-librarian dependencies

This plugin is a module. It reaches another module only through the dependencies listed here, and in text says "the `<module>` module (<short name>)". What each module provides is in `leo-composition-root`.

## Modules this plugin depends on
| Module | Used for | Need |
|---|---|---|
| `leo-constitution` | `repo-concepts` | required |
| `leo-prodops` | `write-support-articles` | optional |
| `leo-product` | `design-reviewer-critique-review`, `design-ui-copy-rules` | optional |

## When a module is not installed
An optional module that is missing: say which one, skip the step that needs it, and continue. A required module that is missing stops the work: report it and ask.

## Keeping this current
Add a row when a skill in this plugin starts using another module; remove it when the last use goes.
