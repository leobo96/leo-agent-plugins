---
name: leo-security-dependencies
description: Use when you meet "the `<alias>` dependency" in the leo-security plugin and need the module and skill or agent it stands for, what to do when it is not installed, or when adding a dependency to this plugin.
---

# leo-security dependencies

This plugin refers only to itself. Where it needs another module, its skills and agents say "the `<alias>` dependency", and this skill is the single entry point that defines each alias. The composition of all modules is in `leo-composition-root`.

## Dependencies
| Alias | Module | Resolves to | Need |
|---|---|---|---|
| `eng` | `leo-product` | agent `leo-eng` | optional |
| `eng-better-auth` | `leo-product` | skill `leo-product-eng-better-auth` | optional |
| `eng-reviewer-convention-audit` | `leo-product` | skill `leo-product-eng-reviewer-convention-audit` | optional |
| `eng-security-rules` | `leo-product` | skill `leo-product-eng-security-rules` | optional |
| `ship` | `leo-platform` | skill `leo-platform-ship` | optional |
| `sign-off` | `leo-qa` | skill `leo-qa-sign-off` | optional |
| `triage-dependabot` | `leo-prodops` | skill `leo-prodops-triage-dependabot` | optional |

## When a dependency is not installed
Optional: say which dependency is missing, skip the step that needs it, and continue. Required: stop the work, report it and ask.

## Keeping this current
Add the alias here first, then use it in text. Remove a row when the last use goes. Do not name another plugin, skill or agent anywhere else in this plugin.
