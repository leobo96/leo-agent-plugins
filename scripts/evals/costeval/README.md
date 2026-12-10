# costeval

Headless before/after harness for the `leo-ctpo` orchestrator prompt: cost and rule-following per task.

```bash
python3 scripts/evals/costeval/make-arms.py <before-ref> <after-ref>   # builds arms/before and arms/after
mkdir -p scripts/evals/costeval/out
EVAL_CAP=5 python3 scripts/evals/costeval/all.py                       # resumable; stops at EVAL_CAP (USD)
```

- **Arms:** the `leo-ctpo` agent body plus the `flow` playbook reference (`tiers`, `agent-budget` and `review` at refs before the merge) at each ref, used as the system prompt.
- **Runs:** `claude -p` on Sonnet 5.5, 3 turns max, 4 reps per case and arm, per-run cap $0.30. Results land in `out/` (ignored).
- **Cases:** `cases.json`, 7 synthetic tasks (tier S, M low and high risk, L, red test, research fan-out). Add cases there.
- **Grading:** programmatic from the step trace: reply opens with the right `Tier X`, no subagent before the budget question, no edit before the go-ahead at tier L and for bugs, tier S stays lean, and whether "Implement myself" is the first budget option.

First result (`ef9a874a` vs `aebabb5a`, 56 runs, $1.20): mean cost per run $0.0206 vs $0.0221 (inside the noise), tier and safety rules held 4/4 in both arms, "Implement myself" listed first in 8/8 listings after vs 1/11 before.

Limits: 3 turns never reach the tier M review step, so review-on-risk is not measured; the `Limits` line is not tested; `AskUserQuestion` does not fire headless, so the budget question shows as prose; 17 of 56 runs hit the turn cap exploring an empty folder. Measuring real cost per task needs a fixture repo and multi-turn runs.
