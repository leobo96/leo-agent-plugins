---
name: leo-adapters-dependencies
description: Use when you meet "the `<alias>` dependency" in the leo-adapters plugin and need the module and skill or agent it stands for, what to do when it is not installed, or when adding a dependency to this plugin.
---

# leo-adapters dependencies

This plugin is independent: it depends on no other module and names none. It only provides ports that other plugins reach through the registry. The vendor is chosen by the repo's own vocabulary key, not by a dependency.

## Dependencies
None: this plugin depends on no other module.

## Provides
Capabilities other plugins ask for through the registry, mapped to this plugin's own skill or agent.

| Capability | Kind | Name |
|---|---|---|
| `error-monitor` | skill | `leo-adapters-error-monitor` |
| `support-inbox` | skill | `leo-adapters-support-inbox` |
| `tracker` | skill | `leo-adapters-tracker` |

## When a dependency is not installed
This plugin has no dependencies. Callers that use its ports follow the registry's optional rule when it is not installed.

## Keeping this current
Do not add a dependency here. A new port gets a port skill (operations and the key-value to adapter table) and one adapter skill per product; MCP tool names live only in adapter skills.
