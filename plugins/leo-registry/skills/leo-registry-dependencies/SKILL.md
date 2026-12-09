---
name: leo-registry-dependencies
description: Use when you meet "the `<alias>` dependency" in the leo-registry plugin and need the module and skill or agent it stands for, what to do when it is not installed, or when adding a dependency to this plugin.
---

# leo-registry dependencies

This plugin is the registry: every other plugin depends on it and it depends on no other module. It defines each alias in `leo-registry`.

## Dependencies
None: this plugin depends on no other module.

## When a dependency is not installed
Optional: say which dependency is missing, skip the step that needs it, and continue. Required: stop the work, report it and ask.

## Keeping this current
Add the alias to the registry table first, then use it in text. Do not name another plugin, skill or agent anywhere in this plugin outside the registry table and the modules map.
