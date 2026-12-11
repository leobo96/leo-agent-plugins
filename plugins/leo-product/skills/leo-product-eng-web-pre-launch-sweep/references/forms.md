# Lane D — Forms

Forms are where users do real work and launch-day money is lost: signup, checkout, invite, settings. Each check is a rough edge hit in a first session. Deeper fixes: `leo-product-eng-frontend-craft-rules`. Sweep in order of cost when broken: auth and checkout, then creation flows, then settings. Label association (A4), color-only errors (A7), 16px inputs (C3) and autofocus on touch (C13) live in their own lanes; count each once.

## D1. Submission can't double-fire — BLOCKER
An enabled submit sends the request twice on a double-click: two charges, two invites, two projects. Disable the button while in flight and say what is happening (`{isSubmitting ? "Saving…" : "Save changes"}`), keeping its width stable (lane E). A `finally` re-enables it; a form disabled forever after a failed request is the same bug from the other side.
**Hunt for:** submit handlers with no `isSubmitting` / `isPending` / `useFormStatus`; `<button type="submit">` with no `disabled`; async `onClick` on "Create", "Pay", "Send", "Invite", "Delete".

## D2. Inputs live in a `<form>` — BLOCKER on auth and checkout, SHOULD FIX otherwise
Without a wrapping `<form onSubmit>`, Enter does nothing, password managers can't find the fields and the mobile return key is dead. Give non-submit buttons `type="button"` (a bare button submits, so "Cancel" submits). Textareas submit on Cmd/Ctrl+Enter (`(e.metaKey || e.ctrlKey) && e.key === "Enter"`), since Enter inserts a newline.
**Hunt for:** inputs with a submit `onClick` on a sibling button and no `<form onSubmit>` ancestor; `<form>` with no `onSubmit`; buttons in a form with no `type`.

## D3. A failed submit says so, and keeps what was typed — BLOCKER
The unhappy path is a swallowed `catch`, an endless spinner, or a form that clears itself on error. On failure keep every field value, re-enable the button, and show a message beside the form saying what happened and what to do ("We couldn't save your changes. Check your connection and try again."). Field-level server errors ("That email is already registered") render by their field (D5).
**Hunt for:** `catch` that only `console.error`s; `try` with no `catch` around a `fetch`; no `finally` resetting the submitting state; `reset()` before the response is checked; no non-2xx handling (`fetch` doesn't throw on a 500).

## D4. Validation waits for the user to finish — SHOULD FIX
Flagging "invalid email" after one character yells at a first attempt. Validate on blur or submit; once a field has shown an error, validate on change so it clears as soon as it's fixed. react-hook-form: `mode: "onBlur"` or `"onTouched"` with `reValidateMode: "onChange"`.
**Hunt for:** validation in `onChange` with no touched or submitted gate; resolvers with `mode: "onChange"`.

## D5. Errors sit next to their field and name the fix — SHOULD FIX
Each message renders under its field, wired with `aria-describedby`, and tells the user how to fix it: "Invalid input" becomes "Your email must include an @", "Required" becomes "Enter your company name", "Password error" becomes "Use at least 8 characters". After a failed submit move focus to the first invalid field.
**Hunt for:** a single `{error && <Alert>}` atop a multi-field form; messages like "Invalid input", "Error", "Required", "Validation failed".

## D6. Inputs carry the right `type` and `autocomplete` — SHOULD FIX
The right `type` gives the mobile keyboard, browser validation and autofill; the right `autocomplete` lets a password manager fill the form in one tap, the difference between a signup and a bounce on a phone: `type="email" autocomplete="email"`, `autocomplete="current-password"` (login), `"new-password"` (signup, change password), `autocomplete="one-time-code" inputmode="numeric"`, `type="tel" autocomplete="tel"`. Turn noise off where it doesn't help: `spellcheck="false"` and `autocomplete="off"` on usernames, slugs, search fields, API keys and codes; `data-1p-ignore` / `data-lpignore="true"` on a search box or project name.
**Hunt for:** `type="text"` on email, phone, URL and search; password fields with no `autocomplete`; `autocomplete="off"` on identity, address or payment fields.

## D7. Destructive actions confirm — SHOULD FIX, BLOCKER when irreversible with no undo
Delete, remove, revoke, cancel subscription, leave team: a confirmation step before, or an undo window after. A real dialog, not `window.confirm()`, with a confirm button naming the outcome ("Delete project"), not "OK". Adding one changes behavior: apply it only if the project already has a dialog primitive and pattern; otherwise it goes on the human list.
**Hunt for:** `delete*` / `remove*` / `revoke*` / `cancel*` handlers wired straight to a button; `window.confirm(`; a destructive button styled like the primary and next to it.

## D8. Buttons respond to a press — SHOULD FIX
No pressed state feels unresponsive, and on touch gives no feedback until the action completes: `.button { transition: transform 100ms ease-out; } .button:active { transform: scale(0.97); }`, never below `0.95`.
**Hunt for:** the shared `Button` with `:hover` but no `:active`.

## D9. No dead zones in checkbox and radio rows — SHOULD FIX
Label, control and the gap between must all be clickable: wrap them (`<label class="checkbox-row"><input type="checkbox" /><span>Remember me</span></label>`).
**Hunt for:** checkbox or radio `<input>` with a sibling `<span>` or `<p>` instead of a `<label>`; flex `gap` between an input and its `<label for>`.

## D10. Input decorations sit inside the input — SHOULD FIX
A prefix icon as a *sibling* of the input inside a wrapper styled like the input lies about the hit area. Position decorations absolutely over the real input (`position: relative` wrapper; icon `left: 12px; top: 50%; transform: translateY(-50%)`; input `padding-left: 40px`). Non-interactive ones get `pointer-events: none`; interactive ones (a clear button) refocus the input after acting.
**Hunt for:** wrappers with `border` plus `focus-within` styling holding an icon and a borderless input side by side.

## D11. Forms are prefilled — POLISH
Every answer the app already knows is friction: the user's name and email on a support form, the current value on an edit form, the invite's email on the signup it leads to.
**Hunt for:** edit forms with empty `defaultValue`s; signup pages that ignore an `?email=` param the invite carries.

## D12. Unsaved work survives an accident — POLISH
A long form (editor, multi-step flow, settings page) loses everything on an accidental back-swipe or refresh: warn on `beforeunload` while dirty, or persist the draft to `sessionStorage`.
**Hunt for:** multi-step flows holding all state in one `useState`; rich-text editors with no autosave or dirty guard.

## D13. Walk each critical form by hand — always
Code proves attributes, not flow. Device list per critical form: "complete signup using only the keyboard"; "submit with the network offline and confirm the error shows and the fields keep their values"; "double-click Pay and confirm one request in the network tab"; "fill it with the browser's autofill and a password manager"; "open it on an iPhone and confirm no field zooms the page".
