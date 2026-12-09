---
name: leo-product-dependencies
description: Use when you need to know which modules (plugins) the leo-product plugin depends on, what it uses from each and what to do when one is not installed, or when adding a dependency to this plugin.
---

# leo-product dependencies

This plugin is a module. It reaches another module only through the dependencies listed here, and in text says "the `<module>` module (<short name>)". What each module provides is in `leo-composition-root`.

## Modules this plugin depends on
| Module | Used for | Need |
|---|---|---|
| `leo-constitution` | `agent-behavior-rules`, `repo-concepts`, `superpowers-stand-ins` | required |
| `leo-ctpo` | its agent | optional |
| `leo-dev-ex` | `analytics-tracking-audit`, `monorepo-health-check` | optional |
| `leo-platform` | its agent, `git-flow-release`, `persisted-schema-migration`, `pr-hygiene-gate`, `preflight-checks`, `promote`, `satellite-app-handoff`, `ship` | optional |
| `leo-prodops` | `leo-product-maintain`, `prod-error-triage`, `triage-dependabot` | optional |
| `leo-qa` | its agent, `ci-failure-fixer`, `debug-bug-fix-verification`, `pre-launch-sweep`, `test-architecture-rules` | optional |
| `leo-security` | `pre-launch-sweep`, `sign-off` | optional |
| `leo-soft-skills` | `impersonate-role`, `manager-playbook`, `write-team-messages` | optional |

## When a module is not installed
An optional module that is missing: say which one, skip the step that needs it, and continue. A required module that is missing stops the work: report it and ask.

## Keeping this current
Add a row when a skill in this plugin starts using another module; remove it when the last use goes.
