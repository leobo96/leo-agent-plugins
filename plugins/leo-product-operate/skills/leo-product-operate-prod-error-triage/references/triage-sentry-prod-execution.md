# Triage sentry prod execution

Command mechanics behind the `leo-product-operate-prod-error-triage` policy. `SKILL.md` carries the guard rails, disposition rules and output format; this file carries the exact shell invocations referenced in those rules.

## "Live in prod" check

```bash
git merge-base --is-ancestor <sha> origin/<release>
```

and a green production deploy run for that SHA (`Release deploy checks`). A merge to `<base>` alone is not enough.

## Steps

see `references/triage-sentry-prod-execution.md`.

## Output

Findings per cluster (one line each, from the investigation), the TL;DR table, the plan path, then the AskUserQuestion. No per-issue essays in chat — the plan file holds the detail.

## Also covers

- **Triage error-monitoring issues:** When listing and categorizing unresolved error-monitoring issues: read `references/triage-errors.md`.
- **Error-monitoring tool specifics:** When the triage needs the tool's query and field details: read `references/sentry.md`.
