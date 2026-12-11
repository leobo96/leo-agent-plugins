---
name: leo-product-eng-scaffold-backend-module
description: Use when scaffolding a new backend module (gen:module) or, with the es argument, a new event-sourced subdomain (gen:es-module); installs the generator from the plugin if the repo lacks it.
argument-hint: '[es] <name, kebab, plural> [--prefix <id prefix>]'
---

# New module

Scaffold a new module: $ARGUMENTS

**First word `es`** → event-sourced subdomain: follow `references/es-module.md` (same arguments minus `es`) instead of the steps below.

## Steps

see `references/new-module-execution.md`.

Never hand-write a module folder when the script exists. If it cannot express what is needed, fix the templates rather than generating and then editing the files.
Install artifacts per generator: `references/generator-templates.md`.
