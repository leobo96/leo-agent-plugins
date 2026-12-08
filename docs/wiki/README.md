# leo-agent-plugins wiki

Curated from `docs/raw_sources/` and the plugins' own skills and agents. Read top to bottom the first time; each page opens with a one-line TL;DR.

## Concepts
1. [Org model](concepts/org-model.md): who does what, and who talks to whom.
2. [Policy and mechanism](concepts/policy-and-mechanism.md): how a skill is shaped, and why.
3. [Repo vocabulary](concepts/repo-vocabulary.md): how generic skills learn a repo's facts.
4. [Harness portability](concepts/harness-portability.md): capability words, two manifests, the guard contract.
5. [How the repo evolved](concepts/how-the-repo-evolved.md): from one plugin to twelve roles.

## Domains
1. [Tech lead and routing](domains/tech-lead-and-routing.md): tiers S, M, L and the agent budget.
2. [Product team](domains/product-team.md): PM, design, engineering and their reviewers.
3. [Platform and release](domains/platform-and-release.md): gates, merge verdicts, ship, promote, back-port.
4. [Quality and security](domains/quality-and-security.md): QA and security sign-off.
5. [Product ops](domains/product-ops.md): error triage, Dependabot, hotfixes, support articles.
6. [DevEx](domains/devex.md): improving the agents and the codebase.
7. [Docs, wiki and shared skills](domains/docs-and-shared-skills.md): constitution, soft skills, librarian.

## Infrastructure
1. [Guard hooks](infrastructure/guard-hooks.md): what is blocked or asked, and when.
2. [Lint and enforcement](infrastructure/lint-and-enforcement.md): Grit rules and the enforcement map.
3. [Setup, settings and prerequisites](infrastructure/setup-and-prerequisites.md): preparing a repo.
4. [Tests, evals and releasing](infrastructure/tests-evals-and-releasing.md): the one gate and the release steps.
