# `leo-require-ask-user-question.sh`

Stop hook: when the turn ends on a question/choice for Leo and `AskUserQuestion` was not used, blocks once and makes Claude re-ask through `AskUserQuestion`.

Fires on `Stop`. Registered in `hooks/hooks.json`.

## What it does
Inspects the conversation transcript. If the last assistant message ended on a question (a line ending in `?`) or proposes a next action or a CI wait in prose ("Next:", "next step", "tell me when", "want me to", "let me know", "I can ... if you", "waiting on CI", a background watch; code spans ignored) and did not call `AskUserQuestion`, the hook blocks the turn and instructs Claude to call `AskUserQuestion` with 2–4 options (recommended first), never a prose question.

## What it allows
- Turns where Leo's last question was already answered via `AskUserQuestion`
- Turns ending in a statement (no question mark)
- Turns where `stop_hook_active` is `true`

## Repo values
None — reads no vocabulary keys.

## Where it lives
`plugins/leo-guardians/hooks/guards/leo-require-ask-user-question.sh`

## Related
- `plugins/leo-guardians/hooks/hooks.json` — hook registration
