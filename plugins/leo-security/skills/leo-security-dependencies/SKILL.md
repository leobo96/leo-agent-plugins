---
name: leo-security-dependencies
description: Use when you need to know which modules (plugins) the leo-security plugin depends on, what it uses from each and what to do when one is not installed, or when adding a dependency to this plugin.
---

# leo-security dependencies

This plugin is a module. It reaches another module only through the dependencies listed here, and in text says "the `<module>` module (<short name>)". What each module provides is in `leo-composition-root`.

## Modules this plugin depends on
| Module | Used for | Need |
|---|---|---|
| `leo-platform` | `ship` | optional |
| `leo-prodops` | `triage-dependabot` | optional |
| `leo-product` | `eng-better-auth`, `eng-reviewer-convention-audit`, `eng-security-rules`, `leo-eng` | optional |
| `leo-qa` | `sign-off` | optional |

## When a module is not installed
An optional module that is missing: say which one, skip the step that needs it, and continue. A required module that is missing stops the work: report it and ask.

## Keeping this current
Add a row when a skill in this plugin starts using another module; remove it when the last use goes.
