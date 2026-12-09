# biome-no-observability-assertions

## Detection

`grep -lE 'no-observability-assertions' biome.json biome.jsonc 2>/dev/null`

## Where to place

`biome-plugins/`; register under an override whose `includes` is the test globs, excluding the logger's own tests.

## Template

`templates/biome-no-observability-assertions/no-observability-assertions.grit` (keep templates in their original location; they are install artifacts)

## Adapt

add the repo's own spy names to the regex.

## How to implement

1. Copy. 2. Add override `{ "includes": ["**/*.test.{ts,tsx}"], "plugins": ["./biome-plugins/no-observability-assertions.grit"] }`.

## Verify

lint a probe test file containing the banned line; expect one plugin diagnostic.

