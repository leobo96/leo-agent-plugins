# biome-no-mock-own-modules

## Detection

`grep -lE 'no-mock-own-modules' biome.json biome.jsonc 2>/dev/null`

## Where to place

`biome-plugins/`, registered for `**/*.test.{ts,tsx}`.

## Template

`templates/biome-no-mock-own-modules/no-mock-own-modules.grit` (keep templates in their original location; they are install artifacts)

## Adapt

extend the regex with the repo's package names.

## How to implement

answer, copy, register.

## Verify

lint a probe test with `vi.mock("./x")`; expect one plugin diagnostic.

