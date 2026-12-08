# Sweep lanes

Each lane: what to hunt, how to prove it, what ran from code versus what needs a stage or a human.

## 1. Ownership
Hunt: every handler, listener and composed view that takes an id from a request, an event or another module.
- Find them: the routes and handlers the diff touches, then siblings that load the same kind of record (a sibling with the check missing is the usual finding).
- Prove: the load is followed by an owner compare against the session (or a role-scoped permission), a second user's id gets the same response as a missing record, a list is scoped by owner in the query, a bulk endpoint checks every id.
- A denied test exists for each. Missing denied test is `Required`; a missing check on a reachable path is `Critical`.
- Needs a stage: one real request as user A for user B's id on the deployed stage, with a test account.

## 2. Headers, CORS, errors
Hunt: the hosting platform's header config, the framework's header settings, the API middleware, the CORS origin list, the error handler.
- Prove from code: a content security policy, strict transport, content-type-options, frame and referrer policies are set; CORS is an explicit list, never `*` with credentials; error bodies are generic; responses are allowlist shapes.
- Needs a stage: one response's headers from the page that finally loads, not the redirect that precedes it (`curl -sIL <url>`), one forced error body, one preflight from a disallowed origin (`curl -sI -X OPTIONS -H 'Origin: https://other.example' -H 'Access-Control-Request-Method: GET' <url>`). Report what the response showed, not what the config says; note which headers the platform added on its own.
- Check the allowlist for entries that do not belong in production (localhost, preview hosts) and for a preview-host pattern that is not anchored.

## 3. Personal data and telemetry
Hunt: log calls, error-context objects, trace tags, analytics events and properties, vendor SDK calls, exports.
- Prove: no field classified personal or sensitive leaves in a log line, error context, tag or free analytics property; third-party vendors receive ids and the sanctioned channel only; a new field is in the export and in the deletion path or the gap is listed.
- Human list: any retention or deletion question (including deletion against an append-only store) goes to the owners with the exact field and store named.

## 4. Dependencies and secrets
Hunt: the lockfile diff, new packages, install scripts, env files, the staged diff and recent history for key-shaped strings.
- Prove: each new package has a reason, a maintainer and a release age you checked, no one-character-off popular name; the package manager's audit ran against the committed lockfile and critical and high are triaged by reachability; no secret in the diff (a secret that reached a remote is rotated first, history purged second); a new secret is bound or lazy-loaded per the repo's rule.
- Needs a human: a deferred advisory needs an owner and a review date.

## 5. Integrations
Hunt: new or changed vendor adapters and webhook routes.
- Prove against the repo's integrations checklist, rows for signature verified before processing, event deduplicated, writes carrying an idempotency key, no secret or personal data in logs or errors. Sample the new route and one sibling; do not re-audit the whole kit.

## 6. Auth surface
Hunt: new or changed sign-in, session, reset or invite flows.
- Prove: rate limit on the sensitive endpoints, session cookie flags, trusted origins unchanged or the change is an "ask first" that was asked, no auth token in script-readable storage. Detail lives in the auth skill's security reference.
