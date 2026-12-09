---
name: leo-product-dependencies
description: Use when you meet "the `<alias>` dependency" in the leo-product plugin and need the module and skill or agent it stands for, what to do when it is not installed, or when adding a dependency to this plugin.
---

# leo-product dependencies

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
| `backend-scaffolding` | skill | `leo-product-eng-scaffold-backend-module` |
| `code-reviewer` | agent | `leo-eng-reviewer` |
| `coder` | agent | `leo-eng` |
| `component-extraction` | skill | `leo-product-eng-extract-components` |
| `convention-audit` | skill | `leo-product-eng-reviewer-convention-audit` |
| `design-critique` | skill | `leo-product-design-reviewer-critique-review` |
| `issue-creation` | skill | `leo-product-pm-create-tracker-issue` |
| `launch-readiness` | skill | `leo-product-eng-pre-launch-sweep` |
| `product-hub` | agent | `leo-head-of-product` |
| `product-manager` | agent | `leo-pm` |

## When a dependency is not installed
Optional: say which dependency is missing, skip the step that needs it, and continue. Required: stop the work, report it and ask.

## Keeping this current
Add the alias to the registry first, then use it in text. Do not name another plugin, skill or agent anywhere in this plugin.
