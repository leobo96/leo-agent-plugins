# Backend performance (DynamoDB and Lambda)

Adapted from addyosmani/agent-skills `performance-optimization` (MIT); his backend half is SQL-centric, so the database rules are rewritten for DynamoDB. Frontend load speed is `leo-product-eng-reviewer-frontend-load-speed`.

## Loop
Measure, find the bottleneck, fix one thing, re-measure the same way, guard. A guess is not a measurement: "add an index" and "raise the concurrency" are guesses until a number says so.

## Keep or revert
- **Re-measure exactly as you took the baseline** (same input size, same stage, cold or warm the same way, same sample count). A cold baseline against a warm result is not a result.
- **Faster beyond noise: keep. Inside noise, or worse: revert.** A neutral change is a revert: it costs maintenance and bought nothing.
- **A speedup that needs a test changed is a regression** until the test change is justified on its own.
- **Keep a short ledger of tried and reverted ideas** (idea, baseline to result, verdict, why) in the PR description or the tracker issue, so the same dead idea is not tried again. Not a committed file.

## DynamoDB
- **Over-fetching:** `Scan`, a `Query` with a filter expression that discards most rows (the filter runs after the read and still costs the read), a full item read when a projection or a GSI would do. Fix by a better key or GSI, not a bigger limit.
- **Hot partition:** one partition key taking most writes or reads shows as throttling while the table looks idle. Fix the key design (spread or shard), not the capacity.
- **N+1:** a loop of `GetItem` calls per row. Use `BatchGetItem` (it can return unprocessed keys; retry them), or read one `Query` range. A cross-module read goes through the composed-view rule, not a loop over another module's repo.
- **Unbounded reads:** a list read with no limit or no pagination bound. Paginate to a stated cap.
- **Cache only what is expensive to produce and read far more than it changes.** Name the staleness window and what invalidates it; a cache key omits no input the response depends on (tenant, user, locale).

## Lambda
- **Cold start:** the cost is bundle size and work at module scope. Check what is imported at the top level and what the entry runs before the first request (SDK clients, secret reads, schema compilation); lazy-load what not every invocation reaches (`lazy-secret.md`). Measure cold and warm separately.
- **Memory is the CPU dial:** a function that is CPU-bound can be cheaper and faster at a higher memory size; measure duration and cost at two sizes before changing it.
- **Concurrency:** a burst can exhaust account or reserved concurrency and throttle unrelated functions. Do not raise a limit to hide a slow downstream; find what holds the invocations.
- **Fan-out cost:** an event that triggers N invocations that each read the same data is N reads; read once and pass it, or batch.

## Guard
Guard the number the user feels or the bill moves on, not every number: a latency percentile on the endpoint, the DLQ age, a duration or cost line per function. Where the repo has no such check, say so in the PR; do not add a new script for it (`leo-product-eng-coding-principles`).

## Red flags
- An optimisation PR with no baseline number.
- A "fix" that raises concurrency, capacity or a limit without naming what is slow.
- A cache with no staleness window.
- A read added inside a loop.
