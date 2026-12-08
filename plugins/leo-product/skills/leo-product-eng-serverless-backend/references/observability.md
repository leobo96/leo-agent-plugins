# Observability when building a feature

Adapted from addyosmani/agent-skills `observability-and-instrumentation` (MIT); rewritten for the Logger port, the handler wrapper and the error-reporting vendor. It adds the build-time step. It does not change the logging rules in `lambda-handlers.md` (static messages, level = should a human look, one aggregate log per loop): those win on conflict.

## Before writing the feature
1. **Write 2-4 questions on-call will ask** ("what fraction of imports fail, and why?", "is the vendor slower than usual?", "did this event get processed once?"). Every signal you add answers one of them; with no question, add nothing.
2. **Pick the signal per question:** an aggregate log or error report says why one case failed; a metric says how often; a trace says where time went. Do not log to make up for a missing metric.

## While writing it
- **Carry the correlation id across every boundary:** HTTP request, queue or event message metadata, scheduled invocation. Check how the handler wrapper and the event envelope carry it today and reuse that; if a hop drops it, that is a finding, not something to re-derive downstream.
- **Name the entry point when one job has several triggers** (cron, replay endpoint, manual run, event). A correlation id says which run, not which path started it. Set the field where the run starts and propagate it with the id.
- **No PII or secrets in logs, error extras, trace tags or analytics properties.** Allowlist the fields you send; never pass a whole request body, an entity or a vendor payload. Ids only.
- **Metric labels come from small fixed sets** (route template, status class, vendor name). Never a user id, email, raw URL or error text as a label: that goes in the log or the error context.
- **Latency is read as percentiles (p95, p99), never an average.**

## Alerts
- **Alert on what users feel, not on causes:** error rate, failing journey, queue or DLQ age. CPU, memory or one retry is a dashboard.
- **Every alert is actionable and has a three-line runbook:** what it means, the first query or place to look, who to escalate to. An alert answered by "ignore, it self-heals" is deleted.
- **Two severities:** page (users hurt now) and ticket (degraded, fix this week). A DLQ with messages and no age limit is a ticket; one whose oldest message passes the vendor's redelivery window is a page.
- **A runbook is updated when an incident that used it closes.**

## Verify the telemetry before calling it done
On a personal stage: force the failure, find it in the error tool by the correlation id, and check the fields are structured and the PII rule holds. Fire each new alert once and confirm it reaches the channel and the runbook link works. A feature whose induced failure cannot be located without reading the source is not done.

## Red flags
- A feature with retries, queues or vendor calls and no new telemetry and no stated on-call question.
- A log sink fed by several entry points with nothing naming which one wrote a line.
- An alert on CPU or memory with no alert on the user-facing error rate.
- A DLQ nobody is alerted on.
