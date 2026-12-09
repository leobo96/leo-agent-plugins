# Product team

Six agents and 37 skills turn an idea into a decided PRD, tracker issues, designs and code. Each output is checked by its own reviewer, and the head of product is the only channel between them.

## What it does

The product team is where features are decided and built. The PM turns an idea into a written decision and tracker work. The designer specifies screens, flows and motion on a canvas, never in production code. The engineer implements backend and frontend code to the repo's conventions. Each of them has a reviewer that oversees the work without being a step after it. The head of product directs them all and is the only one they report to.

## How it is built

| Role | Owns | Skills |
|---|---|---|
| PM | Ideas, PRDs and tracker work; never code | 5 |
| PM review | PRD quality, with findings graded P0 to P3 | 2 |
| Designer | Canvas specs, prototypes, journeys, motion, UX rules | 9 |
| Design reviewer | Critique, scores, and whether a design is ready | 1 |
| Engineer | Backend and frontend implementation, plus the pre-launch sweep | 17 |
| Eng reviewer | Convention audit and frontend load speed | 2 |

The head of product has no skills of its own. It acts as any role above and loads that role's skills before acting. All skill names start with `leo-product-` followed by the role, so the PM's skills are `leo-product-pm-*` and the designer's are `leo-product-design-*`.

Backend modules follow DDD and CQRS with constructor injection: aggregates, serializers, repositories, and command and query handlers. The serverless glue is Lambda, SST, Hono and DynamoDB, which is queried and never scanned. The frontend is React 19, TypeScript and Tailwind, with TanStack Query for the API layer, Storybook stories, and routing rules for TanStack Router and the Next.js Pages Router.

The five roles do not know each other: they cite one another only in plain words ("the coder", "the eng reviewer") and report only to the head of product. The plugin depends only on leo-constitution and leo-soft-skills. Rules from other workers, such as QA's test layers or platform's git checks, arrive in the manager's brief and are not named here.

The rules assume a few small shared utilities exist, such as a money primitive, a logger port and test providers. Setup installs them from templates.

## Flows

### Idea to tracker
1. The PM writes a PRD page with a decisions tab from the idea.
2. Optionally, prototypes go to a vote.
3. The PM turns the PRD into milestones and issues.
4. PM review grades the result.

### Design to code
1. The designer writes a canvas spec or a journey flow.
2. The design reviewer audits it.
3. The engineer implements it, spec first, running the narrow checks.
4. The eng reviewer audits the diff against the conventions, and QA signs off.

### A role needs another rule
1. The engineer must write a test and its skill only says "follow the test strategy".
2. The head of product reads in the tech lead's brief which QA skill the test strategy is.
3. If the brief does not name it, the test is written with the local rules and the report flags the skipped step.

## Where the code lives

*Verify against the live tree; this may be stale.*

- `plugins/leo-product/agents/`: the six agents
- `plugins/leo-product/skills/`: the 37 skills, including `leo-product-eng-pre-launch-sweep` and `leo-product-dependencies`
- `plugins/leo-product/evals/`: trigger cases for each skill
- `docs/raw_sources/skills.md`: the skill list
