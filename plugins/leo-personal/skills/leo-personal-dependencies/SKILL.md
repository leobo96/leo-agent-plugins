---
name: leo-personal-dependencies
description: Use when you need to know which modules the leo-personal plugin depends on, what each is used for and what to do when one is not bound, or when adding a dependency to this plugin.
---

# leo-personal dependencies

This plugin names no other plugin. Where it needs another capability it says "the `<module>` module", and `leo-composition-root` binds that module to an implementation.

## Modules this plugin depends on
| Module | Operations used | What it provides | Need |
|---|---|---|---|
| `agent-conduct` | behavior-rules | How agents work: token discipline, requests, output, gates. | optional |

## When a module is unbound
A module marked optional that has no binding (or whose plugin is not installed): say which module is missing, skip the step that needs it, and continue. A module marked required stops the work: report it and ask.

## Modules this plugin provides
`personal-preferences`. The binding for each is in `leo-composition-root`.

## Keeping this current
Add a row when a skill in this plugin starts depending on a module; remove it when the last use goes. Do not name another plugin here.
