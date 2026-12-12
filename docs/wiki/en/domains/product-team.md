# Product team

Eight agents and 31 skills turn an idea into a decided PRD, tracker issues, designs and code. Each output is checked by its own reviewer, and the tech lead reaches each role directly, impersonating it by default.

## What it does

The product team is where features are decided and built. The PM turns an idea into a written decision and tracker work. The designer specifies screens, flows and motion on a canvas, never in production code. The engineer implements backend and frontend code to the repo's conventions. Each of them has a reviewer that oversees the work without being a step after it. There is no single facade: the interface is the sub-role's agent, and they all report to the tech lead.

## How it is built

| Role | Owns | Skills |
|---|---|---|
| PM | Ideas, PRDs, product context and tracker work; never code | 6 |
| PM review | PRD quality, with findings graded P0 to P3 | 1 |
| Designer | Canvas specs, prototypes, journeys, motion, UX rules | 6 |
| Design reviewer | Critique, scores, and whether a design is ready | 1 |
| Prototypes | Interactive prototype builder and reviewer, with a mechanics ledger | shared |
| Engineer | Backend and frontend implementation | 15 |
| Eng reviewer | Convention audit and frontend load speed | 2 |

A caller declares an intent, for example convention audit or design critique, and the registry alias resolves it to that role's agent. Skills are its private implementation: impersonating it loads only the needed lane, spawning it loads its preload. All skill names start with `leo-product-` followed by the role, so the PM's skills are `leo-product-pm-*` and the designer's are `leo-product-design-*`.

Backend modules follow DDD and CQRS with constructor injection: aggregates, serializers, repositories, and command and query handlers. The serverless glue is Lambda, SST, Hono and DynamoDB, which is queried and never scanned. The frontend is React 19, TypeScript and Tailwind, with TanStack Query for the API layer, Storybook stories, and routing rules for TanStack Router and the Next.js Pages Router.

The roles do not know each other: they cite one another only through intent aliases ("the coder", "the eng reviewer") and report only to the tech lead, with no direct peer-to-peer edges. The plugin depends only on the registry; rules from other workers, such as QA's test layers, are reached through knowledge aliases, while other roles' capabilities resolve to their agents.

Interface design stays here, close to engineering and PM, while visual foundations, web design and slide design live in the visual library and are consumed through aliases. Product review is the visual review potentiated by the Operate lens, and when a prototype exists its reviewer exercises that same review on real states, owning the whole usability and visual score. Context is initialised in two layers: PM owns PRODUCT.md, the visual library owns DESIGN.md.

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
2. The test strategy knowledge alias resolves in the registry to the QA skill that defines it, and its sections are citable.
3. If the alias is not installed, the test is written with the local rules and the report flags the skipped step.

## Where the code lives

*Verify against the live tree; this may be stale.*

- `plugins/leo-product/agents/`: the eight agents
- `plugins/leo-product/skills/`: the 31 skills; the pre-launch sweep lives in QA as `leo-qa-pre-launch-sweep`
- `plugins/leo-product/evals/`: trigger cases for each skill
- `docs/raw_sources/skills.md`: the skill list
