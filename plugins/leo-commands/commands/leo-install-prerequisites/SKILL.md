---
name: leo-install-prerequisites
description: Use when the session reports missing prerequisites from the leo-core-plugin plugin, a hook says an edit relies on a missing util, or when asked to set this repo up for the user's rules. Installs the shipped utils from templates, listing them first and never overwriting a file.
---

# Bootstrap prerequisites

Rules in this plugin assume some things exist in the repo (helpers, guard tests, test doubles, lint plugins, configs). Each ships as a template in `skills/leo-install-prerequisites/prereqs/templates/<id>/`; `skills/leo-install-prerequisites/prereqs/INVENTORY.md` documents each one (where to place, how to implement, usage example, verify).

## Procedure

see `references/bootstrap-execution.md`.

## Rules

- Install every AUTO id from the list; report skipped ids.
- A template you could not verify (its inventory file marks some as type-checked only) is reported as unverified.
- Detection is content-based, so a util that already exists under another name or folder counts as present: ask before adding a duplicate.