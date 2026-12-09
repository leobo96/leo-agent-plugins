# Digital twins for external boundaries

Distilled from gstack (MIT) `digital-twin`; a rewrite of the model-usable rules, not a copy (its receipt tooling is not vendored).

Use for external-API, webhook, worker and CLI boundaries (Stripe, email, OAuth, queues) when live keys or mocks are not an option. Never to replace unit tests or review.

- Keep fast unit, invariant and security tests for parsers, auth, path confinement, state machines.
- Assert observable external outcomes (at-most-once debit, zero unauthorized sends, HMAC verified, retry idempotency); reject asserting private helpers, call order or debug logs.
- Keep a thin live or sandbox smoke; the twin supplements it.

## What twins cover
Strong: wire requests and headers, signed webhooks with replay and reordering, `429` and `Retry-After` with fault injection. Not covered (say so in a `no_claim`): hosted OAuth UI, 3DS, redirects, TLS, fraud. Those need a sandbox or browser check.

## Buy before build
1. Official simulator (`stripe-mock`, Stripe CLI `trigger`/`listen`, LocalStack).
2. Spec-driven proxy (Prism, WireMock, Pact) with a pinned spec in the repo.
3. Cassettes (MSW, Polly.js) for read-heavy APIs, synthetic keys only, PII projected out.
4. Lightweight local HTTP twin only for stateful, signed-webhook or fault-injection gaps.

## Safety rules for a hand-built twin
1. Loopback only, fail closed: the base URL comes from an env var or injected transport and must be plain `http://` on `127.0.0.1`, `localhost` or `[::1]` with no credentials.
2. Bind an ephemeral port, print the URL on ready, set an idle-exit timer; compute `Retry-After` at response time.
3. Validate requests against the pinned contract; answer unknown routes or bad schemas with `501` or `422` as `application/problem+json`.
4. Synthetic credentials only; refuse `sk_live_*`.
5. Record observed requests; a twin that saw zero requests means the test never reached it.
Track contract parity separately from live smoke.
