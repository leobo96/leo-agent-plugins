# Product team (leo-product)

**TL;DR:** six agents and 35 skills turn an idea into a decided PRD, tracker issues, designs and code, each output checked by its own reviewer, with `leo-head-of-product` as the only channel between them.

## What it does

The product team is where features are decided and built. The PM turns an idea into a written decision and tracker work. The designer specifies screens, flows and motion on a canvas, never in production code. The engineer implements backend and frontend code to the repo's conventions. Each has a reviewer that oversees the work without being a step after it. The head of product directs them and is the only one they report to.

## How it is built

| Role | Owns | Key skills |
|---|---|---|
| `leo-pm` | idea → PRD → tracker; never code | `…-pm-idea-to-prd`, `…-pm-prd-to-tracker-work`, `…-pm-create-tracker-issue`, `…-pm-plg`, `…-pm-email-practices` |
| PM review (skill) | PRD quality, P0–P3 findings | `…-pm-reviewer`, `…-pm-reviewer-prd-review` |
| `leo-design` | canvas specs, prototypes, journeys, motion, UX rules | `…-design-canvas-spec`, `…-design-ui-prototype-design`, `…-design-user-journey-flow-design`, `…-design-ux-rules`, `…-design-visual-foundations-rules`, `…-design-color-rules`, `…-design-typography-rules`, `…-design-ui-motion-rules`, `…-design-ui-copy-rules` |
| `leo-design-reviewer` | critique, scores, "is it ready" | `…-design-reviewer-critique-review` |
| `leo-eng` | backend and frontend implementation | `…-eng-coder-spec-driven`, `…-eng-coding-principles`, `…-eng-typescript-rules`, `…-eng-zod-schema-rules`, `…-eng-ddd-cqrs-backend`, `…-eng-serverless-backend`, `…-eng-react-component-rules`, `…-eng-frontend-api-layer`, `…-eng-app-routing-rules`, `…-eng-security-rules` and more |
| `leo-eng-reviewer` | convention audit, frontend load speed | `…-eng-reviewer-convention-audit`, `…-eng-reviewer-frontend-load-speed` |
| `leo-head-of-product` | the hub; acts as any role above | loads the role's skills before acting |

(`…` stands for `leo-product`.)

- **Backend style.** Modules follow DDD and CQRS with constructor injection: aggregates, serializers, repositories, command and query handlers. Serverless glue is Lambda, SST, Hono and DynamoDB (query, never scan).
- **Frontend style.** React 19, TypeScript and Tailwind, TanStack Query for the API layer, Storybook stories, routing rules for TanStack Router and the Next.js Pages Router.
- **Prerequisites.** Rules assume small shared utilities exist (money primitive, logger port, test providers); setup installs them from templates.

## Flows

**Idea to tracker:** idea → `…-pm-idea-to-prd` (a PRD page with a decisions tab) → optional prototype vote → `…-pm-prd-to-tracker-work` (milestones and issues) → PM review.

**Design to code:** canvas spec or journey flow → design review → implementation by `leo-eng` (spec first, narrow checks) → convention audit by `leo-eng-reviewer` → QA sign-off.

## Where the code lives

*Verify against the live tree; this may be stale.*
- `plugins/leo-product/agents/`: the six agents
- `plugins/leo-product/skills/`: 35 skills
- `plugins/leo-product/evals/`: fires and skips cases per skill
- Raw sources: `docs/raw_sources/skills.md`, `docs/raw_sources/skill-use-case-gap-analysis.md`
