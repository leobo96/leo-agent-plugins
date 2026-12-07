# Skill-to-Use-Case Gap Analysis

Mapping each flowchart use-case step to the skill that covers it, and identifying gaps where no skill exists.

## How to read

| Status | Meaning |
|---|---|
| `COVERED` | A skill exists that covers this step |
| `PARTIAL` | A skill touches this but doesn't fully own it |
| `GAP` | No skill exists for this step |

---

## Product · Ideate & Plan

| Step | Flowchart node | Skill | Status | Notes |
|---|---|---|---|---|
| Entry points | Ideate · fix · maintain | — | — | External trigger, not a skill |
| PRD creation | `leo-product-pm-idea-to-prd` | `leo-product-pm-idea-to-prd` | COVERED | From marketing idea to decided PRD page |
| Tracker work | `leo-product-pm-prd-to-tracker-work` | `leo-product-pm-prd-to-tracker-work` | COVERED | PRD page → milestones, sub-issues |

**Gap:** None in Ideate & Plan.

---

## Product · Build & Ship

| Step | Flowchart node | Skill | Status | Notes |
|---|---|---|---|---|
| Build | Build → Test conventions | `leo-product-eng-coder-spec-driven` | COVERED | Research, scope, test-first, verify and report rules shared by every coder agent |
| Test conventions | Build → Test conventions | `leo-product-qa-test-architecture-rules` | COVERED | Layer rules, result assertions (static → unit → UI) |
| Hygiene gate | Hygiene gate → Ship | `leo-product-eng-pr-hygiene-gate` | COVERED | Pre-PR hygiene gate and PR body lint (report-only) |
| Ship PR | Ship PR | `leo-platform-ship` | COVERED | Ship a PR end to end (open → merge → tracker) |
| Promote | Promote | `leo-branch-promotion-pr` | COVERED | Open draft PR between branches, verify deploy |

**Gap:** None in Build & Ship.

---

## Product · Operate & Support

| Step | Flowchart node | Skill | Status | Notes |
|---|---|---|---|---|
| Analytics | `leo-product-operate-analytics-tracking-audit` | `leo-product-operate-analytics-tracking-audit` | COVERED | Analytics plan, implement, audit; scorecard 0-10, gaps |
| Support | `leo-product-operate-write-support-articles` | `leo-product-operate-write-support-articles` | COVERED | Support-center articles for the inbox AI agent |

**Gap:** None in Operate & Support.

---

## Factory · Improve Factory

| Step | Flowchart node | Skill | Status | Notes |
|---|---|---|---|---|
| Improve skills | Upgrade agent capabilities | — | GAP | No skill dedicated to upgrading/improving agent capabilities. `leo-dev-ex-add-rule` touches this partially (add a rule bullet to a skill) but is not about improving agent capabilities broadly. |
| Set context | Shape what agents know | `leo-shared-core-agent-behavior-rules` | PARTIAL | Defines agent working style and token discipline. Covers "what agents know" partially but not broadly about setting context for the platform. |
| Change model mix | Adjust model selection | — | GAP | No skill for adjusting the model mix used by agents in the platform. |

**Gaps:** 2 (Improve skills, Change model mix)

---

## Factory · Watch Productivity

| Step | Flowchart node | Skill | Status | Notes |
|---|---|---|---|---|
| DORA cycle time | Delivery speed | `leo-product-eng-ci-failure-fixer` | PARTIAL | Diagnoses and fixes CI failures. Covers part of delivery speed but not full DORA metrics tracking. |
| Spend | Infrastructure cost | — | GAP | No skill for tracking infrastructure spend/cost. |
| LLM-judged scores | Agent run quality | — | GAP | No skill for LLM-judged scoring of agent runs. |

**Gaps:** 2 (Spend, LLM-judged scores); 1 partial (DORA cycle time)

---

## Factory · Self-Improvement

| Step | Flowchart node | Skill | Status | Notes |
|---|---|---|---|---|
| Agent PRs | Propose changes | `leo-dev-ex-add-rule` | PARTIAL | Adds a coding rule as a bullet to a skill. Related to agent-proposed changes but not framed as platform self-improvement PRs specifically. |
| Platform definition | Stored in code | — | GAP | No skill for managing the platform definition stored in code (self-improvement loop target). |

**Gaps:** 1 (Factory definition); 1 partial (Agent PRs)

---

## Factory · AI Infrastructure

