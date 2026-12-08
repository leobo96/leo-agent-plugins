# Building the feature map

Read-only except for the map file. Runs once per repo, then the map is kept current entry by entry (`update.md`).

## 1. Prepare
- Work from the repo root. Record `git rev-parse --short HEAD`: every entry is verified at this commit.
- Tell the developer the scope (whole repo by default) and that the build reads code but changes nothing else.
- Collect the product vocabulary first, so features get product names instead of folder names: the product docs or wiki, the domain map (`Domains`), the e2e journey folders, the tracker's project names.

## 2. Inventory
- List the deployable apps and shared packages from the workspace config.
- For each app, find its user-facing surfaces (routes or pages), its backend entry points (handlers, jobs, listeners) and its tests, from framework conventions and the workspace config.

## 3. Explore by area, in parallel
- Ask the agent budget first. Split by area (web pages, backend modules, event-sourced subdomains, internal tools, infra). Dispatch one read-only exploring agent per area, within the budget.
- Each brief holds: the area's paths, the product vocabulary list, the entry format (`format.md`) and "read-only; return entries, write nothing".
- Each agent returns entries for its area plus the paths it could not place.

## 4. Merge
- The same feature seen from several areas becomes one entry: pages from the web area, modules from the backend area, specs from the e2e area.
- Shared code (UI primitives, event packages, SDKs, infra) goes in the **Shared** section, never repeated per feature.
- A feature with no surface (a job, a listener, an integration) still gets an entry when a user or the business relies on it.

## 5. Coverage
- List every top-level app, package and module folder that no entry or Shared item names under **Unmapped**, one line each with the reason (dead code, tooling, unclear).
- A large Unmapped list means step 3 missed an area: explore it before writing.

## 6. Write and hand over
- Write the map in the format of `format.md`, with the commit and date in its header.
- Show the developer the number of features, the Shared items, the Unmapped list and the low-confidence entries.
- Commit the map like any other change, with the developer's go.
