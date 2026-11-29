---
title: "Discovery - 0000617-build-log-marker-order"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000617-build-log-marker-order

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.
> Unreadable signal: say so, and coaching proceeds.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds 183 archived runs beside the source in `src/`. Assumed with no question. |
| Git pre-flight | `feat/0000617-build-log-marker-order`, cut by the driver from `initiative/0000613-full-backlog` in `plan/.initiative-worktrees/step-4`. The initiative step skips the main-up-to-date question. |
| Skills inbox | empty |
| Track | `full` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`, `product.yml`): `0.152.0`. Step 4 plans a minor bump to `0.153.0`. The merge queue sets the released version.
- Prior features (`plan/_archive/`): the latest are 0000583-step-temp-cleanup-after-merge (2026-11-26) and 0000576 (phase Start checked against artifact commits). Check 10 of `build-log-check.mjs` came from 0000576.
- Constraining ADRs: ADR-0353 (the `docs` class for a unit with no executable check) keeps `Done:` lines of class `docs` under the RED and GREEN rule. ADR-0352 (private temp folder) applies to test scratch.
- Component and data ownership: the `ravintio-zero` pack owns `build-log-check.mjs`. The edit lands in `src/ravintio-zero/scripts/` and mirrors to `ravintio-zero/scripts/`. No data store changes.

## Step findings

- Backlog entry: 0000609, "Build log check rejects batched, backdated, and early markers". It asks for three new failures in `build-log-check.mjs`.
- Existing tests: `test-0000248-req-002-build-log-wall-clock-check.sh` and `test-0000358-req-002-003-build-log-checks.sh` cover the current checks. A later P1 scan lists any other suite that pins the script or the ship text.
- Ship runs the check at Step 3, before the archive. A check that needs an archive line cannot pass at that point, so P1 names the artefact that each phase can show.
- Decision rows: nine rows name step 4. The build log records each one.
- Queue: no item names step 4. The queue folder is empty.
- Baseline run: started at 2026-11-29T09:02:57Z, output outside the repo.
