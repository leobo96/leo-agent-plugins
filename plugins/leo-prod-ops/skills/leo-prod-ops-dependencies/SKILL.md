---
name: leo-prod-ops-dependencies
description: Use when you meet "the `<alias>` dependency" in the leo-prod-ops plugin and need the module and skill or agent it stands for, what to do when it is not installed, or when adding a dependency to this plugin.
---

# leo-prod-ops dependencies

This plugin refers only to itself. Where it needs another module, its skills and agents say "the `<alias>` dependency", and the registry (`leo-composition-root`) defines each alias.

## Dependencies
| Alias | Module | Resolves to | Need |
|---|---|---|---|
| `registry` | `leo-composition-root` | skill `leo-composition-root` | required |

To resolve "the `<alias>` dependency", look the alias up in the registry table (`registry.md`, in `leo-composition-root`); its row gives the target and whether it is required.

## Provides
Capabilities other plugins ask for through the registry, mapped to this plugin's own skill or agent.

| Capability | Kind | Name |
|---|---|---|
| `dependency-update-review` | skill | `leo-prod-ops-triage-dependabot` |
| `maintainer` | agent | `leo-product-maintain` |
| `production-error-handling` | skill | `leo-prod-ops-prod-error-triage` |
| `urgent-fix` | skill | `leo-prod-ops-hotfix` |

## When a dependency is not installed
Optional: say which dependency is missing, skip the step that needs it, and continue. Required: stop the work, report it and ask.

## Keeping this current
Add the alias to the registry first, then use it in text. Do not name another plugin, skill or agent anywhere in this plugin.
