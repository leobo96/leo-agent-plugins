# money-primitive

**Rule:** Money is integer minor units or Decimal.js, never float math.

**Why:** float math on money produces cent drift; one primitive owns rounding and currency mixing.

**Detection:** `$G 'class Money\b|Decimal\(' --include='*.ts' .` and `grep -l decimal.js package.json`

**Kind:** code-helper · **Mode:** ASK

**Questions:** (1) integer minor units vs Decimal.js (if Decimal.js is a dependency use it); (2) the repo's currency type; (3) minor-unit scale per currency; (4) rounding mode.

**Template:** `prereqs/templates/money-primitive/money.ts` (+ `money.test.ts`) (minor-unit integers, half-away-from-zero rounding, `Money.total` with an injected converter).

**Adapt:** `Currency`, `MINOR_PER_MAJOR`.

**Where to place:** default `src/shared/money/`; the domain package's value-objects folder.

**How to implement:**
1. Answer questions. 2. Copy. 3. Replace float arithmetic in new code; migrating old code is a separate, explicitly requested change.

**Usage:**
```ts
const total = Money.total(rows.map((row) => Money.ofMinor(row.cents, row.currency)), "EUR", convert);
const fee = Money.ofMajor(19.99, "EUR").multiply(0.22);
```

**Verify:** `tsc --noEmit && vitest run money`
