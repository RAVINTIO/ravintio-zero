---
title: "Build Log - 0000895-p0-start-order-and-baseline-timing"
summary: "Working record of the pipeline run, maintained by the orchestrator."
---
# Build Log - 0000895-p0-start-order-and-baseline-timing

> Created at discovery (P0). Appended by the orchestrator at each phase boundary. Survives session changes.

## Header

| Field | Value |
|-------|-------|
| Feature ID | `0000895-p0-start-order-and-baseline-timing` |
| Pipeline start | `2026-12-15T18:00:00Z` |
| Tool | `claude-code` |
| Primary model | `claude-sonnet-5-5` |
| Cheaper model | `claude-haiku-5-5` |
| Run speed | `standard` |

---

## Phase Log

### P0: Discovery

| Field | Value |
|-------|-------|
| Start | `2026-12-15T18:00:00Z` |
| End | `2026-12-15T18:03:10Z` |
| Wall clock | `3` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator |
| Agents spawned | 0 |
| MCP calls | 0 |
| Parallel task batches | 0 |
| Notes | step 19 of initiative 0000876 |

- Run mode: autonomous (2026-12-15T18:01:00Z, initiative step)
- Run speed: standard (2026-12-15T18:01:00Z, initiative has no `**Speed:**` field)
- Decision not applicable (initiative chart): Confirmation: setup rerun at each `Setup:` stop: no `Setup:` stop in this step
- Decision not applicable (initiative chart): The step PR conflicts after ship archived the run: no conflict at P0
- Decision applied (initiative chart): When to write `ready`
- Decision not applicable (initiative chart): A base merge brings an ADR number or backlog id that the step also took: no base merge at P0
- Decision applied (initiative chart): A test pins text that the step edits
- Decision applied (initiative chart): Pack edits
- Decision applied (initiative chart): Two or more units run in one inline batch with one `RED:` time
- Decision applied (initiative chart): A docs unit has no failing test, so `build-log-check.mjs` finds no `RED:` or `GREEN:` for it
- Decision applied (initiative chart): A build-log time
- Decision applied (initiative chart): A full local suite run passes the tool time limit
- Decision applied (initiative chart): `mktemp` fails or a suite workspace path is empty
- Decision applied (initiative chart): A hook blocks a command
- Decision not applicable (initiative chart): A pinned dependency: the step adds no dependency
- Decision applied (initiative chart): An entry offers an option that widens a guard or a check
- Decision applied (initiative chart): An entry is already done
- Decision applied (initiative chart): A step adds skill lines past the cap
- Baseline: the first launch wrote to `.t/` in the worktree. The `gate-write` hook blocked it before the design existed. The second launch writes to `/tmp/ravintio-step19-base.fm6bzV/baseline.out`, a path outside the worktree. Start 2026-12-15T18:00:50Z.
- Baseline command: `node ravintio-zero/scripts/clean-clone-test.mjs -- sh -c "RAVINTIO_TEST_QUIET=1 bash ravintio-zero/tests/run-tests.sh"`
- Adoption mode: standard-iterative (signal: archive beside source), assumed without asking
- Version: planned bump minor from 0.223.0. P4 writes no version.
- Backlog: pulled in 0000668, 0000685, 0000714, and 0000790. The step deleted each folder and regenerated the index. Entry 0000714 has partial coverage, so the step builds the rest.
- Scope lock: In scope and out of scope as in `feature-brief.md` [source: draft-accepted (initiative)]
- Design confirmed: draft-accepted (initiative)
- Complete: P0 (2026-12-15T18:03:10Z)

### P1: Plan

| Field | Value |
|-------|-------|
| Start | `2026-12-15T18:04:15Z` |
| End | `2026-12-15T18:05:33Z` |
| Wall clock | `1` |
| Model tier | primary |
| Skills loaded | ravintio-plan |
| Agents spawned | 0 |
| MCP calls | 0 |
| Parallel task batches | 0 |
| Notes | none |

- Complete: P1 (2026-12-15T18:05:33Z)

### P2: Implement

