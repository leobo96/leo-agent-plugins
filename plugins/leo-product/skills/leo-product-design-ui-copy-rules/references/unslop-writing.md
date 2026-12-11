# Unslop Writing

AI prose is recognized by accumulated habits (the same fifty words, sentence shapes and punctuation crutches), not one mistake. This is a pass over any prose: strip the tells, then put a voice back; clean text with no voice is sterile, and sterile is its own tell.

## The pass

1. Read once for what the text is trying to say; you cannot rewrite a sentence you have not understood.
2. Sweep in order: words, sentences, punctuation and formatting, claims (each layer hides behind the one above).
3. Put a voice back (last section).
4. Final read: "which sentence would make a reader suspect a model wrote this?" Fix it; repeat until none.

## Words

- **Plain word for the model word:** delve into, dig into / look at; crucial, pivotal / important, or name the consequence; leverage, utilize / use; facilitate / help; foster, cultivate / build, grow; enhance / improve, or the specific change; showcase / show; underscore / show, stress; landscape, tapestry (abstract) / field, or delete the sentence; garner / get; additionally / also; numerous / many; in the event that / if. Same for metaphor jargon (substrate, wedge, vector, north star, flywheel, primitive as a noun, harness and scaffolding as metaphors, paradigm, nexus): use the concrete word.
- **"Is" and "has"** beat serves as, stands as, boasts, features, offers.
- **Delete filler:** in order to / to; due to the fact that / because; "it is important to note that" / delete.
- **Cut adverbs or fix the verb:** "runs quickly" is "is fast", or the number; "significantly improves" is the measured delta.
- **Promotional adjectives out:** vibrant, stunning, groundbreaking, renowned, seamless, robust, nestled. Describe the thing.

## Sentences

- **"Not just X, but Y":** state Y.
- **Break the rule of three:** count the real items; two is two, five is five or the two that matter.
- **False ranges** ("from startups to enterprises"): list the things or name the one that matters.
- **Repeat the word:** do not cycle synonyms (component, element, widget, control) for one thing.
- **One idea per sentence;** split or drop a clause the reader must backtrack over.
- **Name the actor:** "the compiler validates queries", not "queries are validated" (passive only when the actor is unknown or irrelevant).
- **Hedge once at most:** "may", not "could potentially possibly be argued".

## Punctuation and formatting

- **No em dashes.** Periods or commas; not parentheses, en dashes or spaced hyphens (same rhythm).
- **Colons introduce lists and examples only,** not mid-sentence connectors.
- **Bold is for scanning.** Do not bold every proper noun or phrase; convert inline-header lists ("**Performance:** performance improved...") to prose.
- **Sentence case headings.** No decorative emojis in headings or as bullets.
- **Straight quotes in source prose** (markdown, commits, comments, docs source); rendered UI copy uses real typographic characters.

## Claims

- **Puffery out** ("a pivotal moment", "a testament to", "setting the stage for"): state the event, let the reader judge the size.
- **Name the source or cut the claim** ("experts believe", "industry reports suggest"); a name-drop list with no quote: pick one and say what it said.
- **Delete the trailing "-ing" clause** ("..., highlighting the importance of testing", "..., ensuring reliability"): give the point its own sentence with evidence, or cut it.
- **No generic conclusions** ("the future looks bright"): end with a plan, a fact, or just end.
- **No chatbot residue** ("I hope this helps!", "Great question!", "Certainly!").
- **Mechanism or number, not a feeling:** "`.toSQL()` returns the exact string sent to the database", "a column rename fails the build", not "SQL you can read".

## Sounding like someone

- **Have a reaction;** real reactions are mixed ("impressive, and a little unsettling").
- **Vary the rhythm:** uniform sentence length is machine-readable.
- **Use "I" when it fits.**
- **Specific over evocative:** "something unsettling about agents churning away at 3am", not "this is concerning".
- **Let a little mess in:** a tangent, an aside, an admission of uncertainty.

## Final audit

One question: "what here would make a reader think a model wrote this?" Look for survivors (a leftover "leverage", a rule of three, a paragraph with no opinion) and re-read until it comes up empty.
