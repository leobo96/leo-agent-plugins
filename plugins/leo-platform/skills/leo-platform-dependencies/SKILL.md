---
name: leo-platform-dependencies
description: Use when you need to know which modules (plugins) the leo-platform plugin depends on, what it uses from each and what to do when one is not installed, or when adding a dependency to this plugin.
---

# leo-platform dependencies

This plugin is a module. It reaches another module only through the dependencies listed here, and in text says "the `<module>` module (<short name>)". What each module provides is in `leo-composition-root`.

## Modules this plugin depends on
| Module | Used for | Need |
|---|---|---|
| `leo-constitution` | `agent-behavior-rules`, `repo-concepts` | required |
| `leo-prodops` | `prod-error-triage` | optional |
| `leo-product` | `eng-serverless-backend`, `leo-eng`, `leo-eng-reviewer`, `pm-create-tracker-issue` | optional |
| `leo-qa` | `debug-bug-fix-verification`, `journey-walk`, `sign-off` | optional |
| `leo-security` | `sign-off` | optional |

## When a module is not installed
An optional module that is missing: say which one, skip the step that needs it, and continue. A required module that is missing stops the work: report it and ask.

## Keeping this current
Add a row when a skill in this plugin starts using another module; remove it when the last use goes.
