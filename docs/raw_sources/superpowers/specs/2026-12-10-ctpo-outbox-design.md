# ctpo outbox: one place decides what leaves the repo (design)

Status: draft for approval. Nothing is built.

## Intent
Permissions for outside systems (Linear, Intercom, Sentry) are defined in two places today: each agent's `tools:` line (built-in tools only, 14 different lists) and each adapter's `allowed-tools` (read-only tools pre-approved). Nothing says which agent may change what outside; every write prompts the person, whichever agent made it. The person wants one place that decides: `leo-ctpo` receives the prompt, is the only caller of the adapters, and the agents below it ask it for information and for outside changes.

## Goals
- Role agents hold no outside tool and no adapter skill's tools; only `leo-ctpo` calls adapters.
- `leo-ctpo` decides each outside write and keeps a log of them; the person is asked only for unusual ones.
- Roles keep their reporting line: they hand their wishes up in the report they already must send.
- A skill run directly by the person in the main session keeps working as today.

## Non-goals
- No live relay (an agent calling `leo-ctpo` mid-run): the harness has no subagent-to-parent call.
- No new service or hook; no change to how the vendor is chosen (the repo's vocabulary key) or to the ports and adapters.
- No per-agent permission file for built-in tools (Read, Edit, Bash); that is a separate question.

## Anti-goals
- Silent outside writes. Every write is either logged or prompted.
- `leo-ctpo` becoming a bottleneck for repo reads: only outside systems go through it.

## Approaches
- **A. Outbox (chosen).** Agents get outside data in the brief and return requested outside changes in their report; `leo-ctpo` applies them. No mid-run asking.
- B. Hook gate: agents call adapters, a `leo-guardians` hook enforces a per-agent allow list. Works mid-run, but is a fixed list, not `leo-ctpo`'s judgement.
- C. Live relay: closest to the drawing, impossible with the current harness.

## Design (A)
1. **Brief carries outside data.** Before dispatching a role, `leo-ctpo` reads what the task needs through the port (`tracker`, `support-inbox`, `error-monitor`) and puts it in an `Outside data` section of the brief (for example the parent issue). The role works from it.
2. **Report carries outside requests.** A role's report gets an `Outside requests` section, one line per change: port, operation (the port skill's operation names), target, the content, the reason. A role that needs data it was not given returns a question instead of guessing; `leo-ctpo` re-dispatches it with the answer.
3. **`leo-ctpo` applies.** For each request it checks that the operation is a write the brief allowed, calls the adapter, and appends the result to an `Outside writes` log in its report to the person (agent, operation, target, outcome).
4. **Who is asked.** `leo-ctpo` decides ordinary requests (status move, comment, create or edit of an issue the brief named). The person is asked, with the requesting agent named, for unusual ones: any delete, a bulk set (more than 5 changes in one run), a target the brief did not name, or a port the repo has no adapter for.
5. **Permissions.** Role agent files and role skills carry no `mcp__` tool and no `allowed-tools` for outside tools; only the adapter skills keep them, loaded by `leo-ctpo`. A test fails if a role agent or role skill names an outside tool.
6. **Direct use.** Role skills describe the outside step by operation name. When `leo-ctpo` dispatched the agent, the step becomes a request; when the person runs the skill in the main session, the skill calls the port as it does today.
7. **Who changes.** `leo-ctpo` (brief and apply steps, log format), the three role skills that use ports (`leo-product-pm-create-tracker-issue`, `leo-product-pm-prd-to-tracker-work`, `leo-prod-ops-write-support-articles`), the report line in agents that use them, `docs/raw_sources/adapters.md`, and one test.

## Constraints
- Registry rules hold: role plugins name the port alias only; `leo-adapters` stays independent.
- Every changed dependencies skill or agent bumps its plugin patch version; `leo-ctpo` minor.
- Docs go in `docs/raw_sources/`; the suite stays green.

## Left to the builder
Exact wording of the two report sections, whether the log lives in the final reply or a file under the run's notes, the bulk threshold if 5 proves wrong, and the test's exact pattern.

## Calls I made (check these)
- Bulk threshold of 5 and the list of "unusual" cases.
- `Outside data` and `Outside requests` as section names.
- Direct-use mode stays as today (dual mode) rather than forbidding direct calls.
- Built-in tool permissions (Bash, Edit) are out of scope.
