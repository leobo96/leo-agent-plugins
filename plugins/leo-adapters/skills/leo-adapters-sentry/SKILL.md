---
name: leo-adapters-sentry
description: Use when the repo's `Error monitoring` is Sentry and a error-monitor operation is needed: connecting Sentry's MCP server, which Sentry tool serves each port operation, and the tool permissions.
allowed-tools: 'mcp__claude_ai_Sentry__find_organizations, mcp__claude_ai_Sentry__find_projects, mcp__claude_ai_Sentry__search_issues, mcp__claude_ai_Sentry__search_events, mcp__claude_ai_Sentry__get_sentry_resource'
---

# Sentry adapter

Binds the error-monitor port to Sentry's MCP tools.

## Operations
| Port operation | Sentry tool | Kind |
|---|---|---|
| find-organizations | `find_organizations` | read |
| find-projects | `find_projects` | read |
| search-issues | `search_issues` | read |
| search-events | `search_events` | read |
| get-resource | `get_sentry_resource` | read |
| update-issue | `update_issue` | write |

## Permissions
The read-only calls are allowlisted in this skill's `allowed-tools`. The mutating calls are intentionally not allowlisted: they change state in Sentry and always prompt. Tool names carry the server's prefix (`mcp__claude_ai_Sentry__`); a workspace's actual names carry its server id, so adjust the allowlist if auto-approval does not take effect.
