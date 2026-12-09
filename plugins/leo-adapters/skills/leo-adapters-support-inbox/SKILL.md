---
name: leo-adapters-support-inbox
description: Use when a skill needs the repo's support inbox (conversations and help-center articles) and must not name a vendor: this is the support inbox port, it defines the operations and picks the adapter by the repo's `Support inbox` key.
---

# Support inbox port

A vendor-neutral set of operations on the repo's support inbox. Callers say "the `support-inbox` dependency" and use the operation names below; the adapter for the repo's `Support inbox` binds them to one product's tools.

## Operations
| Operation | Kind | What it does |
|---|---|---|
| search-conversations | read | conversations matching a query |
| get-conversation | read | one conversation with its parts |
| list-articles | read | help-center articles |
| search-articles | read | articles matching a query |
| get-article | read | one article |
| create-article | write | create an article |
| update-article | write | update an article |

Writes change state in the outside tool and always prompt; never pre-approve them.

## Choosing the adapter
Read the repo's `Support inbox` key straight from its vocabulary (the `Repo values` section of CLAUDE.md); no other plugin is needed.

| `Support inbox` value | Adapter skill |
|---|---|
| Intercom | `leo-adapters-intercom` |

Unset or not listed: ask once (ask-user) and suggest saving the answer under `Support inbox`. With no adapter, say this access is unavailable and work from the data the user pastes.
