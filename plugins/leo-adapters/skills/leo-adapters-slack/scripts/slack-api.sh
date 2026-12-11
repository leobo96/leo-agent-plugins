#!/usr/bin/env bash
# Usage: slack-api.sh <method> [key=value ...]   (GET for reads; chat.*, reactions.* POST as form data)
# The token comes from SLACK_TOKEN or ~/.config/slack/token and is sent through stdin, never argv.
set -euo pipefail
method="${1:?usage: slack-api.sh <method> [key=value ...]}"; shift
token="${SLACK_TOKEN:-}"
[[ -z "$token" && -r "$HOME/.config/slack/token" ]] && token="$(tr -d '[:space:]' < "$HOME/.config/slack/token")"
[[ -n "$token" ]] || { echo "no Slack token: create ~/.config/slack/token (mode 600)" >&2; exit 1; }
args=()
for kv in "$@"; do args+=(--data-urlencode "$kv"); done
printf 'header = "Authorization: Bearer %s"\n' "$token" |
  curl -sS -K - -X POST "https://slack.com/api/$method" ${args[@]+"${args[@]}"}
