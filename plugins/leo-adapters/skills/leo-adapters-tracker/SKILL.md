---
name: leo-adapters-tracker
description: Use when a skill needs the repo's issue tracker (read or write issues, comments, projects, teams, statuses, labels) and must not name a vendor: this is the tracker port, it defines the operations and picks the adapter by the repo's `Tracker` key.
---

# Tracker port

A vendor-neutral set of operations on the repo's issue tracker. Callers say "the `tracker` dependency" and use the operation names below; the adapter for the repo's `Tracker` binds them to one product's tools.

## Operations
| Operation | Kind | What it does |
|---|---|---|
| get-issue | read | one issue with its fields |
| list-issues | read | issues matching a filter |
| list-comments | read | comments on an issue |
| list-projects | read | projects |
| list-teams | read | teams |
| list-statuses | read | statuses of a team |
| list-labels | read | labels of a team |
| get-attachment | read | one attachment |
| extract-images | read | images embedded in an issue or comment |
| save-issue | write | create or update an issue |
| save-comment | write | create or update a comment |

Writes change state in the outside tool and always prompt; never pre-approve them.

## Choosing the adapter
Read the repo's `Tracker` key straight from its vocabulary (the `Repo values` section of CLAUDE.md); no other plugin is needed.

| `Tracker` value | Adapter skill |
|---|---|
| Linear | `leo-adapters-linear` |

Unset or not listed: ask once (ask-user) and suggest saving the answer under `Tracker`. With no adapter, say this access is unavailable and work from the data the user pastes.
