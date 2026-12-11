# Lane H — Content & Leftovers

Two halves. **Content** is the text and type a visitor reads: real, rendered as designed, surviving real data. **Leftovers** are what the build left behind: debug output, dev tools, scaffolding routes and agent tells. Owning skills: `leo-product-design-typography-rules` and `leo-product-design-visual-foundations-rules` (content), `leo-product-eng-frontend-craft-rules` and `leo-product-design-reviewer-critique-review` (leftovers). This lane finds more blockers per minute than any other because nothing in it looks like a bug: the app works, it just says "Lorem ipsum" on pricing and logs the session token. Hard Rule 6 governs content: you can delete a fake testimonial but can't write a real one; missing real content goes on the human list.

## Content

### H1. No placeholder content — BLOCKER on a public page
**Hunt for** (case-insensitive, across `src` and content directories): `lorem|ipsum|dolor sit`, `placeholder text|your text here`, `John Doe|Jane Doe|Acme`, `example\.com|test@|foo@bar`, `TODO|TBD|coming soon|WIP`, `Untitled|New Page|My App`, `\$0\.00|\$99|XX|###`, `via\.placeholder|placehold\.co|picsum|unsplash\.it`. Also the framework's default favicon and `<title>` ("Create Next App", "Vite + React"); `href="#"` and `href=""` never wired (footer columns and social icons); image `alt` that is the filename. A seeded demo in a docs example is fine: vet each hit.

### H2. No fabricated proof — BLOCKER
Agents generating a landing page invent social proof: "Trusted by 10,000+ teams", a five-star testimonial from "Sarah K., Product Lead", a logo wall of non-customers, "99.9% uptime", "SOC 2 compliant". On a live site these are false claims, and the compliance ones are legal exposure.
**Hunt for:** testimonial, stats, logo-wall and trust-badge sections; for each number, quote and logo find its source in the repo (a CMS entry, a data file, a human commit). No source is a finding. Never fix by rewording: remove the section or flag it, and the user confirms which claims are real.

### H3. Buttons and errors say something specific — SHOULD FIX
"Submit", "OK" and "Click here" make the user guess the outcome; "Something went wrong" and "Invalid input" make them guess the fix. "Submit" becomes "Save changes", "Send invite" or "Create project"; "Invalid input" becomes "Your email must include an @"; "No items" becomes "No projects yet. Create one to get started."; "Please confirm your selection before proceeding" becomes "Confirm". Sentence case, not Title Case On Every Label. Apply the label when the handler makes it obvious (`onClick={saveChanges}`); otherwise flag it.
**Hunt for:** button labels `Submit` / `OK` / `Click here` / `Yes` / `No`; error strings `Something went wrong` / `An error occurred` / `Invalid` / `Error`; links whose whole text is "here" or "learn more" (also unreadable out of context to a screen reader).

### H4. Missing weights fail visibly — SHOULD FIX
When CSS asks for a weight or italic that was never loaded the browser fakes it (smeared bold, slanted roman), subtly wrong on every heading. `html { font-synthesis: none; }` turns the fake into an obvious fallback. Apply it, then list any weight used but not loaded; loading a new font file is the user's call (bytes, B2), the alternative is the nearest loaded weight.
**Hunt for:** `font-weight` values in CSS vs the weights loaded in `@font-face` / `next/font`; `italic` / `<em>` with no italic file; no `font-synthesis` anywhere.

### H5. Headings and paragraphs break well — POLISH
`h1, h2, h3 { text-wrap: balance; } p { text-wrap: pretty; }`, body copy near `65ch` (a full-width paragraph on a 1440px screen is work to read).

### H6. Real typographic characters — POLISH
`…` not `...`, curly quotes and apostrophes (`’` `“` `”`), `×` not `x` for dimensions, `–` for ranges; code, identifiers and `<code>` stay straight.
**Hunt for:** `...` in user-facing JSX text and strings ("Loading...", "Saving..."); straight `'` in marketing contractions. Leave keys, test IDs and log messages alone.

### H7. Casing lives in CSS — POLISH
`<span>GET STARTED</span>` is shouted by some screen readers, can't be restyled and breaks search and copy-paste. Write sentence case and apply `text-transform: uppercase` with slight positive tracking.

### H8. The locale is declared — SHOULD FIX
`<html>` with no `lang` breaks hyphenation, quote rendering, screen reader pronunciation and translation prompts (also A12). Hand-formatted dates, numbers and currency (`${month}/${day}`, `"$" + price.toFixed(2)`) are wrong for most of the world: use `Intl.DateTimeFormat` / `Intl.NumberFormat` when the app serves more than one locale, and note it when it doesn't.

## Leftovers