| Step | Flowchart node | Skill | Status | Notes |
|---|---|---|---|---|
| AI infrastructure mgmt | Unrelated to product | `leo-platform-sst-stage-ops` | PARTIAL | CloudFormation export removal, secret fixes, full stage wipe. Covers ops but not full AI infrastructure management. |

**Gaps:** 1 partial (AI infrastructure mgmt); no full-coverage skill

---

## Shared — Both Roles

| Step | Flowchart node | Skill | Status | Notes |
|---|---|---|---|---|
| Preflight checks | Report-only | `leo-product-eng-preflight-checks` | COVERED | Report-only checks before a ticket |
| Spec-driven build | Brief → research → red | `leo-product-eng-coder-spec-driven` | COVERED | Research, scope, test-first, verify and report rules |
| Write tests | Layer rules, asserts | `leo-product-qa-test-architecture-rules` | COVERED | Static → unit → UI layer placement |
| Pre-PR gate | Typecheck, lint, review | `leo-product-eng-pr-hygiene-gate` | COVERED | Report-only pre-PR gate |
| Ship PR | Squash, cleanup, tracker | `leo-platform-ship` | COVERED | Ship a PR end to end |
| Promote | Draft PR, verify deploy | `leo-branch-promotion-pr` | COVERED | Open draft PR between branches |

**Gap:** None in Shared.

---

## Summary

| Lane | Steps | Covered | Partial | Gap | Coverage |
|---|---|---|---|---|---|
| Product · Ideate & Plan | 3 | 2 | 0 | 0 | 67%* |
| Product · Build & Ship | 5 | 5 | 0 | 0 | 100% |
| Product · Operate & Support | 2 | 2 | 0 | 0 | 100% |
| Factory · Improve Factory | 3 | 0 | 1 | 2 | 0% |
| Factory · Watch Productivity | 3 | 0 | 1 | 2 | 0% |
| Factory · Self-Improvement | 2 | 0 | 1 | 1 | 0% |
| Factory · AI Infrastructure | 1 | 0 | 1 | 0 | 0% |
| Shared | 6 | 6 | 0 | 0 | 100% |
| **Total** | **25** | **15** | **4** | **5** | **60%** |

\* Entry points is an external trigger, not a skill step.

### All Gaps (5 steps with no skill)

1. **Improve skills** (Factory · Improve Factory) — Upgrade agent capabilities
2. **Change model mix** (Factory · Improve Factory) — Adjust model selection
3. **Spend** (Factory · Watch Productivity) — Infrastructure cost tracking
4. **LLM-judged scores** (Factory · Watch Productivity) — Agent run quality scoring
5. **Factory definition** (Factory · Self-Improvement) — Factory definition stored in code

### All Partials (4 steps with partial coverage)

1. **Set context** (Factory · Improve Factory) — `leo-shared-core-agent-behavior-rules` partially covers
2. **DORA cycle time** (Factory · Watch Productivity) — `leo-product-eng-ci-failure-fixer` partially covers
3. **Agent PRs** (Factory · Self-Improvement) — `leo-dev-ex-add-rule` partially covers
4. **AI infrastructure mgmt** (Factory · AI Infrastructure) — `leo-platform-sst-stage-ops` partially covers

---

## Recommended New Skills

| New skill | For gap | Why |
|---|---|---|
| `leo-agent-capabilities-improve` | Improve skills | Upgrade agent capabilities, improve agent prompts/behavior |
| `leo-model-mix-adjust` | Change model mix | Adjust which models agents use for different tasks |
| `leo-infrastructure-spend` | Spend | Track infrastructure cost per stage/per agent run |
| `leo-agent-run-scoring` | LLM-judged scores | Score agent runs using LLM judges, track quality over time |
| `leo-platform-definition` | Platform definition | Manage the platform definition stored in code (self-improvement loop target) |

### For Partials (consider extending or new skills)

| Extend | For partial | How |
|---|---|---|
| `leo-shared-core-agent-behavior-rules` | Set context | Add context-shaping section for factory agents |
| `leo-product-eng-ci-failure-fixer` | DORA cycle time | Add DORA metric tracking, not just failure fixing |
| `leo-dev-ex-add-rule` | Agent PRs | Frame as factory self-improvement PR generation |
| `leo-platform-sst-stage-ops` | AI infrastructure mgmt | Broaden from stage ops to full AI infra management |

---

*Generated from `docs/raw_sources/use-case-flowchart.workflow.json` (archify-validated) against skills in `plugins/*/skills/*/SKILL.md`. All 51 first-party skills reviewed.*
