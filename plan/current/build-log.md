---
title: "Build Log - 0000617-build-log-marker-order"
summary: "Working record of the pipeline run, maintained by the orchestrator."
---
# Build Log - 0000617-build-log-marker-order

> Created at discovery (P0). Appended by the orchestrator at each phase boundary. Survives session changes.

## Header

| Field | Value |
|-------|-------|
| Feature ID | `0000617-build-log-marker-order` |
| Pipeline start | `2026-11-29T09:03:30Z` |
| Tool | `claude-code` |
| Primary model | `claude-sonnet-5-5` |
| Cheaper model | `claude-haiku-5-5` |
| Run speed | `standard` |

---

## Phase Log

### P0: Discovery

| Field | Value |
|-------|-------|
| Start | `2026-11-29T09:03:30Z` |
| End | `{{timestamp, filled when the phase completes}}` |
| Wall clock | `{{whole minutes from Start to End}}` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | none |

- Baseline run started 2026-11-29T09:02:57Z. Output: `step4/baseline.out` in the session temp folder.
- Decision applied (initiative chart): Confirmation: setup rerun at each `Setup:` stop
- Decision not applicable (initiative chart): The step PR conflicts after ship archived the run: no conflict has occurred
- Decision applied (initiative chart): When to write `ready`
- Decision applied (initiative chart): A test pins text that the step edits
- Decision applied (initiative chart): Pack edits
- Decision applied (initiative chart): Known baseline failures
- Decision applied (initiative chart): A docs unit has no failing test, so `build-log-check.mjs` finds no `RED:` or `GREEN:` for it
- Decision applied (initiative chart): A full local suite run passes the tool time limit
- Decision applied (initiative chart): `mktemp` fails or a suite workspace path is empty
- Run mode: autonomous (2026-11-29T09:03:30Z)
- Run speed: standard (2026-11-29T09:03:30Z)

---

## Summary (filled at ship, P4)

| Metric | Value |
|--------|-------|
| Total phases completed | `{{count}}` |
| Total wall clock | `{{minutes from pipeline start to the P4 End}}` |
| Total agents spawned | `{{count}}` |
| Total MCP calls | `{{count}}` |
| Phases using parallelism | `{{count}}` |
| Primary tier agent calls | `{{count}}` |
| Cheaper tier agent calls | `{{count}}` |
| Self-corrections | `{{count}}` |
| Phases skipped | `{{list or "none"}}` |