### H9. Dev tools aren't mounted in production — BLOCKER
An animation inspector, control panel or devtools drawer visible to every visitor, whose bytes also ship (B18).
**Hunt for:** `<Lapse`, `mountLapse(`, `@aiforui/lapse/install`; `leva` / `<Leva` / `useControls`; `ReactQueryDevtools`; `tweakpane`, `dat.gui`, `stats.js`; `react-scan`, `why-did-you-render`; `eruda` / `vConsole`; debug and grid overlays toggled by a constant; feature-flag panels. For each, find the mount and check it's gated: `{process.env.NODE_ENV === "development" && <Lapse />}`, or `if (import.meta.env.DEV) { const { mountLapse } = await import("@aiforui/lapse/panel"); mountLapse(); }`. A dynamic import behind the gate keeps the package out of the bundle; a static import with a gated render still ships the bytes. `<Leva hidden>` hides the panel but `useControls` values still drive the UI: check the shipped defaults are the approved ones. When a control panel dialed something in (`leo-product-design-ui-prototype-design`, `emil-build-a-tool`), the approved values live in a saved config production imports, never in a panel default.

### H10. Scaffolding routes aren't publicly reachable — BLOCKER
`/proto/*`, `/lab/*`, `/test`, `/playground`, `/sandbox`, `/debug`, `/styleguide`, preview routes added to dodge auth: indexed, often auth-bypassing, showing unfinished work.
**Hunt for:** route directories with those names; pages imported by nothing and linked from nowhere; a `sitemap` listing them.
Hard Rule 7: finding them is the job, deleting them is not (prototype directories are throwaway and usually wanted gone; `emil-build-a-tool` leaves tools on purpose). Gate them out of production (`if (process.env.NODE_ENV === "production") notFound();` in the route), let the user decide, and add them to `robots` disallow as a second layer, never the only one.

### H11. No debug output — BLOCKER when it prints user data, SHOULD FIX otherwise
**Hunt for:** `console.log` / `console.debug` / `console.table` / `console.dir`; `debugger`; `alert(`; `JSON.stringify(` rendered into a `<pre>`. Vet each: `console.error` in an error boundary or `catch` is logging, keep it; `console.log(user)`, `(session)` or `(res)` on an auth or payment response is a leak: remove it and say so. If the project has a logger, route what's worth keeping through it.

### H12. No secrets or dev URLs in client code — BLOCKER
Anything in a client bundle is public: a secret behind `NEXT_PUBLIC_` / `VITE_` is published, and a hardcoded `http://localhost:3000` works on one machine.
**Hunt for:** `localhost`, `127.0.0.1`, `ngrok`, staging hostnames in source (not config); `NEXT_PUBLIC_*` / `VITE_*` / `PUBLIC_*` names containing `SECRET`, `PRIVATE`, `SERVICE_ROLE` or `_KEY` where the key isn't meant to be public; literals shaped like keys (`sk_live_`, `sk_test_`, `eyJ…`); `.env` files tracked by git.
Report the file and the variable *name*, never the value. Rotating a leaked key is the user's job and urgent: say so at the top of the report, above the verdict.

### H13. Commented-out code and stale markers — SHOULD FIX
**Hunt for:** blocks of commented-out JSX or logic; `TODO` / `FIXME` / `HACK` / `XXX`; recently added `@ts-ignore` / `@ts-expect-error` / `as any` / `eslint-disable`; `.only(` / `.skip(` in tests; `V2` / `New` / `Old` / `Copy` / `Temp` in component and file names. Commented-out code is deleted (git remembers). A `TODO` is triaged, not deleted: one that describes undone work ("TODO: check permissions here") is a finding in its own right, probably the lane's most important; report every `TODO` on a security, auth, payment or data-deletion path verbatim.

### H14. Agent tells in the diff — POLISH
Comments narrating the code (`// Set the state to loading`) or addressing a reviewer (`// Updated per your feedback`), `try/catch` that logs and continues around code that can't fail, one-call wrappers, duplicate helpers, unused imports and exports. None break anything; all hide the next bug. During the ship check remove only those in code you're already touching; run `/leo-product-eng-frontend-craft-rules` on the diff after launch.

### H15. Generated-looking surfaces — POLISH
The indigo gradient hero, gradient headline text, glass cards over nothing, a three-card grid of emoji features, sparkle icons meaning "AI", a fade-in on every section. The week before launch is the wrong time to redesign (Operating Posture, failure mode 3): note them in one line and name `/leo-product-design-reviewer-critique-review` for after launch. Emoji as functional icons in product UI are the exception, SHOULD FIX: they render differently on every platform.

### H16. Read every public page out loud — always
Human list: "read every word on the landing, pricing and signup pages"; "click every link in the header and footer (placeholder `#` hrefs and links to `/` are common)"; "check that every number, logo and quote on the site is real". No tool verifies truth. Report these as checks to run, never as verified.
