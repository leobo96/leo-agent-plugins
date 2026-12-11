---
name: leo-adapters-airtable
description: Use when a skill needs to read or change Airtable bases, tables or records with the Airtable REST API through `curl` and no Airtable MCP: the token, the endpoint per operation, and the permissions.
allowed-tools: 'Bash(*/leo-adapters-airtable/scripts/airtable-api.sh GET:*)'
---

# Airtable adapter

Binds Airtable operations to the REST API (`https://api.airtable.com/v0`, metadata under `/v0/meta`) through `scripts/airtable-api.sh <METHOD> <path> [json]`. Airtable ships no official CLI, so the REST API is the CLI-equivalent. Do not use the Airtable MCP tools.

The token is a personal access token (`pat...`) in `~/.config/airtable/token` (mode 600) or `AIRTABLE_TOKEN`, with the scopes the task needs (`data.records:read`, `schema.bases:read`, plus `data.records:write` for writes). The person creates it; never print, paste or commit it. The script sends it to curl through stdin.

## Operations
| Operation | Call | Kind |
|---|---|---|
| list-bases | `GET meta/bases` | read |
| list-tables-and-fields | `GET meta/bases/<baseId>/tables` | read |
| list-records | `GET <baseId>/<tableId>?pageSize=100&filterByFormula=...&fields%5B%5D=<name>` | read |
| get-record | `GET <baseId>/<tableId>/<recordId>` | read |
| create-records | `POST <baseId>/<tableId>` with `{"records":[{"fields":{...}}]}` (max 10) | write |
| update-records | `PATCH <baseId>/<tableId>` with `{"records":[{"id":"rec...","fields":{...}}]}` (max 10) | write |
| delete-records | `DELETE <baseId>/<tableId>?records%5B%5D=<recordId>` | write |

## Mechanics
- Always use internal ids (`app...`, `tbl...`, `fld...`, `rec...`), fetched from the list calls, never guessed names.
- Page with `offset` from the response until it is absent: pass it back as `&offset=<value>` with the same `pageSize` (verified with `pageSize=1`). Reads are allowlisted (`GET` only); every write prompts and needs the user's go for the base and table.
- Rate limit is 5 requests per second per base; on 429 wait 30 seconds.
