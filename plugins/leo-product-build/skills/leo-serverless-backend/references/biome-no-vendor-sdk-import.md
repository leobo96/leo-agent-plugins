# biome-no-vendor-sdk-import

## Detection

`grep -lE 'no-vendor-sdk-import|no-sentry-sdk-import' biome.json biome.jsonc 2>/dev/null`

## Where to place

`biome-plugins/`.

## Template

`templates/biome-no-vendor-sdk-import/no-vendor-sdk-import.grit` (keep templates in their original location; they are install artifacts)

## Adapt

regex at the `TODO(ask)`.

## How to implement

copy; add override `{ "includes": ["src/**", "!src/shared/logging/vendor-logger.adapter.ts"], "plugins": [...] }`.

## Verify

lint a probe file with the import; expect one plugin diagnostic.

