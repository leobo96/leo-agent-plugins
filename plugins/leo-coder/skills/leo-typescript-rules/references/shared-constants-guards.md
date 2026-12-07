# shared-constants-guards

**Rule:** A shared list lives in one package beside its `isXType` guard.

**Why:** enum types derive from one const array and consumers narrow with the guard instead of re-writing `.some(...)`.

**Detection:** `$G 'export function is[A-Z][A-Za-z]*Type\(value: unknown\): value is' --include='*.ts' .`

**Kind:** code-helper · **Mode:** ASK

**Questions:** is there a shared constants package/folder (name, import alias); which existing lists are read by 2+ apps (candidates to move).

**Template:** `prereqs/templates/shared-constants-guards/coverage.constants.ts` (the shape to copy per list).

**Adapt:** replace the sample taxonomy.

**Where to place:** default `packages/constants/src/`; else `src/shared/constants/`. A package must be a workspace member declared once in the dependency catalog if several apps consume it.

**How to implement:**
1. Create the package/folder if absent (ASK). 2. Copy the shape per shared list. 3. Replace `xs.some(...)` call sites with the guard.

**Usage:**
```ts
const parsed = isCoverageType(input.type) ? input.type : undefined;
export type CoverageType = (typeof coverageTypes)[number];
```

**Verify:** `tsc --noEmit && grep -rn 'as const;' --include='*.constants.ts' <path> | head -3`
