---
name: leo-adapters-intercom
description: Use when the repo's `Support inbox` is Intercom and a support-inbox operation is needed: connecting Intercom's MCP server, which Intercom tool serves each port operation, and the tool permissions.
allowed-tools: 'mcp__intercom__search_conversations, mcp__intercom__get_conversation, mcp__intercom__list_articles, mcp__intercom__search_articles, mcp__intercom__get_article'
---

# Intercom adapter

Binds the support-inbox port to Intercom's MCP tools.

## Operations
| Port operation | Intercom tool | Kind |
|---|---|---|
| search-conversations | `search_conversations` | read |
| get-conversation | `get_conversation` | read |
| list-articles | `list_articles` | read |
| search-articles | `search_articles` | read |
| get-article | `get_article` | read |
| create-article | `create_article` | write |
| update-article | `update_article` | write |

## Permissions
The read-only calls are allowlisted in this skill's `allowed-tools`. The mutating calls are intentionally not allowlisted: they change state in Intercom and always prompt. Tool names carry the server's prefix (`mcp__intercom__`); a workspace's actual names carry its server id, so adjust the allowlist if auto-approval does not take effect.

## Mechanics
Read `references/mechanics.md` before editing in Intercom.
