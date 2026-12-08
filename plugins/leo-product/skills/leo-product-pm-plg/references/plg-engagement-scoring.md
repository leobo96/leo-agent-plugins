> Vendored from the `plg` third-party skill (upstream repo not identified, licence unverified); upstream author and license apply.

# Engagement Scoring

From *Product-Led Growth* (Wes Bush) — Engagement & Churn chapters.

## Why Score Engagement

"If you can't measure it, you can't manage it." — Peter Drucker

Engagement scoring transforms vague "are users active?" into a quantifiable metric that enables:
- Identifying at-risk users before they churn
- Scoring accounts for prioritization
- Comparing cohorts objectively
- Triggering automated interventions

## 5-Step Process

### Step 1: Define Engagement Events
List every unique activity a user can perform in the product. Be specific:
- Not "used feature X" → "created a report", "shared a report", "exported a report"
- Include both breadth (how many features) and depth (how intensely)

### Step 2: Track Events
Instrument analytics for every event. Each event should capture:
- User/account identifier
- Timestamp
- Event properties (what specifically was done)
- Context (where in the product, which plan, etc.)

### Step 3: Weight Events by Impact
Not all events are equal. Weight by:
- **Value delivered:** Does this event correlate with retention?
- **Effort required:** Higher-effort actions signal deeper engagement
- **Frequency expectation:** Daily events weighted differently from monthly events
- **Revenue correlation:** Events that predict upgrades get higher weight

Example weighting:
| Event | Weight | Rationale |
|-------|--------|-----------|
| Created report | 5 | Core value action |
| Shared report | 8 | Social proof + value realization |
| Invited team member | 10 | Expansion signal |
| Viewed dashboard | 1 | Passive consumption |
| Exported data | 3 | Value extraction |

### Step 4: Normalize Scores
Raw scores vary wildly across users. Normalize using:
1. **Winsorizing:** Cap extreme outliers (e.g., top/bottom 5%)
2. **Exponential function:** Apply curve to distribute scores meaningfully
3. Result: 0-100 score where 50 = median engagement

### Step 5: Apply Scores
Use engagement scores to:
- **Rank users:** Identify champions, at-risk, and dormant segments
- **Score accounts:** Aggregate user scores to account level
- **Product-wide score:** Track overall product health over time
- **Compare cohorts:** New vs old, free vs paid, by acquisition channel
- **Trigger actions:** Low score → re-engagement email, High score → upgrade prompt

## Integration with PLG

Engagement scoring feeds directly into:
- **Churn prevention:** Low scores trigger intervention before cancellation
- **Upgrade timing:** High scores signal readiness for paid conversion
- **Onboarding validation:** Compare scores of users who completed onboarding vs those who didn't
- **Feature prioritization:** Features that move engagement scores up get priority
