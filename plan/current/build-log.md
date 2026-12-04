---
title: "Build Log - 0000644-governed-living-docs"
summary: "Working record of the pipeline run, maintained by the orchestrator."
---
# Build Log - 0000644-governed-living-docs

> Created at discovery (P0). Appended by the orchestrator at each phase boundary. Survives session changes.

## Header

| Field | Value |
|-------|-------|
| Feature ID | `0000644-governed-living-docs` |
| Pipeline start | `2026-12-04T05:16:00Z` |
| Tool | `Claude Code` |
| Primary model | `sonnet` |
| Cheaper model | `haiku` |
| Run speed | `standard` |

---

## Phase Log

### P0: Discovery

| Field | Value |
|-------|-------|
| Start | `2026-12-04T05:16:00Z` |
| End | `2026-12-04T05:20:03Z` |
| Wall clock | `4` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | initiative 0000613 step 31 |

Run mode: autonomous (2026-12-04T05:18:40Z)

Baseline: started 2026-12-04T05:17:15Z, output $RAVINTIO_STEP_TMP/baseline.log

Adoption mode: standard-iterative (signal: `plan/_archive/` holds prior runs)

Pre-flight: branch `feat/0000644-governed-living-docs`, cut by the driver.

Decision applied (initiative chart): Where ADRs live (0000645)

Decision applied (initiative chart): Manifest format

Decision applied (initiative chart): An existing doc cannot meet the STE limits without losing facts

Migration pending: 0008-retired-commands

Scope Lock (happy path): an agent reads the manifest, edits inside scope, and the check passes at commit, CI, and ship. [source: draft-accepted (initiative)]

Scope Lock (first-run path): setup writes the schema, README, and starter manifests that only warn. [source: draft-accepted (initiative)]

Scope Lock (error path): a missing manifest or a breach fails with file, line, and rule. [source: draft-accepted (initiative)]

Scope Lock (cross-session continuity): all state is in tracked files. [source: draft-accepted (initiative)]

Design confirmation: draft-accepted (initiative)

Pulled in backlog entry 0000645 and deleted its folder.

Queue item eval-run-ignores-source-plan: filed as backlog entry 0000724

Complete: P0 (2026-12-04T05:20:03Z)

---

### P1: Plan

| Field | Value |
|-------|-------|
| Start | `2026-12-04T05:20:03Z` |
| End | `2026-12-04T05:21:30Z` |
| Wall clock | `1` |
| Model tier | primary |
| Skills loaded | ravintio-plan |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | none |

Complete: P1 (2026-12-04T05:21:30Z)

---

### P2: Implement

| Field | Value |
|-------|-------|
| Start | `2026-12-04T05:21:30Z` |
| End | `` |
| Wall clock | `` |
| Model tier | primary |
| Skills loaded | ravintio-implement |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | none |

- In progress: U1 (2026-12-04T05:21:30Z)
- In progress: U2 (2026-12-04T05:21:30Z)
