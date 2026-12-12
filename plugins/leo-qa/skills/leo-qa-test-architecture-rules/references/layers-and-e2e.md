# Playwright suites, spec organization, locator gotchas

Which layer covers a behavior, flaky-test policy and how specs get run: `SKILL.md` (Layers, Flaky tests, E2E runs; the only home of those rules).

## Remaining component tests
- Component tests (CT) exist only for leo-design-system primitives in the shared UI package, plus legacy ones awaiting retirement (not extended). On a routed page, a routed-flow step or a section of a routed page, a legacy component test keeps only validation gates (error / `aria-invalid` / submit blocked on invalid input) and states the routed app cannot reach (redirect-unreachable prop combos, pre-hydration frames, tracking-callback contracts); the Playwright UI suite covers per-data-state rendering, gating, navigation and payloads.
- Component tests use accessible-name queries (Testing Library), so they survive DOM-shape drift that breaks xpath/CSS locators.
- "Integration tests" in the frontend means the UI Playwright suite, never a vitest suite.

## Suite tiers
- **UI suite**: everything external mocked (API, auth, analytics, flag provider). Hermetic, deterministic, fast.
- **Analytics suite**: real analytics provider (intercept the track endpoint, verify payloads); APIs still mocked.
- **Live suite**: real backend on a personal stage, real signed-in user, nothing mocked, serial, no retries, own global setup that signs in once and reuses `storageState`. One read path, one write path. Assert invariants; a write spec cleans up in `finally`. Keep response-schema validation on (no test-only flag that bypasses the validated fetch).
- A spec in the UI suite must not touch real providers or backends. When one needs to: move it to a sibling folder named after the provider class, add a Playwright config for it, add a package script, document the split.
- Shared fixtures sit beside every suite (no cross-folder reach-in); suite-specific fixtures sit next to their specs. Before deleting a shared page object as orphaned, grep every suite.
- **Place every e2e spec in a tier and keep the pyramid thin**: critical (auth, purchase, core saves, app boot) is `<journey>/core/*.t0.spec.ts`, other journeys `<journey>/core/`, edge cases and UX/routing behavior `<journey>/extra/`. Classify per test, not per file: core holds the happy path of every user goal (each kind of a thing is its own goal), and the edge cases and UX around a goal go to `extra/`, so a mixed file is split. Layout and geometry `cosmetic/`. The long-term target is that only core earns e2e and the rest moves to unit, component or visual tests (Fowler, Google 80/15/5), and the audit scored cosmetic and edge specs 4.1 and 6.4 against 7.4 to 8.0.

## Spec organization
- Top-level `describe` = the goal; nested describes = scenarios (entry point, data state, branch); edge cases in a sibling `describe("<goal> · edge cases")`.
- Access/redirect guards live in the goal they guard; a section's autosave payloads live in that section's goal file.
- **Form-thoroughness tests are a sibling top-level `describe`** (`"<Section> · form (thorough)"`) with its own `beforeEach`, not nested in the flow describe. Grouping by field within it is fine.
- Use the mock helper's delay option for in-flight states.
- **No `waitForTimeout` in the UI spec folder** (`E2E values` key) (a Biome rule bans it). Use web-first assertions or `mockApi` `holdUntil`/`createGate` to hold and release a pending state; `networkidle` only to prove a request never fires.
- **Assert a dispatched command with one idiom:** `expectCommandDispatched(captured, name, data, { exact? })`, built on `expect.poll`. Never `toPass` for payloads.
- **Flake control:** one retry on CI with trace on first retry; a test that needs it is fixed or deleted (`SKILL.md` -> Flaky tests). Every `test.skip`/`test.fixme` carries a one-line reason or ticket id.
- **Pyramid:** `ui/` mocks every API, one user goal per spec named verb-noun; `live/` is a thin real-backend read plus write path. Anything provable with a fixture belongs in `ui/`. Destructive flows use `confirmDestructive(scope, buttonName)` in page objects.
- **A stub never decides the outcome**: no catch-all route answering anything, no asserting mock data back (mock-echo), no `waitForTimeout` as sync, no skipped body; fixtures are typed from the real read model, so a pass means the app worked.
- **Write UI specs as behavior (BDD)**: the goal is the `describe`, each test a scenario titled as the user-visible behavior ("a user with no budget adds a first income and sees it as a row") with arrange, act, assert in that order, so the spec reads as the requirement and a failure names the broken behavior.

