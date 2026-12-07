# api-client-request

**Rule:** A new endpoint ships with its API-client request in the same change.

**Why:** the collection stays in step with real mounts.

**Detection:** `find . \( -name '*.bru' -o -name '*.http' -o -name '*.hurl' \) -not -path '*/node_modules/*' | head -1`

**Kind:** config · **Mode:** ASK

**Questions:** client (API client tool); collection folder; base-URL and token variables.

**Template:** `prereqs/templates/api-client-request/example-endpoint.http`

**Adapt:** format and variables.

**Where to place:** the collection folder mirroring the serving app.

**How to implement:** pick format; copy a sibling request when one exists, else this template; include a dry-run variant for destructive endpoints.

**Usage:** `POST {{baseUrl}}/orders/commands` with `{ "command": "create-order", "data": {…} }`.

**Verify:** `find <collection> -newer <route file>` shows a request added with the route.
