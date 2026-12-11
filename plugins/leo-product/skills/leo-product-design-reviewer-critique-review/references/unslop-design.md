# Unslop Design

A generated screen is recognized by the accumulation of statistically common choices (indigo gradient, glass cards, emoji icons, centered hero, three feature boxes), each defensible alone. This is a pass over any generated interface: strip the tells, then put a point of view back. A screen with no tells and no opinionated choice is still generic.

## The pass

1. **Squint test:** could this screen belong to ten thousand other products? Find what ties it to this one; if the answer is "the logo", everything else is up for review.
2. **Subtract first.** Walk every icon, line, badge, caption, container and word and ask "what breaks if this is gone?". If nothing, delete it ("adds visual interest" and "fills the space" are why the model put it there). Walk again after the first round. Deletion is free and adds no new tells.
3. **Sweep what is left in order:** color, typography, layout, decoration, iconography, on-screen copy, motion (color first: it is the loudest tell).
4. **Put a point of view back** (last section).
5. **Final read:** "what here would make a designer suspect a model built this?" Fix it; repeat until nothing.

## Tells

**Color**
- Indigo, violet and the blue-purple family (`bg-indigo-500`) as the brand color: purple is fine, unchosen purple is not. Derive the palette from the product's domain, brand or content (OKLCH skill).
- More than one gradient per screen, or any without a job (gradient hero, border and text on one page). Keep at most one, built from the chosen palette.
- Dark with glowing borders and neon accents as "premium tech". Pick the default theme from where and when the product is used; dark mode needs its own surface logic.

**Typography**
- Gradient text (`bg-clip-text text-transparent bg-gradient-to-r`): costs contrast. Solid color.
- The default stack (Inter at `font-black tracking-tight`, centered) with nobody having chosen it. Make one distinctive typographic choice per project; it de-slops more than any other single change.

**Layout**
- The template hero: pill badge ("✨ Announcing v2.0"), centered headline, one-line subhead, primary plus "Learn more", gradient orb. Lead with the actual product (real screenshot, live demo) instead.
- Three cards with an icon, a heading and two lines for any features section; bento grids sized before the content is known. Let the features dictate the form: one that matters gets full width with a screenshot, six small ones a compact list, unequal features unequal space.

**Decoration**
- Glassmorphism (`backdrop-blur`, translucent fill) over a flat background: it needs something meaningful behind it (photo, video, layered content).
- Blurred orbs and animated blobs behind the hero: delete; if the background feels empty, the content is too weak.
- Border, shadow, ring and gradient on one card: pick one depth system (surfaces skill). `rounded-2xl` is not every radius: radii come from a scale and nested radii are derived.

**Iconography**
- Emoji as icons (🚀⚡🔒✨): platform-dependent, off-palette, placeholder. One real icon set, one stroke width, or none.
- The ✨ sparkle badge on every AI feature: the copy says what the feature does, or the badge is noise.

**Fabricated proof**
- "Trusted by 10,000+ developers" on an unlaunched product, stock-avatar testimonials, a logo wall nobody agreed to. Real numbers, real quotes with real names, or nothing.

**Copy on the screen**
- A headline any competitor could paste unchanged ("Build faster. Ship smarter."). Run interface copy through the unslop-writing skill; copy is part of the design.

**Motion**
- `fade-in-up` on every scroll block, staggered children everywhere, `hover:scale-105` on non-clickable cards, pulsing blobs. Scroll entrances on static marketing content are almost always noise; the animations skill has the decision tree.

## Looking designed by someone

Evidence of choices only this product would make:

- **Derive the palette from something real:** the domain, an existing brand artifact, the content's own colors.
- **One distinctive type decision:** a display face with a point of view, an unusual size contrast, a deliberate pairing. One, not three.
- **Show the actual product:** real screenshot, real data, a working embed, not abstract illustration.
- **Let content break symmetry:** an odd number of features, one oversized item, a section that is one sentence.
- **Repeat a signature:** one distinctive element (corner treatment, rule weight, motif) used consistently beats ten borrowed ones used once.
- **Restraint:** the confident version usually has fewer effects. Adding "personality effects" on top of a stripped screen is re-slopping.

## Final audit

Squint once more: "what would make a designer think a model built this?" (survivors: a leftover glow, a returned emoji, a gradient with no job) and "name the one choice a competitor couldn't copy-paste". If nothing answers, return to "Looking designed by someone".
