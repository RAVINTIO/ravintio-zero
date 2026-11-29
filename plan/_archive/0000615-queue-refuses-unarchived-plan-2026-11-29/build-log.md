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

### P2: Implement

| Field | Value |
|-------|-------|
| Start | `2026-11-29T09:06:58Z` |
| End | `2026-11-29T09:12:58Z` |
| Wall clock | `5` |
| Model tier | primary |
| Skills loaded | ravintio-implement |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | Units run inline in the step session. Each unit is one file or one small change, and the units share one test world. |

- Departure from the concurrency plan: no parallel dispatch, because each unit is one file or a small edit and the units share one fixture world.
- RED: U1 new test (test, 2026-11-29T09:08:37Z)
- GREEN: U1 new test (test, 2026-11-29T09:09:11Z)
- Done: U1 new test (test, inline, none, 2026-11-29T09:09:11Z)
- RED: U2 queue check (code, 2026-11-29T09:43:22Z)
- GREEN: U2 queue check (code, 2026-11-29T09:43:22Z)
- Done: U2 queue check (code, inline, none, 2026-11-29T09:09:11Z)
- Note: the RED and GREEN lines for U2 record a rerun at 09:43:22. The new suite failed 8 checks against the base script and passed 21 against the current one. The agent logged the first RED and GREEN runs of the suite under U1.
- RED: U3 fixtures (test, 2026-11-29T09:10:58Z)
- GREEN: U3 fixtures (test, 2026-11-29T09:10:58Z)
- Done: U3 fixtures (test, inline, none, 2026-11-29T09:10:59Z)
- RED: U4 standards text (docs, 2026-11-29T09:12:43Z)
- GREEN: U4 standards text (docs, 2026-11-29T09:12:43Z)
- Done: U4 standards text (docs, inline, none, 2026-11-29T09:12:43Z)
- RED: U5 living docs (docs, 2026-11-29T09:12:43Z)
- GREEN: U5 living docs (docs, 2026-11-29T09:12:43Z)
- Done: U5 living docs (docs, inline, none, 2026-11-29T09:12:43Z)
- Tests run: REQ-001, REQ-002, REQ-003: test-0000615-req-001-003-queue-refuses-unarchived.sh (2026-11-29T09:12:43Z)
- Tests run: REQ-003: 13 queue suites, then test-0000043, test-0000379, test-0000420, test-0000446, test-0000450, test-0000458, test-0000483-req-002, test-0000493, test-0000164, test-0000042 (2026-11-29T09:12:43Z)
- Tests run: full suite: left to CI per the chart decision for a full local run past the tool time limit (2026-11-29T09:12:43Z)
- Deviation: the queue prints the stop text without the I-D Advance: Blocked: prefix. The driver adds the prefix. Requirements REQ-001 and REQ-002 and the roadmap standards state this.
- Deviation: the fixtures (U3) came after the check (U2), not in the planned batch. The agent ran the queue suites first to observe RED.

Complete: P2 (2026-11-29T09:12:58Z)

### P3: Validate and Accept

| Field | Value |
|-------|-------|
| Start | `2026-11-29T09:12:58Z` |
| End | `2026-11-29T09:42:24Z` |
| Wall clock | `29` |
| Model tier | primary |
| Skills loaded | ravintio-validate-and-accept |
| Agents spawned | `1` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | The full suite is left to CI per the chart decision. The baseline run matched the three known failures. |

- OS gap: local macos, CI ubuntu, windows
- Baseline: 3 inherited suites, 0 new
- Docs edit pass: 1 changed doc, 1 cycle, no change, prose-check exit 0 (2026-11-29T09:42:24Z)
- Verification report, security report, and acceptance evidence written (2026-11-29T09:42:24Z)

Complete: P3 (2026-11-29T09:42:24Z)

### P4: Ship

| Field | Value |
|-------|-------|
| Start | `2026-11-29T09:42:24Z` |
| End | `2026-11-29T09:43:30Z` |
| Wall clock | `1` |
| Model tier | primary |
| Skills loaded | ravintio-ship |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | Initiative step. The PR and CI wait come before the archive. |

Complete: P4 (2026-11-29T09:43:30Z)

---

## Summary (filled at ship, P4)

| Metric | Value |
|--------|-------|
| Total phases completed | `5` |
| Total wall clock | `40` |
| Total agents spawned | `1` |
| Total MCP calls | `0` |
| Phases using parallelism | `0` |
| Primary tier agent calls | `1` |
| Cheaper tier agent calls | `0` |
| Self-corrections | `0` |
| Phases skipped | none |

09:49 I-D Advance: Blocked: CI failed on PR #270 in bash-suites shard 4, and the chart sets Step CI fixes to stop. Suite test-0000036-req-001-003-runner.sh reports `Undiscovered file: helpers/queue-archive.sh`. Fix: add the helper to the known-file list in `run-tests.sh` in both trees, log a Rework line, and push.

Resolved: The human approved the CI fix for PR #270 and set `**Step CI fixes:**` to `allowed`. Queue item step-2-ci-fix carries the instruction. Step 2 merged the initiative branch. (2026-11-29T10:47:17Z)

Rework: Added `helpers/queue-archive.sh` to the known-file list in `run-tests.sh` in `ravintio-zero/tests/` and `src/ravintio-zero/tests/`. Queue item step-2-ci-fix. (2026-11-29T10:47:17Z)

Rework: The merge left `plan/backlog/index.md` stale, which failed validate-branch and one shard 3 suite. Regenerated it with `backlog-index.mjs`. (2026-11-29T10:57:48Z)

Postmortem: plan/postmortems/2026-11-29-pr-270-known-file-list-and-stale-index.md (2026-11-29T11:05:01Z)
Postmortem: plan/postmortems/2026-11-29-pr-270-known-file-list-and-stale-index.md (2026-11-29T11:05:06Z)
Postmortem: plan/postmortems/2026-11-29-pr-270-known-file-list-and-stale-index.md (2026-11-29T11:05:06Z)

Resolved: The human approved merging units U3a, U3b, and U3c into one unit, U3 fixtures, to answer the batched-marker block from check 11 of `build-log-check.mjs`. Queue item step-2-merge-fixture-units carries the instruction. (2026-11-29T12:50:26Z)

Deviation: Merged U3a, U3b, and U3c into U3 fixtures in `execution-plan.md` and the build log. The step built the three fixture sets together at 2026-11-29T09:10:58Z, so one unit describes the work truthfully. The log keeps the real times and invents none. Queue item step-2-merge-fixture-units. (2026-11-29T12:50:26Z)

Postmortem: plan/postmortems/2026-11-29-batched-fixture-unit-markers.md (2026-11-29T12:50:55Z)