## Locator gotchas
- **Custom inputs not `<label htmlFor>`-associated** (some money/number fields): `getByLabel` fails though the label renders. In Playwright scope to the dialog and use `getByRole("textbox")`. Assert a machine-readable value (`data-numeric-value`), never the formatted display string.
- **Switch accessible name** may come from one side's label only (`aria-labelledby`); query `getByRole("switch", { name: <that label> })`.
- **Add/edit overlays with two buttons whose names share a substring** ("Add" and "Save and add another"): pass `exact: true` or hit a strict-mode violation.
- **Contained checkbox/radio tiles where the inner `<input>` has `pointer-events: none`**: act on the role element (`tile.getByRole("checkbox").check()`), never the input, or the action hangs until the actionability timeout. For a hidden radio's checked state, query `[role="radio"]` and assert `data-state="checked"`; `getByRole` skips hidden elements.
- **Sheet/dialog titles gated on viewport**: at a small viewport, so assert `getByRole("dialog")` plus a field label. A header rendered at every viewport (e.g. when `onBack` is passed) makes the title queryable.
- **Changing callout/info copy**: grep both the message key and the literal string across tests and specs; some assert by key (survives a key-preserving change), some by hardcoded literal (breaks on any change). Removing a callout also breaks tests asserting it renders.
- **Reveal-on-scroll content in shared-package CT** (mounts at `opacity: 0`, animates in on `IntersectionObserver`): the observer often never fires, so `toBeVisible()` fails on correct content. Assert DOM presence (`expect(await screen.findByText(...)).toBeInTheDocument()`). A value split across sibling text nodes in one element still matches `getByText` on the concatenated text; assert the exact short string to avoid matching similar text.
- **Playwright locators are user-facing first:** `getByRole` with a name, `getByLabel`, `getByText`, rows via `getByRole("row", { name })`. No CSS or positional `.nth()/.first()/.last()` unless the list repeats by design; when no accessible name reaches the element, change the app code in the same PR instead of keeping a CSS, structural or `biome-ignore` locator. Order: a real accessible name or role (`aria-label`, `aria-labelledby`, a landmark, a semantic element), then a stable `data-testid` on the container or row when no role can name it (repeated rows, wrappers, decorative images, head tags). Never a visible label or other visible UI just for a test. Adding these test ids, accessible names and roles needs no consent: make the edit, say so in the report, and move on. Committing and pushing the edit once its single-spec run and Biome pass on the working branch is auto-confirmed too: do not ask "commit when it passes?" through ask-user, just do it. While a goal is active (a `/goal`, a score-to-max or wave target), do not ask "what next?" or "keep going?" between batches: take the next row or family yourself and keep pursuing the goal. Ask only when blocked, or for a destructive, shared-state or scope-changing decision.

