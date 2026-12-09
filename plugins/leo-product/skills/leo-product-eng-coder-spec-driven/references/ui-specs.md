# UI specs
- **UI changes update the tests that cover them:** stories, and the repo's page-level e2e specs (fix the specs the change breaks, write a new spec when none covers a user-visible change). Page-level behavior goes in e2e, not a page component test. Follow the `leo-qa` module (test-architecture-rules).
- **No new component tests (CT):** the `leo-qa` module (test-architecture-rules). In any new test, do not assert geometry or callback spies; assert the visible result.
- **Copy:** no inline copy in components (`leo-product-design-ui-copy-rules`). Copy assertions in tests are taken from the glossary, never retyped (`leo-product-eng-storybook-rules`).
- **Check specs statically too:** the filtered package type check includes the e2e folder; Biome on the touched files.
- **Run each spec you wrote or changed, one spec file at a time, at most 2 workers, right after writing it, without asking.** Start the repo's dev server first and kill it by PID after (also any Storybook you start). In the report, give each spec's result, or "not run" with the reason.
- Context runs, several specs in one run, more workers and any build are the orchestrator's proposal to the user: see the `leo-qa` module (test-architecture-rules) -> E2E runs.
