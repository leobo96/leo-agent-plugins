# Claim ledger

Every number and load-bearing claim in the copy gets one row. The ledger is
built before the sweeps and shown in the report; a rewrite may only use
claims whose row supports them.

| Claim | Source | Date | Public-safe |
|---|---|---|---|
| as written, quoted | where it can be checked | when it was true | yes / anonymised / no, with basis |

## Rules

- **Source** means a place a sceptical reader could check: a dashboard, a
  repo, a published page, a dated record the author holds. "I remember" is
  not a source; the row says `unsourced` and the claim is a finding.
- **Date** is when the number was measured, not when the copy was written. A
  number older than the work it describes is flagged stale.
- **Public-safe** states the basis: already public, anonymised beyond
  recognition, permission given, or the author's own work. No basis means
  not public-safe, whatever the author's intent.
- Team results phrased as solo work, and solo work phrased as team results,
  are both ledger failures. The row records whose result it was.
- Ranges and approximations keep their shape. "About 700" never becomes
  "700+", and a best case never becomes the typical case.
- A claim cut from the copy leaves the ledger too. A claim added by a rewrite
  enters the ledger first, with its source, or it does not enter the copy.

## Severity

- Unsupported load-bearing claim: P1. False, inflated or not public-safe: P0.
- Stale number presented as current: P1. Stale number dated in the text: no
  finding.
- Decorative claim with no load (an adjective doing no work): P2, cut it.

## In the report

Show the full ledger for site copy; for a work note, show the rows behind
its numbers and its confidentiality check. Rows marked `unsourced` or not
public-safe are listed again as findings with their IDs, so the author can
answer them one by one.
