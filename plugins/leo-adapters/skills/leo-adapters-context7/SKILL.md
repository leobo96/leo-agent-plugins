---
name: leo-adapters-context7
description: Use when current library or framework documentation is needed before writing code that uses it: the `ctx7` CLI commands that resolve a library id and fetch docs, with no Context7 MCP.
allowed-tools: 'Bash(ctx7 library:*), Bash(ctx7 docs:*), Bash(npx --yes ctx7 library:*), Bash(npx --yes ctx7 docs:*)'
---

# Context7 adapter

Binds library-documentation lookups to Context7's official CLI, `ctx7` (npm package `ctx7`; run it with `npx --yes ctx7` when it is not installed). Do not use the Context7 MCP tools. Most commands work without signing in; signing in only raises the rate limit.

## Operations
| Operation | Command | Kind |
|---|---|---|
| resolve-library | `ctx7 library <name> "<what you need>"` (returns ids like `/vercel/next.js`) | read |
| query-docs | `ctx7 docs <library-id> "<one specific question>"` | read |

`ctx7 docs` needs the full id: a plain name such as `react` fails, so resolve first. Pass the project's version in the question or the id (`/org/project/version`) when the repo pins one. Add `--json` to script the output; `ctx7 <cmd> --help` lists the flags.

## Mechanics
- One concept per `docs` call. Run at most 3 calls per question, then answer with the best result.
- Never put secrets or proprietary code in the query: it is sent to Context7.
- If the CLI fails or finds no match, answer without it and say what you did not check.
- Skip it for general concepts, core language syntax and edits that need only APIs already in the code.
