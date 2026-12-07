# test-providers

## Detection

`$G 'export (function|const) AllProviders|allProvidersDecorator' --include='*.tsx' .`

## Where to place

default `src/testing/`; the folder Storybook's preview already imports from.

## Template

`templates/test-providers/test-providers.tsx` (query provider plus slots). (keep templates in their original location; they are install artifacts)

## Adapt

add each provider at the `TODO(ask)`, nesting in production order.

## How to implement

1. List providers. 2. Copy. 3. In `.storybook/preview.ts` set `decorators: [allProvidersDecorator]`. 4. Use `AllProviders` as the Testing Library wrapper.

## Verify

`storybook build` or `Test runner run <one ct test>`; no "must be used within the provider" error.

