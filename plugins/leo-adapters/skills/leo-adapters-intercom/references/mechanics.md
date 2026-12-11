## Intercom API notes

### CLI (`@intercom/cli`, binary `fin`)
- Global flags: `--json`, `--jq <expr>` (a jq subset such as `.data[].id`), `--dry-run` (prints the HTTP request without sending it), `--workspace`, `--api-version`. Piped output is NDJSON.
- `conversations list` has no filters and `--limit` and `--all` only. To filter, use `conversations search` with a typed field, for example open conversations updated in the last 7 days:
  `fin conversations search --paginate --json -F 'query={"operator":"AND","value":[{"field":"state","operator":"=","value":"open"},{"field":"updated_at","operator":">","value":<unix seconds>}]}'`
  `search` takes `--paginate`, not `--all`; a search returns 20 per page without it.
- **Triage pulls only Dev tickets.** Support-inbox triage reads tickets of the type `Dev ticket` (a customer's bug report, created through the bug form), not the whole inbox: most of the 190+ open conversations are empty bot openers, questions and old chats. Search tickets, not conversations:
  `fin tickets search --paginate --json -F 'query={"operator":"AND","value":[{"field":"ticket_type_id","operator":"=","value":"1"}]}'`
  The type id is `1` in the Plannix workspace; confirm with `fin ticket-types list --json` (name `Dev ticket`). The `open` field is unreliable (resolved tickets come back), so keep a ticket only when `ticket_state.category` is not `resolved`. A ticket's id is also its conversation id for `conversations get`. A ticket in `In Linear` already has a tracker issue linked: read it and do not open a second one. Questions and feature requests are out of scope for triage. The customer's text from the bug form is in `ticket_attributes` (`_default_title_`, `_default_description_`, `Type`), not in the conversation parts: a conversation that looks empty in `conversations get` can hold a full report. The search returns every Dev ticket ever (1144 in Plannix, mostly `Resolved` and `Waiting on customer`), so filter client-side to the active states (`Submitted`, `In progress`), and compare the `Type` values by prefix: they are spelled `Flanks new istitutions`, `Feature requests`, `Flanks Pending`, `Analysis Pending`, `Altro`.
- `fin api <endpoint>` calls any REST endpoint with the stored credentials, like `gh api`.
- `conversations get <id> --json` returns the thread under `conversation_parts.conversation_parts`. Linear-sync notes ("Issue DEV-n moved to status ...") appear there as `admin` parts and bump `updated_at`, so a "recently updated" count overstates real customer activity. Read the last `user` part, and skip the `bot` and `admin` parts.
- A new Intercom conversation often starts with a template opener ("Ho una domanda", "Devo segnalare un bug tecnico") with no content: the real message is a later part.
- The `articles create` and `articles update` flags: read `fin articles create --help` before writing.
- Customer contact details can sit in a message signature. Keep names, phone numbers and emails out of reports: cite the conversation id.

### Articles
- Create and update articles as drafts (check `fin articles create --help` for the draft option): a draft stays invisible until published, safe and reversible.
- `author_id` is required but Intercom overrides it to the API token owner.
- `parent_id` + `parent_type: "collection"` files an article into a collection; `fin help-center` lists collections.
- Article body is HTML.
