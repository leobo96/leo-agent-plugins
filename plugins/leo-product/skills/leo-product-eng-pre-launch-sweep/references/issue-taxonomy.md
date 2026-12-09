# Issue taxonomy and per-page checklist

Distilled from gstack (MIT) `qa/references/issue-taxonomy.md`; a rewrite, not a copy. Use it to label and rank findings in a sweep report.

## Severity
| Severity | Definition | Examples |
|---|---|---|
| critical | blocks a core workflow, loses data, or crashes | submit shows an error page, checkout broken, data deleted without confirmation |
| high | major feature broken, no workaround | search returns wrong results, upload fails silently, auth redirect loop |
| medium | works with noticeable problems, a workaround exists | load over 5s, validation missing but submit works, layout broken on mobile only |
| low | cosmetic | footer typo, 1px misalignment, inconsistent hover |

## Categories
1. **Visual/UI:** overlap, clipped text, horizontal scrollbar, broken images, wrong z-index, font or color inconsistency, animation jank, dark-mode issues.
2. **Functional:** broken links, dead buttons, validation missing or bypassed, wrong redirects, state lost on refresh or back, double-submit and stale data races, wrong search results.
3. **UX:** dead ends and missing breadcrumbs, missing loading indicators, interactions over 500ms with no feedback, "Something went wrong" with no detail, no confirmation before destructive actions, inconsistent patterns across pages.
4. **Content:** typos, outdated text, placeholder text left in, text cut off with no ellipsis, wrong labels, missing or unhelpful empty states.
5. **Performance:** loads over 3s, janky scroll, layout shift, over 50 requests on one page, unoptimized images, blocking JS.
6. **Console/errors:** uncaught exceptions, failed 4xx/5xx requests, deprecation warnings, CORS, mixed content, CSP violations.
7. **Accessibility:** missing alt text, unlabeled inputs, broken keyboard navigation, focus traps, wrong ARIA, low contrast, content a screen reader cannot reach.

## Per-page checklist
1. Visual scan: layout, images, alignment.
2. Click every button, link and control: does each do what it says?
3. Forms: empty submit, invalid data, long text, special characters.
4. Navigation: every path in and out, back button, deep links, mobile menu.
5. States: empty, loading, error, full or overflow.
6. Console: any new error or failed request after each interaction.
7. Responsiveness where relevant.
8. Auth boundaries: never sign the user out or switch accounts yourself; ask for the signed-out or other-role view.
