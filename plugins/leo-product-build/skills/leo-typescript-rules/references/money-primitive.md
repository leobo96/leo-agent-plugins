# money-primitive

## Detection

`$G 'class Money\b|Decimal\(' --include='*.ts' .` and `grep -l decimal.js package.json`

## Where to place

default `src/shared/money/`; the domain package's value-objects folder.

## Template

`templates/money-primitive/money.ts` (+ `money.test.ts`) (minor-unit integers, half-away-from-zero rounding, `Money.total` with an injected converter). (keep templates in their original location; they are install artifacts)

## Adapt

`Currency`, `MINOR_PER_MAJOR`.

## How to implement

1. Answer questions. 2. Copy. 3. Replace float arithmetic in new code; migrating old code is a separate, explicitly requested change.

## Verify

`tsc --noEmit && Test runner run money`

