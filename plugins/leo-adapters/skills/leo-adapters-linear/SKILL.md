---
name: leo-adapters-linear
description: Use when the repo's `Tracker` is Linear and a tracker operation is needed: connecting Linear's MCP server, which Linear tool serves each port operation, and the tool permissions.
allowed-tools: 'mcp__linear__get_issue, mcp__linear__list_issues, mcp__linear__list_comments, mcp__linear__list_projects, mcp__linear__list_teams, mcp__linear__list_issue_statuses, mcp__linear__list_issue_labels, mcp__linear__get_attachment, mcp__linear__extract_images'
---

# Linear adapter

Binds the tracker port to Linear's MCP tools.

## Connect
Use the **Linear plugin** MCP server (`plugin:linear:linear`, backed by `https://mcp.linear.app/mcp`). The plugin ships it but it is OAuth-gated and does not auto-connect:

1. In the terminal, run `/mcp` to find the Linear server's current state.
2. Connect it there so the OAuth browser flow can complete; this must happen interactively in the terminal, not from within a chat turn.
3. Re-run once the server shows as connected.

Tool names are Linear's official remote-MCP tools; use whatever exact names the connected server exposes.

## Operations
| Port operation | Linear tool | Kind |
|---|---|---|
| get-issue | `get_issue` | read |
| list-issues | `list_issues` | read |
| list-comments | `list_comments` | read |
| list-projects | `list_projects` | read |
| list-teams | `list_teams` | read |
| list-statuses | `list_issue_statuses` | read |
| list-labels | `list_issue_labels` | read |
| get-attachment | `get_attachment` | read |
| extract-images | `extract_images` | read |
| save-issue | `save_issue` | write |
| save-comment | `save_comment` | write |

## Permissions
The read-only calls are allowlisted in this skill's `allowed-tools`. The mutating calls are intentionally not allowlisted: they change state in Linear and always prompt. Tool names carry the server's prefix (`mcp__linear__`); a workspace's actual names carry its server id, so adjust the allowlist if auto-approval does not take effect.

## Mechanics
Read `references/mechanics.md` before editing in Linear.
