---
name: leo-constitution-engineer-roles
description: Use when the user asks about product engineer vs platform engineer roles, what each does, or how work is divided between them in the AI engineering platform model.
---

# Engineer roles: product vs platform

Source: Zach Lloyd introduces both terms at about 6:55 in his video, in the "Product engineers and platform engineers" section. He doesn't give formal definitions; the text below is a paraphrase of what he says.

## Product engineer

Product engineers are still responsible for building useful things for customers. They build features, fix bugs, and do product engineering.

The difference is that they do this work **through the platform**: they put work into it from the tools they already use, such as Slack, Linear or Jira, and GitHub PR comments. All of that work lands in one central place where it is recorded.

In this repo, the product engineer lane runs, with the owner of each step:
- **Ideate and plan:** idea → PRD → tracker work (the `pm` dependency, `leo-product-pm-*`)
- **Design:** canvas specs, flows, prototypes (`leo-design`, reviewed by the `design-reviewer` dependency)
- **Build:** backend and frontend code (the `eng` dependency, `leo-product-eng-*`, reviewed by the `eng-reviewer` dependency)
- **Verify:** test conventions, CI failures, bug-fix checks, sign-off (the `qa` dependency, plus the `security` dependency for risky changes)
- **Operate and support:** error triage, Dependabot, hotfix, support articles, analytics audit (the `product-maintain` and `analytics-tracking-audit` dependencies)

the `ctpo` dependency sizes the change and routes it down this lane; the `head-of-product` dependency can carry a slice of it end to end.

## Platform engineer

Lloyd calls platform engineering "a second kind of engineering". It is the work of making the platform itself better. The people doing it may be a platform team or ordinary engineers who get good at this.

Their tasks include:
- Improving skills
- Setting context
- Changing the model mix

Lloyd says this work becomes more important as engineers build and improve **"the system that actually builds the software"**.

Later he says the platform engineer or manager is the person who looks at productivity across the team. They watch:
- How automated the platform is
- Cycle time (DORA metrics)
- Spend
- LLM-judged scores on agent runs

They also use the **self-improvement loop**, in which agents propose pull requests to change the platform definition. The platform definition is stored in code.

In this repo, the platform engineer lane runs, with the owner of each step:
- **Improve the platform:** skills, rules, context, model mix, enforcement, session prompt audit (the `dev-ex` dependency, reviewed by the `reviewer` dependency)
- **Codebase health:** monorepo health check, repo declutter (the `monorepo-health-check` dependency, the `repo-declutter-cleanup` dependency)
- **Infrastructure and release tooling:** SST stage ops, persisted schema migration, release and promotion pipelines (the `platform` dependency)
- **Docs and wiki:** source-of-truth docs governance (the `docs-governance` dependency)

## Shared

Some work is reusable by both roles:
- Preflight checks (the `preflight-checks` dependency)
- Spec-driven build (the `eng-coder-spec-driven` dependency)
- Test architecture (the `test-architecture-rules` dependency)
- Pre-PR gate (the `pr-hygiene-gate` dependency)
- Ship PR (the `ship` dependency)
- Promote (the `promote` dependency)

The user-invoked commands in `plugins/leo-admin-commands/commands/` set `disable-model-invocation: true`.

## Key distinction

The product engineer builds customer-facing features and fixes bugs through the platform. The platform engineer makes the platform itself better — improving skills, setting context, changing the model mix, and watching productivity metrics across the team. They are separate lanes that meet only in the Shared skills: the platform engineer does not do product work, and the product engineer does not manage platform infrastructure.
