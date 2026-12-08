# Review risk categories

Distilled from gstack (MIT) `review/checklist.md` and `review/specialists/testing.md`; a rewrite, not a copy. Use with `review-method.md`.

## Pass 1: critical
- **Data safety:** string interpolation in SQL even for numbers; check-then-set that should be one atomic conditional update; direct writes that skip validations; N+1 in loops.
- **Races:** read-check-write with no unique constraint or duplicate-key retry; find-or-create with no unique index; status transitions that do not use `WHERE old_status = ?` atomically; unsafe HTML on user data.
- **LLM output trust boundary:** model-generated emails, URLs, names written to a DB or mailer with no format check; tool output stored with no shape check; model-generated URLs fetched with no allowlist (SSRF); model output stored in a knowledge base unsanitized.
- **Resource ownership (IDOR):** a handler, listener or composed view that loads a record by an id from the request, an event or another module and returns or changes it without comparing its owner with the caller taken from the session; an owner read from the body or path; a list filtered after the read instead of scoped in the key condition or query; a bulk endpoint checking only the first id; a not-found and a forbidden that differ. Forced critical (trust-boundary violation, `review-method.md` section 4). Rules: `leo-product-eng-security-rules`.
- **Shell injection:** `shell=True` or `exec` with interpolated input; `eval` on generated code.
- **Enum and value completeness:** when a diff adds an enum value, status, tier or constant, or loosens what an input accepts (a MIME type, a flag, a widened validator), read every consumer that switches on it, including files outside the diff: allowlists, `case` chains with a wrong default, a frontend option the backend never persists. Grep the sibling values to find consumers.

## Pass 2: informational
- **Async/sync mixing:** blocking I/O or `sleep` inside async handlers.
- **Column and field names:** ORM select/order names checked against the real schema; wrong names silently return empty.
- **Type coercion at boundaries:** number vs string across JSON; hash or digest inputs not normalized.
- **Time windows:** a "today" key assumed to cover 24h; related features using different buckets.
- **Completeness gaps:** a shortcut where the complete version costs minutes; partial enum handling; missing negative-path tests that mirror happy-path structure.
- **Timing-dependent tests:** wall-clock bound assertions or fixed sleeps. Assert on the outcome or an injected clock; do not raise the bound.
- **Keyboard-count test loops:** pressing Tab N times then asserting focus encodes today's DOM order. Locate by role, label or test id.
- **CI pipeline:** pinned action versions (tag or SHA, never a branch), strict shell mode, secrets via the secrets store, publish steps idempotent, version tag format consistent.
- **Repo fit:** new files use the languages and tools the repo already uses for the same job; a finding must name a concrete consequence.

## Test-diff checks (testing specialist)
- Missing negative paths (error branches, denied permission, guard clauses), boundary values, single-element collections, unicode.
- **Negative assertions:** a new absence assertion records a behavior removal, so cite the spec that authorizes it. A rename or removal can empty a standing negative assertion (it passes forever): grep tests for assertions naming the old value.
- **Isolation:** shared mutable state, order dependence, clock or locale dependence, real network calls.
- **Flaky patterns:** tight `waitFor`, unordered-result ordering, unseeded randomness.
- **Security enforcement tests:** an auth check with no "denied" test, a rate limit with no test proving it blocks.
- A path whose only test is weak (smoke or existence) stays a coverage gap.
