# Vet a performance number

Distilled from gstack (MIT) `benchmark` (its seven questions derive from pstack's benchmark checklist, Lauren Tan, MIT); a rewrite, not a copy. A performance number is a claim; test it before anyone acts on it. Answer each question from a run, never from reading code. A one-run ballpark the user asked for is allowed: say it is one run and still answer 4 and 7.

Before running, write the sentence you expect to ship ("LCP 1.6 s to 1.1 s at the median on the dashboard") and read what the script times, counts and ignores. On a busy machine, interleave the two sides and say so.

1. **Why not double?** Name the limiter: the one resource or stage the time goes to (a core at 100%, a 3 MB script parse, a serialized request chain, link bandwidth). Profile in an unreported run. A change that did not move the number has a limiter that explains it.
2. **Was it tuned?** Both sides run as production runs (production build and flags, same data, realistic cache state, same versions). A side on defaults compares configurations, not implementations.
3. **Did it break a limit?** Do the arithmetic. Removing a piece that took 10% of the run makes it at most ~11% faster; a result past a limit measured a cache, a no-op or a bug.
4. **Did it error?** Count failures, timeouts, retries and non-success responses and check the output is right. Rejections are fast, retries are slow.
5. **Does it reproduce?** At least 5 runs per side, alternating A, B, A, B. Report median and range; a gap inside the run-to-run variation is no difference.
6. **Does it matter?** Put the micro number beside the end-to-end path a user waits on, with realistic data and concurrency, as a share of the whole.
7. **Did it even happen?** Confirm the work ran inside the timed region (the request reached the server, the frame painted). Lazy code and timeouts produce numbers for work that never ran.

## Regression thresholds against your own baseline
- Timing: over +50% or +500 ms absolute is a regression; over +20% a warning.
- Bundle size and total transfer: over +25% a regression; over +10% a warning. Request count: over +30% a warning.
- A delta smaller than either side's spread (max minus min) is no measurable difference. Negative deltas are improvements.
- Compare against your baseline, not absolutes: 2000 ms is fine for a dashboard and bad for a landing page. Bundle size is the leading indicator (deterministic); load time varies with the network. Third-party scripts are context: flag them, recommend first-party fixes. Missing LCP is recorded as missing, not 0.

## Report
Lead with the verdict (faster, slower, no measurable difference, inconclusive), then the number with unit, run count, range and limiter ("median of 7 alternating runs per side, range 1.0 to 1.2 s, bound by hero image decode"). Inconclusive when a difference is claimed with no named limiter, a side ran untuned, or questions 4 and 7 went unanswered. A PR body carries one primary number; the runs go in the report file.
