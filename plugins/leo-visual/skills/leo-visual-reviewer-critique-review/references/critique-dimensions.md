# Seven-dimension critique

Structure extracted and rewritten from designer-skills' visual-critique
(see `NOTICE.md`), adapted to every surface by declared mode
(Persuade, Read, Experience, Operate). Each dimension is judged as observation → problem → fix, and
rated pass / minor / major before it is scored: a major in a dimension
caps that dimension's score (see `scoring-and-report.md`). One earned
emphasis zone per surface; emphasis everywhere is hierarchy nowhere.

## 1. Hierarchy

Entry point, eye flow, weight distribution. The first thing seen must be
the subject's most characteristic thing, sized decisively above the rest
— a primary element that is not clearly larger or heavier than its
neighbours (roughly one and a half times the visual weight) is not
primary. Web: hero names subject, audience and job in the first screen;
section order follows the visitor's argument. Slides: action titles in
sequence tell the story alone; the cover promises what the deck proves.

## 2. Brand consistency

Mood, voice and token alignment against `DESIGN.md` and the real brand
assets. Colours, type roles and shapes come from the system; drift is
named by token (`design-system-drift`), not by taste. A surface that
could be rebranded by swapping the logo fails here and at the mirror
test. Recorded exceptions with reasons are decided, not findings.

## 3. Composition

Balance, whitespace, rhythm, grouping. Spacing must group: tight within,
generous between, and varied enough that sections read as units
(`monotonous-spacing` is the failure). One container width and one grid
logic per page; one layout skeleton per deck section type, varied by
role, not by whim. Alignment drift and image crops that fight the grid
are Finish detail unless they break reading order.

## 4. Typography

Scale, readability, consistency, token compliance. Type roles are few
and distinct; hierarchy is carried by size and weight before colour.
Measure stays readable (body measure guided by 65–75ch from the column, never a character cap imposed on the column, display at most 6rem, tracking not
below -0.04em, headings balanced; long lines and justified body text are
findings), type only from the project's scale with no one-off sizes,
amounts and figures in columns in tabular numerals with one decimal
format,
leading lets lines breathe, tracking is not decoration. Slides: body
text readable from the back of the room or it is two slides; four levels
of text contrast at most, each earned.

## 5. Colour

Contrast on the actual ground, palette coherence, semantic use. Text
meets 4.5:1 (3:1 large); secondary text on colour is tinted from the
ground's hue, never grey (`gray-on-color`). One vivid element per view,
never as background, unless the system says otherwise; colour never
carries meaning alone — status and selection carry an icon, label or
shape as well, and a lightness difference alone is not enough. Every
colour is a palette token (no one-off hex), non-neutral colours stay
within the project's limit, and neutrals are one warm or cool family
across the surface, never mixed. Dark grounds are a decision with a reason, not a
default mood.

## 6. Affordance

What looks actionable, and whether the one action is obvious. Web: one
primary action per view, labelled with the verb the visitor came for;
links look like links, buttons like buttons, and nothing decorative
impersonates either. Pricing and signup paths state their terms where
the decision is made. Slides: the action the audience must take is
stated, not implied; diagrams label what to look at. Operate: state visibility (hover, pressed, disabled, loading, selected,
error) is judged here as visual evidence; whether the state machine is
complete and recoverable is the Operate lens's call.

## 7. Information density

Cognitive load, priority, scanning. Density is judged against the mode:
Persuade earns its keep with one argument per section and proof beside
the claim; Read earns it with structure a scanner can navigate;
Experience lets the work carry the page; Operate density is judged by
task scanning — grouping by job, alignment that survives real data,
worst-case content without collapse — not by how much fits. Slides: one idea per slide,
structured density allowed when an action title, one diagram and a
source line carry it — paragraphs pasted from a document are the
failure. Consecutive dense slides without pacing relief, and a deck
whose speaker notes are empty, are findings here.

## Motion and intensity (judged inside composition and affordance)

One authored motion moment, not scattered effects or one identical
entrance per section; exponential ease-out from a visible default;
reduced-motion path always (floor). Intensity is a dial the brief sets:
bolder amplifies one scoped element and must survive the skeleton test
(the layout still reads with decoration removed), quieter desaturates
and drops weight without losing hierarchy, delight is earned,
proportionate and still welcome at the hundredth use — in Operate it
never delays the task. Polish triage order: blocked paths, missing
states, flow drift, then visual detail.

## Persuade checks (mode Persuade only)

Claims only from supplied proof, placeholders marked `[Needs proof: …]`
and never presented as real; illustrative names, round numbers and
stock testimonials are fabricated proof. Named objections answered where
they arise, real risk reversal beside the ask, the page promise matches
the ad or link that sent the visitor, one primary action with terms
stated at the decision point. Ship floor for a public page: title, meta,
favicon, share image, landmarks, alt text, skip link, designed 404,
privacy/terms reachable. A failed Persuade check is P1, not a deferred
note.
