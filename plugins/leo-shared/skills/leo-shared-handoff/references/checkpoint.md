# Lean checkpoint (save and resume within the same work)

Distilled from gstack (MIT) `context-save` and `context-restore`; a rewrite, not a copy. Use for a short checkpoint a returning session reads in seconds; the handoff note in `SKILL.md` is for a colleague.

About 20 to 30 lines:
```
## Working on: <3-6 word title>
### Active decisions
- <current binding decision, one line; on any change, REPLACE the old entry>
### Reversals / do-not-repeat
- ~~<dropped approach>~~ -> <current choice> (<short reason dropped>)
### Open promises / next step
1. Open. <exact next step: file, symbol, command, deliverable> <provenance marker>
### Workspace
- Branch: <branch>; key files: <path>, <path>
```
- **Reversal hygiene:** keep superseded choices out of Active decisions and log each dropped approach and why in Reversals, so a returning session never regresses.
- **Claims need evidence:** back any claim about a file's contents with a read or grep in this turn, or mark the item `(path assumed)` so restore verifies it first.
- **Provenance on each open item:** it starts with `Open.` (never "done") and ends with one marker: for a writing step (migration, sync, import) `(target state checked)`, `(code read)` or `(path assumed)`; for a concrete path or command `(path run)` plus the outcome, `(path read)` or `(path assumed)`.
- **Restore:** load the latest checkpoint (current branch first), apply active decisions and reversals, verify every `(path assumed)` item before acting.
