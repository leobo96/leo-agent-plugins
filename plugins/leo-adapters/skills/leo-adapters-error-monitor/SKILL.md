---
name: leo-adapters-error-monitor
description: Use when a skill needs the repo's error-monitoring tool (grouped issues, events, resources) and must not name a vendor: this is the error monitor port, it defines the operations and picks the adapter by the repo's `Error monitoring` key.
---

# Error monitor port

A vendor-neutral set of operations on the repo's error-monitoring tool. Callers say "the `error-monitor` dependency" and use the operation names below; the adapter for the repo's `Error monitoring` binds them to one product's tools.

## Operations
| Operation | Kind | What it does |
|---|---|---|
| find-organizations | read | organizations the user can see |
| find-projects | read | projects of an organization |
| search-issues | read | grouped issues matching a query |
| search-events | read | individual events matching a query |
| get-resource | read | one issue, event or other resource by id or URL |
| update-issue | write | change an issue (status, assignee) |

Writes change state in the outside tool and always prompt; never pre-approve them.

## Choosing the adapter
Read the repo's `Error monitoring` key straight from its vocabulary (the `Repo values` section of CLAUDE.md); no other plugin is needed.

| `Error monitoring` value | Adapter skill |
|---|---|
| Sentry | `leo-adapters-sentry` |

Unset or not listed: ask once (ask-user) and suggest saving the answer under `Error monitoring`. With no adapter, say this access is unavailable and work from the data the user pastes.