## Planning and scoring e2e: core, extra, other
Every e2e test is planned in one class and scored 0-10 by the rubric below (the "E2E spec audit" method). The plan names each test, its class and its target score before any spec is written.
- **Classes.** **core**: exactly one test per user goal, its happy path to a visible outcome (critical goals carry `.t0`/`@critical`). **extra**: the variants, edge cases, validation, error and in-flight states and UX or routing around a goal. **other**: `cosmetic` (layout, geometry, focus, skeleton), `analytics` (tracking contract), `to-unit` (logic that belongs in a vitest test), `to-component` (single-component behavior), `harness`. A test that is really `to-unit` or `to-component` is extracted and tested there, not written as e2e.
- **Score = five criteria, 0-2 each:** C1 the outcome is seen on screen after the result lands (not an href, URL, attribute, absence or a bare payload); C2 one claim per test, the goal's journey value; C3 hermetic (every external call mocked, a stub never decides the outcome); C4 deterministic (role and accessible name from the glossary, `exact`, no `.first()`/`nth`/regex/CSS, no ad-hoc poll or `toPass` (`expectCommandDispatched` is the allowed one), every non-default timeout has a WHY); C5 right layer (no geometry, spies or logic that a lower layer owns). Bands: 9-10 high confidence, 7-8 good, 5-6 moderate, under 5 low.
- **Targets.** Core must reach 10/10: split a core test until every assertion serves its one claim, and move the extra claims (request counts, absences, attributes) into extra tests. Extra aims as high as its importance justifies: a money, auth or data-loss path aims for 10, a rare edge case may accept 8-9 rather than contort the test; a below-7 extra test is rewritten, moved to its lower layer or deleted. Other is scored on its own contract (cosmetic C5, analytics on the event contract).
- **Core entry gate (a test lands in `core/` at 10 or goes to `extra/`):** an audit scores a snapshot, so a test added after it sits unscored until the next refresh, and a feature that drops whole specs into `core/` (seen: `regala-roadmap`, 7 tests in one core spec, 6 of them at 7 to 9) puts the core under 10 with no one deciding it.
  - **Before the PR:** the `coder` dependency scores every test it adds or edits in a `core/` spec by reading it and its helpers, and the reviewer re-reads them. Any test not at 10 is split until it is, or moved to `extra/` (or `cosmetic/` for geometry) in the same PR.
  - **One core test per spec file:** a second `test()` in a `core/` spec is a second goal in one file or an extra test in a core folder. Move it to `extra/` or give the goal its own spec.
  - **Report it:** the PR body lists the core tests added or changed with their five criteria.
  - **Next audit refresh:** any `core/` test below 10 or any `core/` spec with more than one test is listed as a mismatch and not left in place.
  - **A script may enforce the countable part** (one `test()` per core spec; no `.first()`/`.last()`/`nth`, regex locator, `toPass`, bare timeout or geometry assertion in a core spec), never the score itself.
- **Scoring is by reading** the test and the page objects and fixtures it calls. A script may count anti-pattern sites as evidence, never sets the score.

## Writing a 10/10 UI test
A test scores 0-2 on each of five criteria; every point below is one you give up.
- **Assert what the user sees, after the result lands.** Make the mocked read change once the command is sent, then assert the row, figure, heading or dialog the page shows. A payload check is a second assertion, never the only one; never assert a bare spy or an absence.
- **Drive one user goal from its entry point to its visible outcome.** One goal per test, titled as behaviour (Given/When/Then); variants, validation and navigation around it go to `extra/`.
- **Mock every external call and nothing the user does.** API, auth, analytics and flags are mocked; the page, router and components stay real.
- **Locate like a user: role, label, accessible name.** Use glossary or message copy, never retyped text or regex copy; no `.first()`, `.last()` or `nth` (name the element), no CSS class, geometry or test id where a role works; add an accessible name, role or landmark in app code when none exists, and a `data-testid` only when no role can name the element (see the locator rule above).
- **Wait on the result, not on time.** Use auto-waiting `expect`s; no `waitForTimeout`, no ad-hoc `expect.poll` over a recorder (the poll inside `expectCommandDispatched` is the one allowed), no `toPass`; a non-default timeout carries a one-line why.
- **Keep the layer honest.** Geometry, spies and sweeps belong to `cosmetic/` or a lower layer; a payload that is the contract (a call leaving the system) can stay, with the visible result asserted too.
- **Share set-up, not state.** Put selectors and multi-step actions in page objects that expose named locators, and stateful mock logic in a fixture used by every test that needs it.
- **Tracking (analytics-event) specs score on the contract, not a visible result**: one product requirement per test, titled as the question asked; trigger it by a real user action; assert the event in full (exact name and property values, once after a flush, no PII); wait with `waitForRequest` plus a flush, never a sleep or a poll. Shared fixture, role locators and mocks still apply.

