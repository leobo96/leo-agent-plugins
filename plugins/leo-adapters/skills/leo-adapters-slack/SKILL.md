---
name: leo-adapters-slack
description: Use when a skill needs to read Slack channels or threads, search messages or post one, with the Slack Web API through `curl` and no Slack MCP: the token, the method per operation, and the permissions.
allowed-tools: 'Bash(*/leo-adapters-slack/scripts/slack-api.sh conversations.history:*), Bash(*/leo-adapters-slack/scripts/slack-api.sh conversations.replies:*), Bash(*/leo-adapters-slack/scripts/slack-api.sh conversations.list:*), Bash(*/leo-adapters-slack/scripts/slack-api.sh search.messages:*), Bash(*/leo-adapters-slack/scripts/slack-api.sh users.info:*)'
---

# Slack adapter

Binds Slack operations to the Slack Web API through `scripts/slack-api.sh <method> [key=value ...]`. Slack's own `slack` CLI builds apps and does not read or post messages, so the Web API is the CLI-equivalent. Do not use the Slack MCP tools.

The token is a user token (`xoxp-`) or bot token (`xoxb-`) in `~/.config/slack/token` (mode 600), or in `SLACK_TOKEN`. The person creates it; never print, paste or commit it. The script sends it to curl through stdin, never on a command line.

## Operations
| Operation | Method | Kind |
|---|---|---|
| read-channel | `conversations.history channel=<id> limit=50` | read |
| read-thread | `conversations.replies channel=<id> ts=<ts>` | read |
| find-channel | `conversations.list types=public_channel,private_channel limit=200` | read |
| search-messages | `search.messages query=<q>` (user token only) | read |
| read-user | `users.info user=<id>` | read |
| send-message | `chat.postMessage channel=<id> text=<text>` | write |
| add-reaction | `reactions.add channel=<id> timestamp=<ts> name=<emoji>` | write |

## Mechanics
- Reads are allowlisted. Every write prompts, and a post needs the user's go for that exact text and channel.
- Before posting to a channel the user did not name, read its topic and purpose through `conversations.info` and tell the user if they say the message belongs elsewhere.
- Responses carry `"ok": true|false` and an `error` string; a false `ok` is a failure even with HTTP 200. Page with `response_metadata.next_cursor`: pass it back as `cursor=<value>` and stop when it is empty (verified on `conversations.list limit=1`). `search.messages` needs a user token with `search:read`; a stopword-only query such as `the` returns `total: 0`, so search a real word.
- Keep names and contact details out of reports: cite the channel id and `ts`.
