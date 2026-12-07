# biome-no-registry-outside-wiring

## Detection

`grep -lE 'no-registry-outside-wiring' biome.json biome.jsonc 2>/dev/null`

## Where to place

`biome-plugins/`, registered for `src/**` minus the composition roots.

## Template

`templates/biome-no-registry-outside-wiring/no-registry-outside-wiring.grit` (keep templates in their original location; they are install artifacts)

## Adapt

class name regex.

## How to implement

answer, copy, register with `!` exclusions for the roots.

## Verify

lint a probe file; expect one plugin diagnostic.