## Mistakes that lower a spec's score
Seen again and again when rescoring a large corpus; check a spec against the list before pushing. Each mistake is under the criterion it costs.
- **C1, the outcome is not seen.**
  - Only a spy, a request, a URL or an attribute is asserted, with no result on screen or in the sent payload.
  - An absence (`toHaveCount(0)`, `toBeHidden`) with no positive gate proving the page rendered: wait for a visible landmark first, then assert the absence.
  - An element or image is asserted to exist, not to show the right thing.
  - The assertion already held before the action (a masked value shown before and after a save): the test can pass without the action working. Assert something only the action changes (the form closed, the Edit button back).
  - A negative check over a whole region (`not.toContainText("$")`) with nothing positive beside it: first assert the thing you expect instead (the euro sign).
  - A state read back after an action is also the default state (a box «not checked» after a refusal): first wait for the record the action leaves (the cookie, the saved row), then read the state back.
  - A link is proven by its `href` attribute alone: click it and assert the landing, unless the link leaves the app.
  - A count of presses or retries in a loop that mirrors the product's own flow is asserted (`presses === path.indexOf(...)`): walk a bounded loop and assert the screen it ends on.
- **C2, more than one claim.**
  - One test checks a count, a name and the absence of a link: split it, or keep the claim the title names.
  - A flow asserts at every step: only the landing is the claim (a flow that ends in one landing is one claim).
  - The title holds an «and»: each clause is a claim.
  - A shared helper asserts the very thing a test is titled for (the total is checked inside `openResults`, then again in the test): the helper waits on a neutral landmark, the test owns the claim.
  - Two tests assert the same sentence under different titles: delete one.
  - A copy of a test that only sets a phone viewport: delete it when a mobile project already runs the test; keep it only when the phone renders something different (then it belongs in `cosmetic/`).
- **C3, not hermetic.**
  - A request is not mocked, or a mock returns what the real backend never would.
  - A value of the session (name, id, date) is retyped in the spec instead of taken from the fixture the mock is built from.
  - A timer, `Date.now()` or the current month sits in an expected value.
  - A fixture's id or key is a string literal repeated across specs (one roadmap id typed in 30 files): export it once from the fixture (`ROADMAP_ID`) and import it. Do the same for a storage key or a limit the product owns: export the product constant from a file the spec can import (not from a component file that pulls in the router).
