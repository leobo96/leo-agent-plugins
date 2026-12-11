---
name: leo-adapters-intercom
description: Use when the repo's `Support inbox` is Intercom and a support-inbox operation is needed: which Intercom CLI (`fin`) command serves each port operation, signing in with an access token, and the permissions.
allowed-tools: 'Bash(fin conversations list:*), Bash(fin conversations get:*), Bash(fin conversations search:*), Bash(fin tickets search:*), Bash(fin tickets get:*), Bash(fin ticket-types list:*), Bash(fin articles list:*), Bash(fin articles get:*), Bash(fin articles search:*), Bash(fin me:*), Bash(npx --yes @intercom/cli conversations list:*), Bash(npx --yes @intercom/cli conversations get:*), Bash(npx --yes @intercom/cli conversations search:*), Bash(npx --yes @intercom/cli articles list:*), Bash(npx --yes @intercom/cli articles get:*), Bash(npx --yes @intercom/cli articles search:*), Bash(npx --yes @intercom/cli me:*)'
---

# Intercom adapter

Binds the support-inbox port to Intercom's official CLI, `@intercom/cli` (binary `fin`). Do not use Intercom's MCP tools. `fin <cmd> --help` lists the flags.

## Operations
| Port operation | CLI command | Kind |
|---|---|---|
| search-conversations | `fin conversations search -F 'query={...}' --paginate --json` (`conversations list` has no filters) | read |
| search-dev-tickets (triage) | `fin tickets search --paginate --json -F 'query={...ticket_type_id = 1...}'`, see `references/mechanics.md` | read |
| get-conversation | `fin conversations get <id> --json` | read |
| list-articles | `fin articles list --json` | read |
| search-articles | `fin articles search ... --json` | read |
| get-article | `fin articles get <id> --json` | read |
| create-article | `fin articles create ...` | write |
| update-article | `fin articles update ...` | write |

A customer draft goes in as an internal note, never a reply: `fin conversations reply <id> -f type=admin -f message_type=note -f message=<text> --idempotency-key <key>`.

`fin conversations reply`, `delete` and every `create`, `update` and `delete` command change state in Intercom.

## Sign-in
Run it with `npm install -g @intercom/cli` (or `npx --yes @intercom/cli`). Browser sign-in is not available yet, so sign in with an access token from the Developer Hub (New app, then Access Token under Authentication):

`fin auth login --with-token < ~/.config/intercom/token`

The token file lives outside any repo with mode 600 (`chmod 600`). Check with `fin me --json`. Never print, paste or commit the token, and never put it in a repo `.env`. A session that is not interactive cannot do this step: the person creates the file, the agent only reads it through the redirect above.

## Permissions
The read-only commands are allowlisted in this skill's `allowed-tools`, for both `fin` and `npx --yes @intercom/cli`. The mutating commands are intentionally not allowlisted: they always prompt. Never run `conversations reply` unasked.

## Mechanics
Read `references/mechanics.md` before editing in Intercom.
