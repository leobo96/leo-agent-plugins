---
name: leo-qa-dependencies
description: Use when you need to know which modules (plugins) the leo-qa plugin depends on, what it uses from each and what to do when one is not installed, or when adding a dependency to this plugin.
---

# leo-qa dependencies

This plugin is a module. It reaches another module only through the dependencies listed here, and in text says "the `<module>` module (<short name>)". What each module provides is in `leo-composition-root`.

## Modules this plugin depends on
| Module | Used for | Need |
|---|---|---|
| `leo-constitution` | `repo-concepts`, `superpowers-stand-ins` | required |
| `leo-dev-ex` | `monorepo-health-check` | optional |
| `leo-platform` | `git-flow-release`, `merge-gate`, `ship` | optional |
| `leo-product` | `design-color-rules`, `design-reviewer-critique-review`, `design-typography-rules`, `design-ui-copy-rules`, `design-ui-motion-rules`, `design-ui-prototype-design`, `design-visual-foundations-rules`, `eng-coder-spec-driven`, `eng-coding-principles`, `eng-frontend-craft-rules`, `eng-security-rules`, `eng-serverless-backend`, `leo-eng`, `leo-pm` | optional |
| `leo-security` | its agent, `sign-off` | optional |

## When a module is not installed
An optional module that is missing: say which one, skip the step that needs it, and continue. A required module that is missing stops the work: report it and ask.

## Keeping this current
Add a row when a skill in this plugin starts using another module; remove it when the last use goes.
