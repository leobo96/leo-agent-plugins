---
name: leo-constitution-dependencies
description: Use when you need to know which modules (plugins) the leo-constitution plugin depends on, what it uses from each and what to do when one is not installed, or when adding a dependency to this plugin.
---

# leo-constitution dependencies

This plugin is a module. It reaches another module only through the dependencies listed here, and in text says "the `<module>` module (<short name>)". What each module provides is in `leo-composition-root`.

## Modules this plugin depends on
| Module | Used for | Need |
|---|---|---|
| `leo-ctpo` | its agent | optional |
| `leo-dev-ex` | its agent, `leo-dev-ex-add-rule`, `add-skill-to-organization`, `analytics-tracking-audit`, `cut-text`, `fold-corpus-rules`, `monorepo-health-check`, `repo-declutter-cleanup`, `reviewer` | optional |
| `leo-platform` | its agent, `backport`, `git-flow-release`, `persisted-schema-migration`, `pr-hygiene-gate`, `preflight-checks`, `promote`, `ship`, `sst-stage-ops` | optional |
| `leo-prodops` | `hotfix`, `nonprod-error-triage`, `prod-error-triage`, `write-support-articles` | optional |
| `leo-product` | `design-reviewer-critique-review`, `design-ui-prototype-design`, `eng-app-routing-rules`, `eng-coder-spec-driven`, `eng-coding-principles`, `eng-ddd-cqrs-backend`, `eng-react-component-rules`, `eng-reviewer-convention-audit`, `eng-reviewer-frontend-load-speed`, `eng-scaffold-backend-module`, `eng-serverless-backend`, `leo-design-reviewer`, `leo-eng`, `leo-eng-reviewer`, `leo-head-of-product`, `leo-pm`, `pm-create-tracker-issue`, `pm-idea-to-prd`, `pm-prd-to-tracker-work` | optional |
| `leo-qa` | its agent, `ci-failure-fixer`, `debug-bug-fix-verification`, `test-architecture-rules`, `test-suite-audit` | optional |
| `leo-security` | its agent | optional |
| `leo-soft-skills` | `dev-servers`, `feature-map`, `manager-playbook`, `write-team-messages` | optional |

## When a module is not installed
An optional module that is missing: say which one, skip the step that needs it, and continue. A required module that is missing stops the work: report it and ask.

## Keeping this current
Add a row when a skill in this plugin starts using another module; remove it when the last use goes.
