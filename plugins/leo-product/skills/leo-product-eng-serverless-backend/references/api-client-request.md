# api-client-request

## Detection

`find . \( -name '*.bru' -o -name '*.http' -o -name '*.hurl' \) -not -path '*/node_modules/*' | head -1`

## Where to place

the collection folder mirroring the serving app.

## Template

`templates/api-client-request/example-endpoint.http` (keep templates in their original location; they are install artifacts)

## Adapt

format and variables.

## How to implement

pick format; copy a sibling request when one exists, else this template; include a dry-run variant for destructive endpoints.

## Verify

`find <collection> -newer <route file>` shows a request added with the route.

