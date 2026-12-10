---
name: leo-dev-ex-session-prompt-audit
description: Use when auditing session logs for prompts the user always answers the same way, or making the orchestrator ask less: finds options accepted every time, manual approvals, one-word replies and hook denials, proposes silent defaults and applies the approved ones.
---

# Audit prompts

Goal: fewer prompts to the user, by deciding silently where the answer never changes, and by fixing what causes wasted turns. Read-only until the user approves the edits.

## Steps

see `references/audit-prompts-execution.md`.

## Limits

- Counts are per label or per session; raw line counts are inflated by resumed sessions.
- Never allowlist writes (for example `save_issue`) or interpreters just because they are frequent.