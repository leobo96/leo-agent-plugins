# Audit prompts execution

Command mechanics behind the `leo-dev-ex-session-prompt-audit` policy. `SKILL.md` carries the guard rails and ranking criteria; this file carries the exact shell invocations.

## Step 1 — Run the audit

```bash
python3 scripts/leo-audit-prompts.py [projects-dir]
```

Pass `~/.claude/projects/<cwd-slug>` to audit a repo; the default slug comes from the shell's cwd. It scans `~/.claude/projects/<cwd-slug>/*.jsonl` and prints the report; run it in the background, it takes about 2 minutes on 200 sessions.

## Step 4 — Apply approved edits

Apply approved edits: playbook and agent text of the `router` and `agent-conduct` dependencies, user-level allowlist and env in `~/.claude/settings.json`, never the repo's `.claude/settings.json`. Commit explicit paths and push; the plugin repo takes direct pushes, no PR.

## Ranking criteria

- **Accepted rows:** a recommended label accepted every time with 3+ asks is a silent-default candidate. Typed "Other" answers count as misses, so check the misses before calling a rate low.
- **Manual approvals:** `cd <path> && …`, variable-prefixed scripts and `gh` verbs mean a compound command defeated an allow rule. Fix the command form first; add an allowlist rule only for read-only patterns.
- **Hook messages, by sessions:** a hook that asks (`permissionDecision: ask`) is a user prompt; one that denies is a wasted turn. Test a suspected false positive by piping sample commands into the hook script before changing it.
- **Short replies and interrupts:** "go", "ship", "check" mean a follow-up the agent could take on its own. An interrupt right after a tool is usually a rejected prompt.

## Limits

- Counts are per label or per session; raw line counts are inflated by resumed sessions.
- Never allowlist writes (for example `save_issue`) or interpreters just because they are frequent.
