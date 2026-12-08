# Hardening a UI against real input

Distilled from impeccable (pbakaus/impeccable v4.0.3, Apache 2.0, (c) Paul Bakaus); a rewrite of the model-usable knowledge, not a copy.

Use when a component or page is built or reviewed: it must hold with imperfect data, errors and locales, not only the happy path.

## Inputs to try
- Text: 100+ character names, empty, one character, emoji, accents, RTL, CJK.
- Numbers and lists: millions, 1000+ rows, 50+ options, zero rows.
- Errors: offline, slow, timeout, 400/401/403/404/429/500, validation, permission, concurrent submits.
- Locale: German runs about 30% longer than English; use `Intl` for dates, numbers and currency; plural rules come from the i18n layer, never `count !== 1 ? "s" : ""`.

## Rules
- **Overflow:** flex and grid children that hold text get `min-w-0`; truncate with `truncate` or `line-clamp-N`; never a fixed width on a text container (`w-24` on a button label).
- **Logical properties** (`ms-`, `ps-`, `border-e`) over left/right when RTL can occur; mirror directional icons.
- **Errors say what failed, keep the user's input and offer retry**; map each status code to its own state (400 field errors, 401 sign-in, 403 permission, 404 not found, 429 rate limit, 500 generic plus support). One failing region never blocks the whole screen.
- **States:** every surface covers loading, empty (first use vs no results vs filtered vs no permission), error, partial and read-only; empty states carry the next action.
- **Concurrency:** disable the submit while pending, abort requests on unmount, roll back optimistic updates on error.
- **Large sets:** paginate or virtualize; never render 10,000 rows.
- **Validation:** client checks are UX only; the server always validates.
- **Resilience:** clean listeners, timers and subscriptions; debounce search (about 300 ms).

## Verify
Force each case above (long text, emoji, offline, forced API error, empty data, 10 rapid clicks) and look at the result, not only the code.
