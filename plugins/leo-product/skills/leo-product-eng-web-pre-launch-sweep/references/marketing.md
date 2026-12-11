# Lane I — Marketing & SEO

Runs only when the recon found marketing routes: landing, pricing, blog, docs or changelog. These are the pages a stranger sees first, the pages that get shared and the pages a crawler reads, with one visit to make their case. Their failures differ from product UI: the link preview with no image, the page that performs at the visitor, the blog fetched from the CMS on every request. Owning skill: `leo-product-design-visual-foundations-rules`. Static generation of content routes is B15 and fabricated proof is H2; count each once.

## I1. Every public route has a title and description — BLOCKER
A page with no `<title>` shows its URL in the tab, search results and link previews; the framework default ("Create Next App") is worse. Set a root `metadata` with `metadataBase: new URL("https://example.com")` (without it relative OG image URLs resolve to `localhost` in production), `title: { default: "Product", template: "%s · Product" }` and a description; dynamic routes use `generateMetadata` (`title: post.title, description: post.excerpt`).
The template and per-route wiring are a fix; the words are content: take the title from the page's `<h1>` and the description from existing copy (hero subhead, post excerpt). With nothing to take them from, flag it (Hard Rule 6).
**Hunt for:** the root layout's `metadata` / `<head>`; public routes with no `metadata`, `generateMetadata` or `<title>`; the same title on every route; dynamic routes with static metadata.

## I2. Shared links have a preview — SHOULD FIX, BLOCKER for a launch that depends on sharing
Launch day is people pasting the link into Slack, X, iMessage and LinkedIn. No Open Graph image gives a bare URL; a broken one gives a grey box. Wire `openGraph: { images: [{ url: "/og.png", width: 1200, height: 630 }] }` and `twitter: { card: "summary_large_image" }`. If no OG image exists in the repo it goes on the human list (it can't be invented). Blog and docs pages get per-page images only when a generator exists; otherwise the site-wide one is fine. Device list: "paste the production URL into Slack and iMessage and look at the preview".
**Hunt for:** `openGraph` / `twitter` in metadata, or `og:image` / `twitter:card` tags; an `opengraph-image` file in the app directory; an image path missing from `public/`; an image under 1200×630.

## I3. Crawlers can find the real pages and not the fake ones — SHOULD FIX
A leftover `Disallow: /` (de-indexes the whole site) or a site-wide `noindex` from staging is a BLOCKER. The scaffolding routes from H10 go in `disallow` as a second layer.
**Hunt for:** `robots.txt` / `robots.ts` (missing or leftover staging rules); `sitemap.xml` / `sitemap.ts` (missing, or listing `/proto`, `/lab` and auth-gated routes); `<link rel="canonical">` on pages reachable at more than one URL.

## I4. Favicon and app icons are the product's — SHOULD FIX
Check the icon on a dark tab bar (G6). A missing icon asset is the human list.
**Hunt for:** the framework's default `favicon.ico`; no `apple-touch-icon` (iOS screenshots the page instead); no SVG icon; a manifest with default `name` / `short_name`.

## I5. Motion maps to user input — SHOULD FIX
Every section fading up on scroll, scroll hijacking, parallax that isn't 1:1, an auto-advancing carousel: all move without being asked, and scroll reveals hide content from fast scrollers, print and slow JavaScript. Removing them changes the design, so it's an ask, not a silent fix. Two defects are fixed outright: content stuck at `opacity: 0` when the observer never fires (no-JS, reduced motion, print), and an auto-advancing carousel with no pause control (also a WCAG failure).
**Hunt for:** `whileInView`, `useInView`, `IntersectionObserver` driving opacity or translate on content sections; AOS / ScrollReveal / GSAP ScrollTrigger entrances; `wheel` listeners with `preventDefault`; `scroll-snap` on the page itself; carousels with `autoplay` / `setInterval`.

## I6. Intro animations play once per session — POLISH
A hero entrance replaying on every return to the homepage is a tax. Gate on `sessionStorage` (not `localStorage`): `if (sessionStorage.getItem("hasSeenIntro")) setSkipIntro(true); else sessionStorage.setItem("hasSeenIntro", "true");` in an effect.

## I7. Heroes don't shift or overflow — SHOULD FIX
The hero is the LCP element. Fonts preloaded (B2), the hero image preloaded with dimensions (B1, B3), `min-height: 100svh` not `100vh` or `100dvh` (C7), the headline with `text-wrap: balance` (H5) checked at 375px, where a long word at a large size overflows (C17).

## I8. Nav submenu content lives in the DOM — SHOULD FIX
Submenus that mount content on hover are invisible to crawlers and assistive tech and unreachable on touch. Render the content always, hidden visually, revealed by hover and focus: `<button aria-expanded="false" aria-controls="products-menu">Products</button><div id="products-menu" class="submenu" hidden>…</div>`.
**Hunt for:** `{isOpen && <Submenu />}` in the marketing header; submenus opened by `onMouseEnter` only, with no click or focus path.

## I9. CTAs know who's looking — SHOULD FIX
A logged-in user told to "Sign up" hits a dead end or an erroring form: logged-out visitors get "Get started", logged-in users "Go to dashboard". Resolve it on the client so the page stays static (B15); reading cookies in the layout opts the whole page out of static rendering.
**Hunt for:** hero and header CTAs with a hardcoded `/signup` href in an app that has auth.

## I10. The conversion path works end to end — BLOCKER
The flow that pays for the launch: landing, CTA, signup or checkout, first screen. Every link resolves, pricing on the page matches checkout, the plan the button names is the plan checkout opens, and the post-signup redirect lands somewhere that exists. Mismatched prices and test-mode payment links are blockers at the top of the report; they're findable from code but not fixable without the user, so state both values and ask which is right.
**Hunt for:** CTA hrefs to routes that don't exist; hardcoded price strings vs the billing config; test-mode payment keys or links (`buy.stripe.com/test_`, sandbox checkout URLs); `mailto:` and social links with placeholder handles; waitlist and newsletter forms whose `action` or handler posts nowhere.

## I11. Docs are for copying — POLISH
Every code snippet has a copy button that confirms (E13). Pages are available as markdown (a "Copy as Markdown" button or `.md` URLs), serving people and the LLMs reading the docs. Concepts get a visual example, not only code.

## I12. Blogs and changelogs are feeds — POLISH
RSS at a predictable path (`/blog/rss.xml`, `/changelog/rss.xml`), linked from `<head>` with `<link rel="alternate" type="application/rss+xml">`; dates in `<time datetime>`.

## I13. Analytics and consent are wired, once — SHOULD FIX
Launch traffic is the traffic you most want measured, and the day people find the snippet was only on the homepage, loaded twice, or blocking render. Whether a consent banner is needed is a legal decision: note what tracking exists and leave it on the human list.
**Hunt for:** analytics or tag scripts in the root layout vs one page; the same snippet included twice; third-party `<script>` without `async` / `defer` or the framework's script strategy; a cookie banner that pushes content down on mount (E8) or covers the mobile CTA (C15).

## I14. Look at it as a stranger — always
Device list: "open the production URL in a private window on a phone over cellular"; "paste the URL into Slack, X and iMessage and check each preview"; "run the production build through Lighthouse on mobile and read LCP and CLS"; "click the primary CTA and complete the whole flow with a real card in live mode, then refund it"; "view source and confirm the headline and body copy are in the HTML". Report these as checks to run, never as verified.
