---
title: "Build Log - 0000615-queue-refuses-unarchived-plan"
summary: "Working record of the pipeline run, maintained by the orchestrator."
---
# Build Log - 0000615-queue-refuses-unarchived-plan

> Created at discovery (P0). Appended by the orchestrator at each phase boundary. Survives session changes.

## Header

| Field | Value |
|-------|-------|
| Feature ID | `0000615-queue-refuses-unarchived-plan` |
| Pipeline start | `2026-11-29T09:03:02Z` |
| Tool | `claude-code` |
| Primary model | `claude-sonnet-5-5` |
| Cheaper model | `claude-haiku-5-5` |
| Run speed | `standard` |

Run mode: autonomous (2026-11-29T09:03:02Z, initiative step 2)

---

## Phase Log

### P0: Discovery

| Field | Value |
|-------|-------|
| Start | `2026-11-29T09:03:02Z` |
| End | `2026-11-29T09:04:30Z` |
| Wall clock | `2` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | step 2 of initiative 0000613, backlog entry 0000607 |

- Baseline run started (2026-11-29T09:03:02Z), output /tmp/ravintio-0000615-baseline.txt
- Decision applied (initiative chart): Confirmation: setup rerun at each `Setup:` stop
- Decision applied (initiative chart): The step PR conflicts after ship archived the run
- Decision applied (initiative chart): When to write `ready`
- Decision applied (initiative chart): A test pins text that the step edits
- Decision applied (initiative chart): Pack edits
- Decision applied (initiative chart): Known baseline failures
- Decision applied (initiative chart): A docs unit has no failing test, so `build-log-check.mjs` finds no `RED:` or `GREEN:` for it
- Decision applied (initiative chart): A full local suite run passes the tool time limit
- Decision applied (initiative chart): `mktemp` fails or a suite workspace path is empty
- Adoption mode: standard-iterative (signal: source beside archive, assumed)
- Backlog pickup: entry 0000607 folded into the brief and deleted, index regenerated
- Queue: no item in `plan/.initiative-queue/` names step 2
- Version: 0.153.0 (minor bump from 0.152.0, initiative chart)
- Scope Lock (happy path): The head holds no `plan/current/` and holds an archive with a build report, and the queue merges as before. [source: draft-accepted (initiative)]
- Scope Lock (first-run path): A head with no archive folder stops the queue on the missing build report. [source: draft-accepted (initiative)]
- Scope Lock (error path): A head that holds `plan/current/design.md` stops the queue with the `Blocked:` message before any merge, push, or commit. [source: draft-accepted (initiative)]
- Scope Lock (cross-session continuity): A step that archives after the stop and pushes gets merged on a rerun, because the queue reads the new head. [source: draft-accepted (initiative)]
- Scope Lock complete. All four scenario paths captured.
- Design confirmation: draft-accepted (initiative) (2026-11-29T09:04:21Z)

Complete: P0 (2026-11-29T09:04:30Z)

### P1: Plan

| Field | Value |
|-------|-------|
| Start | `2026-11-29T09:04:30Z` |
| End | `2026-11-29T09:06:58Z` |
| Wall clock | `3` |
| Model tier | primary |
| Skills loaded | ravintio-plan |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | 3 requirements, no ADR. Units run inline because each is small. |

- Consistency check: clean (2026-11-29T09:06:58Z)
- Human settings check: none (2026-11-29T09:06:58Z)

Complete: P1 (2026-11-29T09:06:58Z)