- **C4, not deterministic or retyped.**
  - A regex built from copy: take the exact string from the glossary with `exact`. A regex is right only when the pattern is the claim (an amount whose space before the currency sign varies, an order across several texts).
  - A literal copies product copy, ids or amounts: import the glossary key, the product constant or the fixture value.
  - A CSS, `:focus` or `img[src]` locator, `.first()`/`nth`, or a test id where a role and accessible name exist. Fix a missing name in the UI (a `section` or `fieldset` with a label), not in the test.
  - A product id or a count formula is mirrored in the spec (`Math.min(...)` in the expected value): derive it from the product export, or it drifts.
  - `networkidle`, a fixed wait or a count read before the list settled: poll the real condition.
  - Nothing is proven to have been sent by a fixed wait on a request spy (`hasReceived(..., 1500)`): assert what the screen shows when the request did not go (the button still enabled, the result absent behind a positive gate) and drop the spy.
  - A URL matched by regex: build the exact href with the app's URL helper.
  - `page.url()` read once, right after a landmark shows: the router can still rewrite the URL (strip a hash, add a param). Wait on the URL condition with `toHaveURL`, then read it.
  - Focus asserted with a `:focus` CSS locator: name the element you expect (role and accessible name) and assert `toBeFocused()` on it.
  - A test id on an element that can carry a role: give the list, group or section an accessible name in the UI (a labelled `section`, `fieldset` or `ol`) and select by role. For a decorative image, expose a marker only when the image is shown, and keep its alt empty.
  - A test that asserts the absence of retired copy with a regex (a counter the product no longer has): the text has no glossary key, so delete the test when another assertion (one row in the list) already says the same.
  - An absence matched by one retyped value of a family (`getByText(/gennaio/)` as «no date on the page»): it passes whatever the page prints, and it hid a real date. Match every member (all twelve month names from the date formatter) inside the region the claim is about, and run it once to see what it finds.
  - An absence matched with `exact` on a fragment of a longer sentence (the sentence is never exactly that text): the absence passes whatever the page shows. Match the whole rendered string, or assert the positive row instead.
  - A step that waits on a value the claim is not about (a link's `href` before the click, a heading before an absence): split the claim into its own test and keep the wait as a commented gate in the test that needs it.
- **C5, wrong layer.**
  - Styling, layout, a skeleton or motion is checked in the browser: `cosmetic/` or a visual test.
  - Formatting or branching logic runs through the browser: unit test.
  - A spec sits in `core/` that no release should block on, or an `extra/` spec guards a critical journey.
  - One test of a behaviour spec asserts a position (`boundingBox`, `scrollTop`, a poll on either): keep the behaviour claim there (the notice shows), and move the position to a `cosmetic/` spec. Put the shared mocks and walk in `e2e/_shared/` so both specs call one helper, and register the new spec in `contexts.json`.
  - Two regions on one page share a name (a block headed «Chi sei» inside a section headed «Chi sei»): a role query is ambiguous. Give the inner one its own accessible name in the UI; until then keep its test id with a one-line reason, and do not scope by a name the page also uses elsewhere.
  - A chip or button name repeats on one screen (two «Non lo so»): give each an accessible name that says its field in the UI, not `.last()` in the test.
  - A value the spec retypes from a helper or a product file (a helper's name, amount or rate, a storage key, a default label built by a formula): export it once from the helper or product file and import it, so the spec cannot drift from what the page uses.
  - A claim that needs a landing but the page has no on-screen outcome (a 404 that forwards home): a recorded navigation is not an outcome. Decide a visible marker or heading in the product instead of keeping the URL as the claim.
  - A toggle's state read with `toHaveAttribute("aria-pressed"/"aria-expanded", ...)`: use the role options `getByRole("button", { name, pressed })` / `{ expanded }`. Check first whether the control's accessible name flips with its state; a helper that assumes it does breaks.
  - A fixture value (name, email, phone, token) typed in the mock and again in the fill or assertion: one constant feeds both. Match it with `exact: true`.
  - A text assertion on a figure that appears in two regions (a share shown in both a summary and a section): scope it with `getByRole("region", { name })` or strict mode fails.
  - A helper left behind after its only assertion was removed (a class check through `evaluate`): delete it and its imports.
  - A `biome-ignore lint/plugin` placed on a `getByTestId` line: Biome reports it unused; the rule covers only `.first()`, CSS and xpath calls. A test id kept for lack of a role needs a plain ceiling comment saying why.
  - A route typed as a literal (`"/entra?next_url=..."`, `"/track/wealth"`, `"/affiliate"`) in `goto`, `toHaveURL` or an assertion: take it from `urls.*`. This is the most common C3 defect in a corpus.
  - A link proven by its `href` alone: click it and assert the landing (URL anchor plus the heading). Keep `href` only for a link that leaves the app.
  - Two tests that differ only by the assertion they hold, or a test whose second claim repeats the heading already asserted: merge or drop the duplicate.
  - Parallel agents on one worktree share one Next dev server per `apps/web` directory: a second server dies with "Another next dev server is already running" and every goto is refused. Run verification agents one at a time, or give each its own worktree.
  - A save that fails only in a warm full-file run, with no request sent: `page.clock.install()` freezes the page's timers, so React's scheduler and the autosave debounce wait on the test's `runFor`. For a debounce of a few hundred milliseconds use the real clock and let `expectCommandDispatched` wait; keep the fake clock for long timers (minutes, countdowns).
- **Before you give up on a row.** A row is a «ceiling» only for a documented technical reason (the regex is the claim; the figure's spacing varies by page). «It needs a product decision» is not a reason: decide, add the marker, name or text in the product, and record the decision where the team keeps them.
- A spec that waits for a vendor-bound request (analytics, signup-context event) fails on a dev server that has the external providers off, while it passes on deployed staging. Judge it with the providers on (`NEXT_PUBLIC_DISABLE_EXTERNAL_PROVIDERS=false`) before calling it a product defect.
- A typed route (`goto("/track/wealth")`, `/roadmap/<id>/report`) belongs to `urls.*`; one-off ids retyped in several specs belong to the shared fixture.
- A scripted bulk edit can leave a helper calling itself (`const x = (p) => x(p)`): run every touched spec once, never only Biome and `tsc`.
- A control's accessible name is often title plus description (checklist items, list cards, the sale button with its price): `exact: true` on the title alone never matches. Read the real name from the page, or build it from the same glossary keys.
- A toggle that exists on one wizard step disappears after the next: assert the claim in the step where the control lives, and check the page before moving a gate.
- A hint rendered once per widget is not once per row: count the region, not the rows.
- A reviewer pass that greps instead of reading the file in full misses both of the above: brief scorers and fixers to read each file end to end, and cap a batch near 25 rows, because agents given about 95 rows stop after a handful.
- Splitting a test by its claims is cheap when the setup is a helper: put the shared steps in `const openX = async (page) => …`, then one test per claim; an absence test repeats the positive gate of its sibling (`toBeVisible()` on the landmark) before `toHaveCount(0)`.
- A route typed twice (`**/api/auth/sign-in/email-otp`, a regex of it) belongs to one exported constant next to the other route constants of the fixtures; a regex route is also a C4 miss.
- A helper that asserts every step of a flow and a test that asserts the last step again make the test vacuous: gate only the steps in between and leave the landing to the test.
- A core spec holds one test: when a rescore says «second test in a core spec», move the rest to the extra spec of the journey (add it to the `extra-*` glob in `contexts.json`) and keep the shared helpers in `_shared/`.
- Before a field-error test claims «beside the field», check the product wires `aria-errormessage`; `toHaveAccessibleErrorMessage` fails on a plain text error, and then a dialog-scoped message with a Ceiling comment is the honest score.
- A run command that expands an empty file list runs the whole suite and leaves servers behind: test the list is not empty (`test -s list && run $(cat list)`), and kill leftovers by PID.
- A field found by `getByPlaceholder` gets a role locator with its accessible name, but read the input's `type` first: a `type="search"` input is a `searchbox`, not a `combobox`, and the wrong role times out at 90 s.
- A rerun that prints a result right away may be the previous run's log: a busy dev-server port aborts the new run before it writes, so check the log's timestamp and the port (`lsof -iTCP:<port>`) before trusting «passed».
- A `.first()` over several buttons with one name is often a locator gap, not a ceiling: a menu trigger carries `aria-expanded` and its plain siblings do not, so `getByRole("button", { name, expanded: false })` selects the trigger alone; a list row has its own named «Azioni per <nome>» button the summary line lacks; a split date field names each part («Mese», «Anno») and marks both `aria-invalid`. Read the product markup for one of these before writing a ceiling, and note that a dialog left open hides the page behind it from role queries (text queries still see it).
- A phone-only, width-only, skeleton or timing claim in a core or extra spec belongs in the matching `cosmetic/` spec (existing file first: `contexts.json` lists cosmetic specs by name, a new file needs an entry); a pure rule (a sum, a coupling, a per-100 total) belongs in a unit or `*.jsdom.test.tsx`, and the spec keeps one positive test that the result reaches the screen. A test that skips itself on the wide project has never run on the project the dev server uses: move it and run it once.
- After a merge of the base branch, a spec that a conflicted product file changed (a renamed label, a removed option) takes the base's version first, then the quality edits are reapplied; list the rows of every file taken whole as unscored until a scorer reruns them.
