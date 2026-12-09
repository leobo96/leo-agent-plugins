---
name: leo-adapters-dependencies
description: Use when you meet "the `<alias>` dependency" in the leo-adapters plugin and need the module and skill or agent it stands for, what to do when it is not installed, or when adding a dependency to this plugin.
---

# leo-adapters dependencies

This plugin refers only to itself. Where it needs another module, its skills say "the `<alias>` dependency", and the registry (`leo-registry`) defines each alias.

## Dependencies
| Alias | Module | Resolves to | Need |
|---|---|---|---|
| `registry` | `leo-registry` | skill `leo-registry` | required |

To resolve "the `<alias>` dependency", look the alias up in the registry table (`registry.md`, in `leo-registry`); its row gives the target and whether it is required.

## Provides
Capabilities other plugins ask for through the registry, mapped to this plugin's own skill or agent.

| Capability | Kind | Name |
|---|---|---|
| `error-monitor` | skill | `leo-adapters-error-monitor` |
| `support-inbox` | skill | `leo-adapters-support-inbox` |
| `tracker` | skill | `leo-adapters-tracker` |

## When a dependency is not installed
Optional: say which dependency is missing, skip the step that needs it, and continue. Required: stop the work, report it and ask.

## Keeping this current
Add the alias to the registry first, then use it in text. A new port gets a port skill (operations and the key-value to adapter table) and one adapter skill per product; MCP tool names live only in adapter skills.
