# Role words

Workers (product, platform, QA, security, DevEx, prod-ops, librarian) know nothing about each other. Where a skill says "the quality gate" or "the coder", it means the capability below. Name the skill or agent in the brief you give the worker that needs it.

| Word | Module | Skill or agent |
|---|---|---|
| authentication | `leo-product` | skill `leo-product-eng-better-auth` |
| backend scaffolding | `leo-product` | skill `leo-product-eng-scaffold-backend-module` |
| branch retargeting | `leo-platform` | skill `leo-platform-retarget-branch` |
| branch workflow | `leo-platform` | skill `leo-platform-git-flow-release` |
| bug diagnosis | `leo-qa` | skill `leo-qa-debug-bug-fix-verification` |
| change propagation | `leo-platform` | skill `leo-platform-backport` |
| code reviewer | `leo-product` | agent `leo-eng-reviewer` |
| coder | `leo-product` | agent `leo-eng` |
| component extraction | `leo-product` | skill `leo-product-eng-extract-components` |
| dependency update review | `leo-prod-ops` | skill `leo-prod-ops-triage-dependabot` |
| design critique | `leo-product` | skill `leo-product-design-reviewer-critique-review` |
| interface copy | `leo-product` | skill `leo-product-design-ui-copy-rules` |
| issue creation | `leo-product` | skill `leo-product-pm-create-tracker-issue` |
| launch readiness | `leo-product` | skill `leo-product-eng-pre-launch-sweep` |
| pipeline repair | `leo-qa` | skill `leo-qa-ci-failure-fixer` |
| platform operator | `leo-platform` | agent `leo-platform` |
| pr readiness | `leo-platform` | skill `leo-platform-pr-hygiene-gate` |
| pre work checks | `leo-platform` | skill `leo-platform-preflight-checks` |
| production error handling | `leo-prod-ops` | skill `leo-prod-ops-prod-error-triage` |
| promotion | `leo-platform` | skill `leo-platform-promote` |
| quality gate | `leo-qa` | skill `leo-qa-sign-off` |
| secure coding | `leo-product` | skill `leo-product-eng-security-rules` |
| security assurance | `leo-security` | agent `leo-security` |
| security gate | `leo-security` | skill `leo-security-sign-off` |
| serverless hosting | `leo-product` | skill `leo-product-eng-serverless-backend` |
| shipping | `leo-platform` | skill `leo-platform-ship` |
| spec driven coding | `leo-product` | skill `leo-product-eng-coder-spec-driven` |
| test strategy | `leo-product` | skill `leo-product-eng-test-architecture-rules` |
| typed language rules | `leo-product` | skill `leo-product-eng-typescript-rules` |
| urgent fix | `leo-prod-ops` | skill `leo-prod-ops-hotfix` |
| user journey check | `leo-qa` | skill `leo-qa-journey-walk` |
