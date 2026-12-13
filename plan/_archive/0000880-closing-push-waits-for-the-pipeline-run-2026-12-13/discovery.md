---
title: "Discovery - 0000880-closing-push-waits-for-the-pipeline-run"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000880-closing-push-waits-for-the-pipeline-run

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.
> Unreadable signal: say so, and coaching proceeds.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds prior runs and `src/` holds source |
| Git pre-flight | `feat/0000880-closing-push-waits-for-the-pipeline-run`, cut by the driver from the initiative branch. Clean tree. |
| Skills inbox | empty |
| Track | full |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.212.0`
- Prior features (`plan/_archive/`): 0000748 (2026-12-06) built `pipeline-wait.mjs` and the I-D Advance wait. 0000840 (2026-12-09) made the wait exit 2 on a conflicting PR. 0000877 (2026-12-13) freed skill line headroom.
- Constraining ADRs: ADR-0392 (a step waits for the pipeline run), ADR-0311 (mergeable read before the first poll), ADR-0362 (driver queues a green archived PR).
- Component and data-ownership map: one component, `ravintio-zero`. Source of truth is `src/ravintio-zero/`, mirrored to `ravintio-zero/`.

## Entries in scope

| Entry | Finding |
|-------|---------|
| 0000822 | A stale `plan/backlog/index.md` fails the closing push when another step merges after the first CI run. Item 7 of I-D Advance forbids a push after a failed check. |
| 0000815 | `pipeline-wait.mjs` already exits 2 on `CONFLICTING` (0000840). The standards text for item 7 and rule `rm-advance-pipeline-wait` does not name that exit. |
| 0000812 | `waitForChecks` in `merge-queue.mjs` and `greenArchivedPr` in `initiative-run.mjs` judge the listed checks only. Neither calls `pipeline-wait.mjs`. |
