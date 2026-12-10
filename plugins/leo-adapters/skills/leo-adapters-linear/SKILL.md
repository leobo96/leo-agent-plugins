---
name: leo-adapters-linear
description: Use when the repo's `Tracker` is Linear and a tracker operation is needed: which `linear` CLI command serves each port operation, the helper scripts for recurring queries, and the permissions.
allowed-tools: 'Bash(linear issue query:*), Bash(linear issue view:*), Bash(linear issue comment list:*), Bash(linear issue mine:*), Bash(linear team:*), Bash(linear project:*), Bash(linear label:*), Bash(linear auth whoami:*), Bash(linear schema:*)'
---

# Linear adapter

Binds the tracker port to the `linear` CLI (installed, logged in with `linear auth login`). The CLI is the default; do not use Linear's MCP tools. `linear skill show` prints the CLI's own agent guide, and `linear <cmd> --help` lists flags.

## Operations
| Port operation | Command | Kind |
|---|---|---|
| get-issue | `linear issue view <ID>` | read |
| list-issues | `linear issue query --team <KEY> [--search T] [-s STATE] [-l LABEL]` | read |
| list-comments | `linear issue comment list <ID>` | read |
| list-projects | `linear project list` | read |
| list-teams | `linear team list` | read |
| list-labels | `linear label list` | read |
| save-issue (create) | `linear issue create --team <KEY> -t T --description-file F` | write |
| save-issue (update) | `linear issue update <ID> [-s STATE] [-d D]` | write |
| save-comment | `linear issue comment add <ID> ...` | write |
| anything else | `linear api` (raw GraphQL), `linear schema` | read/write |

`linear issue list` no longer exists (removed in 4.0): use `query` or `mine`.

## Scripts (`scripts/`)
- `find-duplicates.sh <TEAM> <text>`: search a team for an issue before creating one.
- `create-issue.sh <TEAM> <title> <description-file>`: duplicate check on the title's key words, then create; prints the ID and URL.
- `my-open.sh [TEAM]`: your open issues.

## Permissions
Reads are allowlisted in `allowed-tools`. `create`, `update`, `comment add`, `delete`, `archive` and `api` mutations are not allowlisted and always prompt. Write issue text from a file (`--description-file`), real newlines, no `#n` for table rows.

## Mechanics
Read `references/mechanics.md` before editing in Linear.
