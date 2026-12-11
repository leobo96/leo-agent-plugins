# Lane E — Stability & States

The lane the seeded dev account hides. Every data-driven view has four states (loading, empty, error, full) and its builder only saw the last; a new user sees the other three first. This lane also covers everything that makes the page move after the user starts reading. Owning skill: `leo-product-design-visual-foundations-rules` (stability, stacking, and what states should say). For each view in the recon's data-driven inventory, find the four branches in the code: a branch that doesn't exist is the finding.

## E1. Empty states exist and teach — BLOCKER on a first-run screen, SHOULD FIX elsewhere
An empty list is a first-run screen, not an error; `null`, a bare table header or "No items" is the first thing every new account sees. Shape: a short headline, one line of explanation and the primary action that creates the first item (`<EmptyState title="No projects yet" description="Projects hold your team's work. Create one to get started." action={<Button onClick={createProject}>Create project</Button>} />`). Size it to the filled state so completing the action doesn't shift the layout. A search or filter with no results is a different empty state: say what was searched and offer to clear it.
The branch is a fix; the words are content: with no empty-state copy to follow, write the branch from the closest existing pattern and flag the copy for the human list (Hard Rule 6).
**Hunt for:** `.map()` with no `length === 0` branch; `return null` on empty data; copy like "No items", "No data", "Nothing here", "No results found." with nothing after it.

## E2. Failed requests render something useful — BLOCKER
The network fails on launch day: a view that renders nothing, spins forever or white-screens is broken for everyone on a train. An error state says what happened and offers a specific recovery (a retry that refetches, a link back to somewhere that works); "Something went wrong" plus a back button ends the journey. The framework's default error and 404 pages are findings: unstyled, off-brand and silent.
**Hunt for:** data hooks whose `error` / `isError` is never read; `fetch` with no `.ok` check; routes with no `error.tsx` / error boundary / `errorElement`; no `not-found` page.

## E3. Every wait over 400ms has an indicator — SHOULD FIX
Silence past 400ms reads as broken and the user clicks again (D1) or leaves. The opposite is also a finding: a spinner flashing for 80ms; delay the indicator about 150ms.
**Hunt for:** hooks whose `isLoading` / `isPending` is never read; route segments with no `loading.tsx` or `<Suspense fallback>`; buttons starting async work with no pending state; `fallback={null}`.

## E4. Loading states hold the page's shape — SHOULD FIX
A spinner collapses the page, then everything jumps when content arrives; a skeleton occupies the loaded content's box (`.row-skeleton { height: 48px; }`, the loaded row's real height). Spinners are for an action inside a control (a submitting button), skeletons for content.
**Hunt for:** a centered spinner as the loading state of a list, table, card grid or page; skeletons with a different height or row count than the loaded content; `dynamic()` / `lazy()` with no sized fallback.

## E5. Persisted state is correct on first paint — SHOULD FIX
A theme flashing light before dark, a sidebar rendering open then snapping shut, a tab resetting then jumping: each is a value read in `useEffect` after first paint. Fix by where the state lives: theme, a blocking inline script in `<head>` setting the class or `data-theme` before paint (`next-themes` does; the finding is a hand-rolled toggle); server-rendered layout state (sidebar, density), a cookie read on the server; client-only state, `useState(() => readStoredValue())` and nothing size-dependent rendered until known.
**Hunt for:** `useEffect` reading `localStorage` then setting theme, sidebar, layout, tab or density; `dark:` classes applied by a client-only hook; `useState(false)` followed by a correcting effect.

## E6. Changing numbers and labels don't shift the layout — SHOULD FIX
Proportional digits jitter a ticking counter or price, and a "Save" to "Saving…" label changes button width and shoves its neighbors. Use `font-variant-numeric: tabular-nums` (Tailwind `tabular-nums`) and a fixed or minimum button width.
**Hunt for:** counters, timers, prices, percentages, table number columns and pagination without `tabular-nums`; buttons with swapping labels and no fixed width.

## E7. Font weight never changes on interaction — SHOULD FIX
Bold on hover or selected reflows text and shifts siblings. Keep the weight constant and signal state with color or background (`.tab { font-weight: 500; } .tab[aria-selected="true"] { color: var(--gray-12); }`).
**Hunt for:** `font-weight` inside `:hover`, `.active`, `.selected`, `[aria-selected]`, `[data-state="active"]`; `hover:font-medium`, `data-[state=active]:font-semibold`.

## E8. Late UI doesn't push content — SHOULD FIX
A cookie banner, announcement bar, install prompt or verify-your-email strip that mounts after load moves the page under the user. Overlay it (`position: fixed`, safe-area padding per C8) or reserve its space from first paint by deciding on the server.
**Hunt for:** banners rendered conditionally at the top of the layout after a client-side check.

## E9. Stacking comes from a scale — SHOULD FIX
`z-index: 9999` puts a toast behind a modal, clips a dropdown under a sticky header and loses a tooltip inside a dialog, only when two layers meet. Use tokens (`--z-dropdown: 100; --z-modal: 200; --z-tooltip: 300; --z-toast: 400`). If the project has a scale, move strays onto it; if not, don't invent one mid-sweep: fix provable collisions (toast under modal) and note the rest. Where a component only needs its children contained, `isolation: isolate` beats a z-index. Device list: "open a modal, trigger a toast, open a dropdown inside the modal, hover a tooltip inside the dropdown".
**Hunt for:** `z-index` over 100 that isn't a token; `z-[9999]`, `z-50` without a system; portaled and non-portaled overlays mixed.

## E10. Long content is handled — SHOULD FIX
Real data has a 90-character project name, an email with no break opportunity and a German user name. Use `truncate`, `line-clamp` (`-webkit-line-clamp: 2` with `-webkit-box` and `overflow: hidden`), `overflow-wrap: break-word`; a flex child needs `min-width: 0` before `text-overflow: ellipsis` works. Truncation needs an escape hatch (a `title`, a tooltip or an expand control): an ellipsis with no way to read the rest hides data.
**Hunt for:** cards, table cells, sidebar items, breadcrumbs and avatars-with-names rendering user-generated strings with none of those.

## E11. Decorative layers don't steal clicks — SHOULD FIX
A gradient overlay, glow or illustration over a control swallows its clicks, working on the developer's viewport and failing where they overlap: `pointer-events: none` on decorative layers, and `user-select: none` on code-built illustrations.
**Hunt for:** absolutely positioned decorative elements (gradients, noise, glows, fades) without `pointer-events: none`.

## E12. Optimistic updates revert on failure — SHOULD FIX
One that never reverts shows the user a lie. On failure restore the previous value and say so ("Couldn't update. Try again.").
**Hunt for:** state set before an `await` with no `catch` restoring it; `onMutate` with no `onError` rollback (React Query); `useOptimistic` with no error surface.

## E13. Copy actions confirm — POLISH
A copy button with no feedback gets clicked three more times: swap to a checkmark for about 1.5s.

## E14. Walk the app as a new user — always
Device list: "sign up with a fresh account and screenshot every screen before adding any data"; "DevTools Network Offline, then click through the main views"; "throttle to Slow 3G and watch what each screen shows while it waits"; "hard-refresh every route with dark mode and a collapsed sidebar saved". Report these as checks to run, never as verified.
