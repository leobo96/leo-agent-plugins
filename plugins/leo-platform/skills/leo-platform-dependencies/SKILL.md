---
name: leo-platform-dependencies
description: Use when you meet "the `<alias>` dependency" in the leo-platform plugin and need the module and skill or agent it stands for, what to do when it is not installed, or when adding a dependency to this plugin.
---

# leo-platform dependencies

This plugin refers only to itself. Where it needs another module, its skills and agents say "the `<alias>` dependency", and the registry (`leo-registry`) defines each alias.

## Dependencies
| Alias | Module | Resolves to | Need |
|---|---|---|---|
| `registry` | `leo-registry` | skill `leo-registry` | required |

To resolve "the `<alias>` dependency", look the alias up in the registry table (`registry.md`, in `leo-registry`); its row gives the target and whether it is required.

## Provides
Capabilities other plugins ask for through the registry, mapped to this plugin's own skill or agent.

| Capability | Kind | Name |
|---|---|---|
| `branch-retargeting` | skill | `leo-platform-retarget-branch` |
| `branch-workflow` | skill | `leo-platform-git-flow-release` |
| `change-propagation` | skill | `leo-platform-backport` |
| `data-migration` | skill | `leo-platform-persisted-schema-migration` |
| `platform-operator` | agent | `leo-platform` |
| `pr-readiness` | skill | `leo-platform-pr-hygiene-gate` |
| `pre-work-checks` | skill | `leo-platform-preflight-checks` |
| `promotion` | skill | `leo-platform-promote` |
| `satellite-app-handoff` | skill | `leo-platform-satellite-app-linking` |
| `shipping` | skill | `leo-platform-ship` |
| `urgent-fix` | skill | `leo-platform-hotfix` |

## When a dependency is not installed
Optional: say which dependency is missing, skip the step that needs it, and continue. Required: stop the work, report it and ask.

## Keeping this current
Add the alias to the registry first, then use it in text. Do not name another plugin, skill or agent anywhere in this plugin.
