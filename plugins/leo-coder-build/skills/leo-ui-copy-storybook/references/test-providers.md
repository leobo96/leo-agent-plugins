# test-providers

**Rule:** One shared provider wrapper backs Storybook and component tests

**Why:** Storybook and component tests need the same real-provider-with-fake-value stack.

**Detection:** `$G 'export (function|const) AllProviders|allProvidersDecorator' --include='*.tsx' .`

**Kind:** wrapper · **Mode:** ASK

**Template:** `templates/test-providers/test-providers.tsx` (query provider plus slots). (keep templates in their original location; they are install artifacts)

**Adapt:** add each provider at the `TODO(ask)`, nesting in production order.

**Where to place:** default `src/testing/`; the folder Storybook's preview already imports from.

**How to implement:** 1. List providers. 2. Copy. 3. In `.storybook/preview.ts` set `decorators: [allProvidersDecorator]`. 4. Use `AllProviders` as the Testing Library wrapper.

**Usage:** `render(<Form />, { wrapper: AllProviders })`.

**Verify:** `storybook build` or `Test runner run <one ct test>`; no "must be used within the provider" error.