| Field | Value |
|-------|-------|
| Start | `2026-12-15T18:05:33Z` |
| End | `2026-12-15T18:10:06Z` |
| Wall clock | `5` |
| Model tier | primary |
| Skills loaded | ravintio-implement |
| Agents spawned | 0 |
| MCP calls | 0 |
| Parallel task batches | 0 |
| Notes | Full local suite run left to CI per the chart decision row. The baseline run still runs in the background. |
- RED: u1 (2026-12-15T18:06:06Z)
- GREEN: u1 (2026-12-15T18:06:35Z)
- Tests run: REQ-002 REQ-003: test-0000895-req-002-003-build-log-checks.sh, test-0000248-req-002-build-log-wall-clock-check.sh, test-0000358-req-002-003-build-log-checks.sh, test-0000617-req-004-clean-log-passes.sh, test-0000746-req-001-check-13-range.sh (2026-12-15T18:06:51Z)
- Lint: u1: prose-check.mjs check, pack-facts.mjs --check, sync-installed.mjs --check: clean (2026-12-15T18:06:51Z)
- Done: u1 (content, inline, none, 2026-12-15T18:06:51Z)
- RED: u2 (2026-12-15T18:07:11Z)
- GREEN: u2 (2026-12-15T18:07:28Z)
- Tests run: REQ-004: test-0000895-req-004-ci-baseline.sh, test-0000385-req-002-baseline-failures.sh, test-0000390-req-002-baseline-ratchet.sh (2026-12-15T18:07:34Z)
- Lint: u2: prose-check.mjs check, pack-facts.mjs --check, sync-installed.mjs --check: clean (2026-12-15T18:07:34Z)
- Done: u2 (content, inline, none, 2026-12-15T18:07:34Z)
- RED: u3 (2026-12-15T18:07:53Z)
- GREEN: u3 (2026-12-15T18:08:14Z)
- Tests run: REQ-001 REQ-003 REQ-004: test-0000895-req-001-p0-text.sh, test-0000631-req-001-sentinel-own-call.sh, test-0000632-req-001-design-first-root-paths.sh, test-0000557-req-001-safe-suite-wait.sh, test-0000626-req-001-baseline-timeout.sh, test-0000633-req-001-monitor-expiry-rearm.sh, test-0000634-req-002-phase-text.sh, test-0000151-req-011-orchestrator-references-split.sh, test-0000493-req-004-handoff-text.sh (2026-12-15T18:08:36Z)
- Lint: u3: prose-check.mjs check, pack-facts.mjs --check, sync-installed.mjs --check: clean (2026-12-15T18:08:36Z)
- Done: u3 (content, inline, none, 2026-12-15T18:08:36Z)
- In progress: u4 (2026-12-15T18:09:13Z)
- Skipped: RED u4 (the trace check failed before the doc edit and passes after it, so no check can fail now)
- Tests run: REQ-001: test-0000646-req-001-how-zero-works.sh, test-0000753-req-001-trace-process-reference.sh, test-0000888-req-001-003-plan-scan-doc-reader-causes.sh (2026-12-15T18:09:13Z)
- Lint: u4: prose-check.mjs check, pack-facts.mjs --check, sync-installed.mjs --check: clean (2026-12-15T18:09:13Z)
- GREEN: u4 (2026-12-15T18:09:54Z)
- Tests run: REQ-001: test-0000646-req-001-how-zero-works.sh, test-0000753-req-001-trace-process-reference.sh, test-0000888-req-001-003-plan-scan-doc-reader-causes.sh (2026-12-15T18:09:54Z)
- Lint: u4: prose-check.mjs check, pack-facts.mjs --check, sync-installed.mjs --check: clean (2026-12-15T18:09:54Z)
- Done: u4 (docs, inline, none, 2026-12-15T18:09:54Z)

- Complete: P2 (2026-12-15T18:10:06Z)

### P3: Validate and Accept

| Field | Value |
|-------|-------|
| Start | `2026-12-15T18:10:06Z` |
| End | `2026-12-15T18:35:53Z` |
| Wall clock | `26` |
| Model tier | primary |
| Skills loaded | ravintio-validate-and-accept |
| Agents spawned | 0 |
| MCP calls | 0 |
| Parallel task batches | 0 |
| Notes | none |

- Suite run: baseline ended (2026-12-15T18:35:38Z, 34 minutes)
- Baseline: 665 feature suites and 19 regression suites passed on the base commit. `plan/current/baseline-failures.md` lists none. Output at `/tmp/ravintio-step19-base.fm6bzV/baseline.out`.
- Full local suite on the branch head: left to CI per the chart decision row. The agent ran 22 targeted suites, all green.

- Complete: P3 (2026-12-15T18:35:53Z)

### P4: Ship

| Field | Value |
|-------|-------|
| Start | `2026-12-15T18:35:53Z` |
| End | `2026-12-15T18:36:25Z` |
| Wall clock | `1` |
| Model tier | primary |
| Skills loaded | ravintio-ship |
| Agents spawned | 0 |
| MCP calls | 0 |
| Parallel task batches | 0 |
| Notes | none |

- CI duration: 473s (run 49617117816, 2026-12-15T18:58:37Z)
- Complete: P4 (2026-12-15T18:36:25Z)

---

## Summary (filled at ship, P4)

| Metric | Value |
|--------|-------|
| Total phases completed | 5 |
| Total wall clock | 36 |
| Total agents spawned | 0 |
| Total MCP calls | 0 |
| Phases using parallelism | 0 |
| Primary tier agent calls | 0 |
| Cheaper tier agent calls | 0 |
| Self-corrections | 1 |
| Phases skipped | none |
