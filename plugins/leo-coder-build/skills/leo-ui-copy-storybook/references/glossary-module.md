# glossary-module

**Rule:** Copy lives in typed glossaries; tests read assertions from them

**Why:** tests and components read one typed copy source; `satisfies Record<Type, string>` fails the build on a new member.

**Detection:** `$G 'satisfies Record<[A-Za-z]+, string>' --include='*.ts' .` and `find . -name 'glossary*' -not -path '*/node_modules/*'`

**Kind:** config · **Mode:** ASK

**Template:** `templates/glossary-module/glossary.ts` + `glossary.test.ts`. (keep templates in their original location; they are install artifacts)

**Adapt:** format and keys.

**Where to place:** default module root `<module>/glossary.ts`; shared keys in the shared constants glossary.

**How to implement:** 1. Decide format. 2. Copy per module. 3. Route all JSX literals through `t(glossary.…)`.

**Usage:** `expect(screen.getByRole("button", { name: portfolioGlossary.cta.continue })).toBeEnabled();`

**Verify:** `Test runner run glossary`
