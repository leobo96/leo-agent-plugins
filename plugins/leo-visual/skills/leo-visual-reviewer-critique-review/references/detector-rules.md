# Detector taxonomy: named tells, reasoned ignores

Mechanisms extracted and rewritten from Impeccable's detector (see
`NOTICE.md`): a shared vocabulary of rule ids for the moves generated
design falls into, so a finding can be named, searched, waived and
compared across reviews. This is a taxonomy for a reviewing agent, not an
engine: no scanner runs, no hook fires, and a rule hit is evidence to
look, never a verdict by itself. The brief and the brand can make any hit
deliberate; the reviewer's job is to tell reflex from choice.

## Slop tells (reads as machine-made)

Colour and glow:

- `ai-color-palette` — purple/violet gradient, or neon on a dark ground,
  chosen by reflex rather than by brand.
- `cream-palette` — warm cream/beige ground as the default "tasteful"
  answer, whatever the subject.
- `gradient-text` — gradient clipped into headline text as decoration.
- `dark-glow` / `radial-halo` — glow and halo lighting standing in for a
  visual idea.
- `gray-on-color` — grey text on a coloured ground instead of a tint of
  the ground's own hue.

Cards and borders:

- `nested-cards` — cards inside cards; containment doing the work that
  spacing and hierarchy should do.
- `icon-tile-stack` — a rounded-square icon tile above every heading.
- `side-tab` — a coloured bar down one side of a rounded box.
- `identical-card-grid` — the same card repeated for unlike content.

Typography:

- `overused-font` — the current default faces (the list ages; judge
  whether the face was chosen for this subject or merely reached for).
- `kicker-above-heading` — a tiny tracked uppercase label above every
  heading.
- `flat-type-hierarchy` — sizes too close to rank anything.
- `italic-serif-display` / `oversized-h1` — display mannerisms carrying
  no information about the subject.
- `all-caps-body`, `wide-tracking`, `tight-leading`, `line-length` —
  text set against reading.

Layout and content:

- `monotonous-spacing` — one spacing value everywhere, so nothing groups.
- `cramped-padding`, `body-text-viewport-edge` — content pressed against
  its container or the viewport edge.
- `hero-metric-template` — the big-number stat block as hero, whatever
  the subject's most characteristic thing is.
- `section-numbering` — 01 / 02 / 03 on things that are not a sequence.
- `marketing-buzzword`, `em-dash-overuse` — copy tells; flag, then let
  the copy review own the words.
- `glassmorphism` — blurred translucent panels over a flat ground, with
  nothing meaningful behind them to blur.
- `emoji-icon` / `sparkle-badge` — emoji as interface icons, or the
  sparkle badge pasted on every AI feature instead of naming what it does.
- `monospace-costume` — monospace worn as a "technical" costume where no
  code, data or tabular figure justifies it.
- `bento-before-content` — bento grid sized before the content is known;
  form dictating what the material must pretend to be.
- `motion-tells` — fade-in-up on every block, staggered children
  everywhere, hover scale on non-clickable cards, pulsing blobs: motion
  as decoration where one authored moment was needed.
- `everything-centred`, `one-bubbly-radius`, `stock-hero` — centred
  everything, one radius on every element, stock or grey-box hero,
  headline-left/screenshot-right by reflex, equal boxes for unequal
  content, logo marquee, shape-assembled illustrations, generated
  doodles or mascots, sparklines and progress rings standing in for
  content, aphoristic cadence and theatre phrases in copy.
- `fabricated-proof` — invented statistics, testimonials, logos or
  customer counts. Not waivable: this is a floor failure (see gates).

## Quality defects (wrong in any era)

- `low-contrast` — text under 4.5:1 (3:1 large) on its actual ground.
- `tiny-text` — body or label text below the legibility floor for the
  medium (phone width for web, back of the room for slides).
- `broken-image`, `content-hidden-at-rest` — assets missing, or content
  still invisible after every reveal has run.
- `text-overflow`, `clipped-overflow-container` — content escaping or
  clipped by its box, canvas or viewport.
- `skipped-heading` — heading levels skipped, so the outline lies.
- `focus-invisible` — interactive elements with no visible focus state,
  on web and Operate surfaces alike; keyboard reachability and task
  completion on top of it are the Operate lens's checks.
- `design-system-drift` — colour, font, size or radius values that exist
  nowhere in `DESIGN.md` or the token source.

## Ignores: explicit, scoped, reasoned, expiring

- An ignore names the rule id, the scope (this page, this deck, this
  project) and the reason in one sentence: "Inter is the licensed brand
  face", "cream ground is the bakery's packaging colour". No reason, no
  ignore — the hit stands as a finding.
- Ignores live where the next reviewer will find them: the decision log
  or the report's waived section, never only in chat.
- A stale ignore is reported: when the hit no longer exists, the ignore
  is dead weight that will mask the next real hit. Recommend deleting it.
- Ignoring a slop tell is a design decision the owner can make. Ignoring
  a quality defect is not: low contrast and broken assets are floor
  failures whatever the brand says.
- Count unwaived slop hits by cluster, not by instance: one eyebrow is a
  choice, an eyebrow above every heading is the template showing. The
  cluster count feeds the slop grade in `scoring-and-report.md`.
