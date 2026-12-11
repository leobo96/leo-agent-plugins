#!/usr/bin/env bash
# Usage: airtable-api.sh <GET|POST|PATCH|DELETE> <path under /v0> [json-body]
# The token comes from AIRTABLE_TOKEN or ~/.config/airtable/token and is sent through stdin, never argv.
set -euo pipefail
method="${1:?usage: airtable-api.sh <METHOD> <path> [json]}"; path="${2:?path}"; body="${3:-}"
token="${AIRTABLE_TOKEN:-}"
[[ -z "$token" && -r "$HOME/.config/airtable/token" ]] && token="$(tr -d '[:space:]' < "$HOME/.config/airtable/token")"
[[ -n "$token" ]] || { echo "no Airtable token: create ~/.config/airtable/token (mode 600)" >&2; exit 1; }
args=()
[[ -n "$body" ]] && args+=(-H "Content-Type: application/json" --data "$body")
printf 'header = "Authorization: Bearer %s"\n' "$token" |
  curl -sS -K - -X "$method" "https://api.airtable.com/v0/${path#/}" ${args[@]+"${args[@]}"}
