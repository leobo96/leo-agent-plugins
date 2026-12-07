# Stored-shape migration execution

Command mechanics behind the `leo-platform-persisted-schema-migration` policy. `SKILL.md` carries the guard rails and workflow; this file carries the exact shell invocations.

## "Live in prod" check

```bash
git merge-base --is-ancestor <sha> origin/<release>
```

and a green production deploy run for that SHA (`Release deploy checks`). A merge to `<base>` alone is not enough.

## Step 2 — Test one user

1. Pick one legacy row (read-only scan), reconcile it, read it back (key names only) and confirm the marker, the new keys and no old keys.
2. Then reconcile all users on each environment. Track progress with a background scan that prints the id list and counts it; never `--select COUNT --output text`, which prints one count per page.

## Step 3 — Classify rows (read-only)

For each unmarked row check the `Identity stores`: a real user gets a single-user reconcile; an orphan (in no identity store), an email key or a literal placeholder key is ignored. The PR 4 gate is zero unmarked rows with a real identity on every environment. Use the read-only profile only; print key names, flags and dates, never personal data.

## Step 4 — Close out

Move each tracker issue to Done when its PR is in prod and comment the heal numbers on the parent. Report the rulings and deferred minors from every plan, and update the repo's own migration doc with what this migration taught.

## Also covers

- **Release sequencing:** When deciding whether two PRs must ship separately or can share an umbrella: read `references/release-sequencing.md`.
