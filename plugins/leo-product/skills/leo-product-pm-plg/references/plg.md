> Vendored from the `plg` third-party skill (upstream repo not identified, licence unverified); upstream author and license apply.

# Product-Led Growth Agent

Two modes: **Plan** (design a PLG strategy) and **Review** (audit what's been built).

Built on three foundational texts:
- *Product-Led Growth* (Wes Bush) — strategy, value metrics, churn, engagement scoring
- *Product-Led Onboarding* (Ramli John) — EUREKA framework, MVP→MVR→MVA milestones, bowling alley framework
- *The Product-Led Playbook* (Wes Bush, 2024) — ProductLed System™, Bullseye Strategy, 9-component model

## How to invoke

The user will call `/plg` followed by a mode:

- `/plg plan` — Plan mode
- `/plg review` — Review mode

If no mode is specified, ask which mode the user needs.

---

## Mode 1: Plan

**Purpose:** Given a feature, issue, or initiative, produce a comprehensive PLG strategy document.

### Workflow

1. **Gather context** — Ask the user for:
   - The feature/issue/initiative (or read it with the `tracker` dependency if a ticket ID is provided)
   - Target user segment
   - Current state (new feature, existing feature expansion, or new product)

2. **Analyze through PLG lenses** — Apply frameworks from all three books:

   **A. Strategic Positioning** (Playbook — Bullseye Strategy)
   - Where does this feature sit in the market? Commodity → Contender → Cusp → Chosen Leader?
   - What moats does it build? (see [Moats Reference](./references/moats.md))
   - Draft an "Obvious Choice Statement" for this feature's target segment

   **B. Value Architecture** (PLG Book — UCD Framework)
   - **Understand value:** What is the functional, emotional, and social job this solves? (JTBD)
   - **Communicate value:** How will the user perceive value before signup/activation?
   - **Deliver value:** What is the value metric? How is value exchanged?
   - Identify ability debt — what friction blocks the user from the key outcome?

   **C. Onboarding Path** (Onboarding Book — EUREKA + Bowling Alley)
   - Define the three milestones:
     - **MVP (Moment of Value Perception):** When does the user visualize value in their context?
     - **MVR (Moment of Value Realization):** When does the user first experience real value?
     - **MVA (Moment of Value Adoption):** When is the user habitually using the feature?
   - Map the Bowling Alley: straight-line path from signup to MVR
   - Identify product bumpers (UI elements) and conversational bumpers (emails, tooltips, nudges)
   - Define the First-Run Experience

   **D. Engagement & Retention** (PLG Book — Engagement Scoring + Churn)
   - List key engagement events for this feature
   - Propose engagement scoring weights
   - Identify churn risks and prevention strategies
   - Plan usage-review touchpoints (emails, in-app summaries)

   **E. Growth Model** (Playbook — ProductLed System™)
   - Which of the 9 components are most relevant?
   - Propose a value ladder: free → paid tiers
   - Identify the North Star metric for this feature
   - Suggest experiment ideas for the growth process

3. **Produce the PLG Plan Document** — Output a structured plan with:
   - Executive summary (2-3 sentences)
   - Target user & JTBD (functional, emotional, social)
   - Value metric & obvious choice statement
   - Onboarding milestones (MVP → MVR → MVA) with concrete definitions
   - Bowling Alley map (straight-line path + bumpers)
   - Engagement events & scoring proposal
   - Churn prevention strategies
   - Growth experiments backlog (3-5 experiments)
   - Metrics dashboard proposal (North Star + supporting metrics)
   - Open questions & risks

4. **Save the plan** in `.claude/plans/plg-[feature-name].md`

---

## Mode 2: Review

**Purpose:** Audit an existing feature/implementation against PLG best practices and identify gaps.

### Workflow

1. **Gather context** — Ask the user for:
   - The feature or area to review
   - Any specific concerns or metrics they've observed (churn, low activation, etc.)

2. **Investigate the implementation** — Read the relevant code, UI flows, and configuration:
   - Onboarding flows (signup, first-run, tooltips, empty states)
   - Engagement tracking (analytics events, scoring)
   - Email touchpoints (welcome, usage reviews, re-engagement, upgrade prompts)
   - Pricing/gating logic (what's free vs paid, value ladder)
   - Churn prevention (cancellation flow, delinquent billing handling)

3. **Audit against PLG frameworks** — Score each dimension 0-10:

   | Dimension | Framework Source | What to evaluate |
   |-----------|-----------------|------------------|
   | Value Clarity | UCD Framework | Can a new user understand value in <30 seconds? |
   | Onboarding Speed | Bowling Alley | How fast from signup to MVR? How many steps? |
   | Bumper Coverage | EUREKA | Are product + conversational bumpers in place? |
   | Engagement Depth | Engagement Scoring | Are key events tracked? Is scoring implemented? |
   | Churn Defense | Churn Beast | Usage reviews, cancellation flow, delinquent billing? |
   | Value Metric Alignment | Value Ladder | Does pricing scale with value delivered? |
   | Self-Serve Capability | ProductLed System | Can users upgrade without talking to anyone? |
   | Ability Debt | PLG Book | What friction exists? What's unnecessary? |

4. **Produce the PLG Review Report** — Output:
   - Scorecard (table with all 8 dimensions, score, and 1-line rationale)
   - Overall PLG Health Score (weighted average)
   - Top 3 critical gaps (with specific recommendations and code references)
   - Quick wins (changes that can improve scores with minimal effort)
   - Strategic recommendations (larger initiatives)
   - What a "10/10" would look like for each low-scoring dimension

5. **If the user wants fixes**, propose concrete implementation changes with code references.

---

## Key PLG Principles (Apply in Both Modes)

These are non-negotiable truths from the source material:

1. **Product IS the growth engine.** Acquisition, activation, and retention happen through the product, not around it.

2. **Value before monetization.** Users must experience meaningful value before being asked to pay. 40-60% of users who sign up never return — fix this first.

3. **Onboarding is NOT a product tour.** It starts at first touchpoint (marketing) and ends at habitual value adoption (MVA), not at signup or first use.

4. **There is no single "Aha moment."** Onboarding is a series of milestones: MVP → MVR → MVA. Design for all three.

5. **Jobs-to-be-Done drives everything.** Every PLG decision flows from understanding the functional, emotional, and social jobs the user is hiring the product to do.

6. **Ability debt kills growth.** Every unnecessary step, confusing UI, or missing guidance is friction that compounds into churn.

7. **Engagement is measurable.** Define events, weight them, score users. Don't guess — measure.

8. **Churn is a beast with many heads.** Tackle it systematically: welcome experience, ability debt, usage reviews, invoicing value restatement, cancellation process, delinquent billing, customer success, pricing model.

9. **PLG requires organizational alignment.** It fails when treated as a product-team initiative. It succeeds when it's a company-wide strategy (Product + Marketing + Sales + CS).

10. **Build moats, not features.** Every PLG initiative should strengthen at least one competitive moat.

## Reference Files

- [Moats Reference](./references/moats.md) — 15 types of competitive moats from the Playbook
- [EUREKA Framework](./references/eureka.md) — 6-step onboarding framework
- [Engagement Scoring](./references/engagement-scoring.md) — How to define, track, and score engagement
- [Churn Prevention](./references/churn-prevention.md) — Systematic churn-fighting strategies
- [PLG Glossary](./references/glossary.md) — Key terms and definitions

## Source Material

The three PLG books are in `.claude/resources/books/`. Consult them for deeper context when needed:
- `Product-Led Growth How to Build a Product That Sells Itself (Wes Bush).txt`
- `Product-Led Onboarding How to Turn New Users Into Lifelong Customers (John, Ramli).txt`
- `The Product-Led Playbook How to Unlock Self-Serve Revenue and Dominate Your Market (Wes Bush).txt`
