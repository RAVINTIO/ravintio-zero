---
title: "Discovery - 0000653-rule-7-done-field-order"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000653-rule-7-done-field-order

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds prior runs and `src/` holds source |
| Git pre-flight | `feat/0000653-rule-7-done-field-order`, cut by the driver, 0 commits |
| Skills inbox | empty |
| Track | full |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.172.0`. The merge queue sets the next version, a minor bump.
- Prior features (`plan/_archive/`): latest is 0000633-monitor-expiry-rearm (2026-11-29), step 20 of this initiative.
- Constraining ADRs: ADR-0348 (`build-log-mark.mjs`), ADR-0364 (marker insert position). No later ADR replaces either one.
- Component map: one component, `ravintio-zero`. Pack files live in `src/ravintio-zero/` and mirror to `ravintio-zero/`.

## Step input

- Initiative 0000613 step 33, entry 0000648, bump minor, lane `build-log`, after step 17 (merged).
- Repo instructions (`ravintio-overrides/instructions/`): four custom files, none change this step.
- Decisions rows naming step 33: none.
- Queue items naming step 33: none.
- Rule 7 is Check 7 in `ravintio-zero/scripts/build-log-check.mjs`. It reads `fields[1] === "inline"` or `fields[0] === "docs"`.
