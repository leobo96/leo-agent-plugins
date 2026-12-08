# Preregistered evals for a skill change

Distilled from gstack (MIT) `eval-plan`; a rewrite, not a copy. Use when a claim like "this skill helps" needs evidence, especially before paying for a model run.

0. **Name the decision first:** what we do differently for each way the result could come out. If no result changes what we do, do not run it. A small question gets a quick look (capped spend and a day) that publishes no number and ends in `proceed`, `revise` or `kill`. A counted run that publishes a number or justifies a cut follows the steps below; a large paid run first passes a cheap smoke check (the part under test is used unprompted on at least half the tasks, and the baseline is below ~75%, so there is room to improve).
1. **Preregister before any priced call:** bars (the lesson sought and per-metric pass bars), decisions (one `if <result>: <action>` line per outcome, at least two with different actions), arms (identity, settings, per-item cost), comparison (with a no-skill arm when a skill stack is under test), scoring (judge or none, agreement, paired comparison, interval, minimum detectable difference), pilot, cost cap, decoys (inputs the scorer must reject), stop rules, held-out exposure.
2. **Dry run at zero cost** on development rows to prove the pipeline handles the real input shapes and to print a price table.
3. **Priced pilot** of about three items per arm, settled against the invoice, extrapolated with an error band; only then ask the owner to approve the full run.
- Preregistered text is frozen once the pilot starts; changing a bar, arm, decoy or stop rule after a priced call is a new eval.
- Held-out sets are never read, pasted into a prompt or summarized by the planner.
- A reservation the budget refuses ends the step: never retry to make room or split a call under the cap. An unattended run records the approval as a pending gate and never approves spend itself.
- Never publish a bar in the same change as its result (the bar may have been set after the outcome); a null result gets one "why null?" pass (was the part used, did the task fit, was there power, does the current model do it without the part) before keep, fix or cut.
