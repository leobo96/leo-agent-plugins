# Debugging and verification execution

Command mechanics behind the `leo-qa-debug-bug-fix-verification` policy. `SKILL.md` carries the iron law, hypotheses-before-edits and verification standards; this file carries the exact shell invocations referenced in the verification standards.

## Proof is a command

Never claim something "doesn't exist" or "is still used" without running the query or a repo-wide grep. Paste that exact command verbatim in the final answer (a fenced block), never only a description of what you searched.

## Secrets / SSM

Before concluding a parameter is missing:
1. Confirm the account and region: `aws sts get-caller-identity`
2. Print the exact path queried

## Log store

Check any log question (prod tickets, staging, a suspected backend warning) in the `Log store` before the `Error monitoring` tool, with prod data early and unprompted; its logs only hold what the backend forwards, so an empty result there proves nothing.

## Measure CPU

Measure CPU, not wall time, for a perf change: a CI runner has about 2 slower cores, so a laptop mispredicts it. Time `user+sys` before and after, and scale by one real CI run.

## Validate a counter against raw output

Validate a counter against raw output before reporting it: a count identical across rows is counting the wrong thing (75 unused-suppression warnings read as plugin hits).

## New HTTP route

A new HTTP route is not done until called over HTTP on a deployed stage; a `{"message":"Not Found"}` 404 is the API Gateway, not the app.

## Never read exit code through pipe

Never read an exit code through a pipe or trailing `echo` (`plugins/leo-constitution/hooks/guards/leo-guard-test-invocation.sh`): a masked exit is a false "verified".

## Validated counter

A report that says "done" lists, in the same message, everything planned but skipped, deferred or left on purpose, with counts. Never present a partial pass as the whole one: the user reads "done" as every row of the plan applied, and finds the gap only when a number does not match.
