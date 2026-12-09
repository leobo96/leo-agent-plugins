# Worst-case data pass

Distilled from gstack (MIT) `qa/references/worst-case-values.md`; a rewrite, not a copy. Feed each field plausible hard values a real person or system could produce. Pick by the field's type and real limit; never exceed a limit the data cannot reach, no lorem ipsum, no random noise. Use `example.test` for domains (never resolves).

| Kind | Values to try |
|---|---|
| Person names | diacritics and several parts (José María Fernández de Córdoba); apostrophe and hyphen (Siobhán O'Sullivan-Ní Bhriain); suffix (Robert Ellison Jr.); one name only (Kalani); one letter (O); Chinese 王小明; Japanese, family name first; Korean; Arabic and Hebrew (RTL); emoji (Ana 🌻); family emoji (one glyph, several code points); decomposed accent (n + U+0303); a long name inside a 100-char limit |
| Emails and URLs | long local part with no break points; plus tag (a+billing@example.test); subdomain chain; long URL with a query; internationalized domain |
| Labels and titles | German compound (Datenschutzeinstellungen), a UI phrase about 35% longer than English; Finnish compound; very long team name; file name `Q4 board deck FINAL revised v7 (2).pdf`; English inside Arabic (mixed direction); leading and trailing spaces kept by a paste |
| Counts and numbers | 0, 1, plural forms beyond English (2, 5, 11, 21, 22, 101); 1,000 and 10,000; 1,234,567 and 2,147,483,647; negative balance; German `1.234.567,89 €`; French narrow-space grouping; Indian grouping `₹12,34,567.00`; Arabic-Indic digits; percent over 100 |
| Dates | long month and weekday; a non-English month; "12 seconds ago" and "6 years ago"; missing ("never signed in") |
| Lists | empty (with no empty state written); exactly one (singular copy, no divider after the last row); 500 rows; 51 tags on one item; 12 assignees on one card; two people with the same name |
| Missing optionals | null avatar (initials or placeholder); broken avatar URL (404); null family name; empty string vs null; null role in a row that expects one |

## Common causes behind worst-case breaks
Owning skills for the fix: the `leo-product` module (eng-frontend-craft-rules) (code), the `leo-product` module (design-typography-rules) (type and wrapping).
- A flex or grid child holding text has no `min-width: 0`: long text widens the row.
- An avatar, icon or badge lacks `flex-shrink: 0` and squeezes.
- A fixed width fits only today's longest value.
- Plurals hardcoded (`${n} members` reads "1 members"); use the platform's plural rules.
- Initials from `charAt(0)` or `[0]` break on emoji and decomposed accents; use the first grapheme. Two-letter initials make no sense for one-name and CJK names.
- Numbers, currency and dates skip `Intl` formatting.
- Emails, URLs and compounds have no `overflow-wrap` rule.
- An empty list renders nothing or only a header.
- Truncation hides the full value with no tooltip or detail view.
- Physical `margin-left` and padding instead of logical properties: RTL mirrors badly.
