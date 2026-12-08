# api-client-request

## Detection

The repo defines the `API client` key (Bruno, Hurl, Postman or `.http`), or `find . \( -name '*.bru' -o -name '*.http' -o -name '*.hurl' \) -not -path '*/node_modules/*' | head -1` finds a request file.

## Where to place

the folder named by `API client path`, mirroring the serving app.

## Template

`templates/api-client-request/example-endpoint.http` (keep templates in their original location; they are install artifacts)

## Adapt

the request format to the repo's `API client` (the template is `.http`; write the same request in the repo's own format), and the variables.

## How to implement

pick format; copy a sibling request when one exists, else this template; include a dry-run variant for destructive endpoints.

## Verify

`find <collection> -newer <route file>` shows a request added with the route.

