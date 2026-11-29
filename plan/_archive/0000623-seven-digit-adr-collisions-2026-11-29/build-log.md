---
title: "Build Log - 0000623-seven-digit-adr-collisions"
summary: "Working record of the pipeline run, maintained by the orchestrator."
---
# Build Log - 0000623-seven-digit-adr-collisions

> Created at discovery (P0). Appended by the orchestrator at each phase boundary. Survives session changes.

## Header

| Field | Value |
|-------|-------|
| Feature ID | `0000623-seven-digit-adr-collisions` |
| Pipeline start | `2026-11-29T21:38:04Z` |
| Tool | `claude-code` |
| Primary model | `claude-sonnet-5-5` |
| Cheaper model | `claude-haiku-5-5` |
| Run speed | `standard` |

---

## Phase Log

### P0: Discovery

| Field | Value |
|-------|-------|
| Start | `2026-11-29T21:38:04Z` |
| End | `2026-11-29T21:38:19Z` |
| Wall clock | 0 |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator |
| Agents spawned | 0 |
| MCP calls | 0 |
| Parallel task batches | 0 |
| Notes | Initiative 0000613 step 10. Baseline started 2026-11-29T21:38:04Z, output in the step scratch folder `.t/baseline.out`. |

- Run mode: autonomous (2026-11-29T21:38:04Z)
- Track: light (the chart accepts it for a fix to one module)
- Decision applied (initiative chart): Pack edits. Edit `src/ravintio-zero/` and mirror to `ravintio-zero/`. A new test goes in both test trees.
- Decision applied (initiative chart): A test pins text that the step edits. Update the pin in the same step and log a `Pin update:` or `Rework:` line.
- Decision applied (initiative chart): A docs unit has no failing test, so `build-log-check.mjs` finds no `RED:` or `GREEN:` for it. Log `RED:` and `GREEN:` lines that say so.
- Decision applied (initiative chart): A full local suite run passes the tool time limit. Run the touched suites and leave the full run to CI.
- Decision applied (initiative chart): When to write `ready`. Write it only after `gh pr checks` shows every check passed and ship archived `plan/current/`.
- Decision applied (initiative chart): Known baseline failures. The three named suites fail in a clean clone and are not new failures.
- Decision not applicable (initiative chart): Confirmation: setup rerun at each `Setup:` stop: this step has no setup stop.
- Decision not applicable (initiative chart): The step PR conflicts after ship archived the run: no conflict has occurred.
- Decision not applicable (initiative chart): `mktemp` fails or a suite workspace path is empty: no failure has occurred.
- Queue: no item names step 10.
- Adoption mode: standard-iterative (signal: source in `src/` beside `plan/_archive/`).
- Backlog pickup: entry 0000600 from the step row. The step pulls it in.
- Version: last known 0.167.0, minor bump, planned 0.168.0.
- Complete: P0 (2026-11-29T21:38:51Z)

---

### P1: Plan

| Field | Value |
|-------|-------|
| Start | `2026-11-29T21:39:43Z` |
| End | `2026-11-29T21:39:43Z` |
| Wall clock | 0 |
| Model tier | primary |
| Skills loaded | ravintio-plan |
| Agents spawned | 0 |
| MCP calls | 0 |
| Parallel task batches | 0 |
| Notes | One requirement, so no fan-out. No ADR: no ADR criterion holds. |

- Complete: P1 (2026-11-29T21:39:43Z)
- Gate accepted: P1 (autonomous, draft-accepted (initiative), 2026-11-29T21:39:43Z)

---

### P2: Implement

| Field | Value |
|-------|-------|
| Start | `2026-11-29T21:39:52Z` |
| End | `2026-11-29T21:41:33Z` |
| Wall clock | 2 |
| Model tier | primary |
| Skills loaded | ravintio-implement |
| Agents spawned | 0 |
| MCP calls | 0 |
| Parallel task batches | 0 |
| Notes | Batch plan followed. U-001 and U-002 depend on each other, so no parallel batch. |

- RED: REQ-001 (2026-11-29T21:40:05Z)
- GREEN: REQ-001 (2026-11-29T21:40:50Z)
- Done: REQ-001 (content, inline, none, 2026-11-29T21:40:50Z)
- Tests run: REQ-001: test-0000623-req-001-seven-digit-adr.sh, test-0000485-req-001-id-collisions.sh, test-0000464-req-001-002-queue-branches.sh, test-0000164-req-008, test-0000042-req-010, test-0000493-req-004 (2026-11-29T21:41:11Z)
- RED: U-002 (docs, no executable check, 2026-11-29T21:41:11Z)
- GREEN: U-002 (docs, prose-check on the commit hook passed, 2026-11-29T21:41:11Z)
- Done: U-002 (docs, inline, none, 2026-11-29T21:41:11Z)
- Complete: P2 (2026-11-29T21:41:33Z)

---

### P3: Validate and Accept

| Field | Value |
|-------|-------|
| Start | `2026-11-29T21:41:33Z` |
| End | `2026-11-29T22:05:11Z` |
| Wall clock | 24 |
| Model tier | primary |
| Skills loaded | ravintio-validate-and-accept |
| Agents spawned | 0 |
| MCP calls | 0 |
| Parallel task batches | 0 |
| Notes | Touched suites run locally. The full run is left to CI per the chart decision. |

- Baseline: 530 feature suites pass, 3 fail (the three known suites), regression 19 pass (2026-11-29T22:05:11Z)
- Docs edit pass: reviewed inline by the agent, no subagent, because the edit adds two sentences. prose-check exit 0 (2026-11-29T22:05:11Z)
- Complete: P3 (2026-11-29T22:05:11Z)

---

### P4: Ship

| Field | Value |
|-------|-------|
| Start | `2026-11-29T22:05:24Z` |
| End | `2026-11-29T22:05:24Z` |
| Wall clock | 0 |
| Model tier | primary |
| Skills loaded | ravintio-ship |
| Agents spawned | 0 |
| MCP calls | 0 |
| Parallel task batches | 0 |
| Notes | Initiative step order: PR and CI first, then archive. |

- Complete: P4 (2026-11-29T22:05:24Z)
- CI duration: 401s (run 46315924750, 2026-11-29T22:14:00Z)

---

## Summary (filled at ship, P4)

| Metric | Value |
|--------|-------|
| Total phases completed | `5` |
| Total wall clock | `29` |
| Total agents spawned | `0` |
| Total MCP calls | `0` |
| Phases using parallelism | `0` |
| Primary tier agent calls | `0` |
| Cheaper tier agent calls | `0` |
| Self-corrections | `0` |
| Phases skipped | none |
