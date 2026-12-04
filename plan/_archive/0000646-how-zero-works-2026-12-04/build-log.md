---
title: "Build Log - 0000646-how-zero-works"
summary: "Working record of the pipeline run, maintained by the orchestrator."
---
# Build Log - 0000646-how-zero-works

> Created at discovery (P0). Appended by the orchestrator at each phase boundary. Survives session changes.

## Header

| Field | Value |
|-------|-------|
| Feature ID | `0000646-how-zero-works` |
| Pipeline start | `2026-12-04T06:57:08Z` |
| Tool | `Claude Code` |
| Primary model | `sonnet` |
| Cheaper model | `haiku` |
| Run speed | `standard` |

---

## Phase Log

### P0: Discovery

| Field | Value |
|-------|-------|
| Start | `2026-12-04T06:57:08Z` |
| End | `2026-12-04T06:58:05Z` |
| Wall clock | `0` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | initiative 0000613 step 32 |

Run mode: autonomous (2026-12-04T06:57:45Z)

Run speed: standard (2026-12-04T06:57:45Z)

Baseline: started 2026-12-04T06:57:21Z, output $RAVINTIO_STEP_TMP/baseline.log

Adoption mode: standard-iterative (signal: `plan/_archive/` holds prior runs)

Pre-flight: branch `feat/0000646-how-zero-works`, cut by the driver.

Decision applied (initiative chart): The flow needs more steps than the manifest limit

Track: light (accepted by the chart)

Pulled in backlog entry 0000647 and deleted its folder.

Design confirmation: draft-accepted (initiative)

Complete: P0 (2026-12-04T06:58:05Z)

---

### P1: Plan

| Field | Value |
|-------|-------|
| Start | `2026-12-04T06:58:05Z` |
| End | `2026-12-04T06:59:15Z` |
| Wall clock | `1` |
| Model tier | primary |
| Skills loaded | ravintio-plan |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | the artifacts are too small to split between subagents |

Complete: P1 (2026-12-04T06:59:15Z)

---

### P2: Implement

| Field | Value |
|-------|-------|
| Start | `2026-12-04T06:59:15Z` |
| End | `2026-12-04T07:34:08Z` |
| Wall clock | `34` |
| Model tier | primary / cheaper |
| Skills loaded | ravintio-implement |
| Agents spawned | `1` |
| MCP calls | `0` |
| Parallel task batches | `2` |
| Notes | two units in sequence, because the test must fail before the doc exists |
- RED: test (test, 2026-12-04T06:59:51Z)
- RED: docs (content, 2026-12-04T06:59:51Z)
- GREEN: test (test, 2026-12-04T07:01:09Z)
- Done: test (test, inline, none, 2026-12-04T07:01:09Z)
- GREEN: docs (content, 2026-12-04T07:01:10Z)
- Done: docs (content, inline, none, 2026-12-04T07:01:10Z)
- Tests run: REQ-001: test-0000646-req-001-how-zero-works.sh (2026-12-04T07:01:10Z)
- Tests run: REQ-002: test-0000646-req-001-how-zero-works.sh (2026-12-04T07:01:10Z)
- Rework: REQ-001: the fact review found 8 steps that the sources do not support, so the agent rewrote them (2026-12-04T07:04:39Z)
- Tests run: REQ-001: test-0000646-req-001-how-zero-works.sh (2026-12-04T07:04:39Z)

Review: a primary-tier (opus) subagent checked the doc against the sources.

The word limit rose from 700 to 800 under the step 32 chart row on manifest limits.

Postmortem: plan/postmortems/2026-12-04-process-reference-steps-without-source.md (2026-12-04T07:05:10Z) REQ-001

Baseline: 587 feature suites and 19 regression suites passed, 0 failed (2026-12-04T07:30:28Z)
Tests run: full suite: 607 passed, 0 failed (2026-12-04T07:34:08Z)

Complete: P2 (2026-12-04T07:34:08Z)

---

### P3: Validate and Accept

| Field | Value |
|-------|-------|
| Start | `2026-12-04T07:34:08Z` |
| End | `2026-12-04T08:08:25Z` |
| Wall clock | `34` |
| Model tier | primary |
| Skills loaded | ravintio-validate-and-accept |
| Agents spawned | `1` |
| MCP calls | `0` |
| Parallel task batches | `1` |
| Notes | the full suite runs in a clean clone on the final head |

Docs edit pass: cycle 1 of 3 ended with prose-check exit 0. It split lists in docs/how-zero-works.md into 29 and 27 steps. It also edited ADR 0381 and the README row order. (2026-12-04T07:35:32Z)

OS gap: local macos, CI ubuntu, windows

Tests run: full suite: 607 passed, 0 failed (2026-12-04T08:08:25Z)

Complete: P3 (2026-12-04T08:08:25Z)

---

### P4: Ship

| Field | Value |
|-------|-------|
| Start | `2026-12-04T08:08:25Z` |
| End | `2026-12-04T08:08:43Z` |
| Wall clock | `0` |
| Model tier | primary |
| Skills loaded | ravintio-ship |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | initiative step order, with the archive after green CI |

Complete: P4 (2026-12-04T08:08:43Z)

---

## Summary (filled at ship, P4)

| Metric | Value |
|--------|-------|
| Total phases completed | `5` |
| Total wall clock | `71 minutes` |
| Total agents spawned | `2` |
| Total MCP calls | `0` |
| Phases using parallelism | `none` |
| Primary tier agent calls | `2` |
| Cheaper tier agent calls | `0` |
| Self-corrections | `1` |
| Phases skipped | `none` |

CI duration: 446s (run 47295115364, 2026-12-04T08:17:37Z)
