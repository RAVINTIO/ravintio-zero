---
title: "Build Log - 0000653-rule-7-done-field-order"
summary: "Working record of the pipeline run, maintained by the orchestrator."
---
# Build Log - 0000653-rule-7-done-field-order

> Created at discovery (P0). Appended by the orchestrator at each phase boundary. Survives session changes.

## Header

| Field | Value |
|-------|-------|
| Feature ID | `0000653-rule-7-done-field-order` |
| Pipeline start | `2026-11-29T23:33:30Z` |
| Tool | `claude-code` |
| Primary model | `claude-sonnet-5-5` |
| Cheaper model | `claude-haiku-5-5` |
| Run speed | `standard` |

---

## Phase Log

### P0: Discovery

| Field | Value |
|-------|-------|
| Start | `2026-11-29T23:33:30Z` |
| End | `2026-11-29T23:36:11Z` |
| Wall clock | `3` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | initiative 0000613 step 33, entry 0000648 |

- Run mode: autonomous (2026-11-29T23:34:39Z, initiative step)
- Run speed: standard (2026-11-29T23:34:39Z, initiative step)
- Baseline run started 2026-11-29T23:34:11Z, output at `/tmp/claude-501/ravintio-0000653/baseline.out`
- Sentinel `plan/.orchestrator-active` written alone.
- Decisions: none name step 33
- Pre-flight: step branch `feat/0000653-rule-7-done-field-order` already cut by the driver, 0 commits.

- Backlog pickup: entry 0000648 pulled in and its folder deleted, index regenerated (initiative step)
- Version: last known 0.172.0, step bump minor, the merge queue sets the release version
- Adoption mode: standard-iterative (signal: archive and src/ present, assumed)
- Scope Lock (happy path): A unit logs RED, GREEN, then Done in standard order. The check and the marker script accept it. [source: draft-accepted (initiative)]
- Scope Lock (first-run path): A log with no Done line has nothing to check, so the check reports no unit finding. [source: draft-accepted (initiative)]
- Scope Lock (error path): A Done line with inline in the wrong field and no RED line fails the check. The marker script exits 2 and writes nothing. [source: draft-accepted (initiative)]
- Scope Lock (cross-session continuity): The marker script reads the log on each call. A resumed session reruns the command and gets the same result. [source: draft-accepted (initiative)]
- Scope Lock complete. All four scenario paths captured.
- Design confirmed: draft-accepted (initiative) (2026-11-29T23:36:19Z)
- Complete: P0 (2026-11-29T23:36:19Z)


### P1: Plan

| Field | Value |
|-------|-------|
| Start | `2026-11-29T23:36:19Z` |
| End | `2026-11-29T23:38:18Z` |
| Wall clock | `2` |
| Model tier | primary |
| Skills loaded | ravintio-plan |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | ADR-0365 proposed |

- Decision: reserved ADR 0365, proposed
- Complete: P1 (2026-11-29T23:38:18Z)

### P2: Implement

| Field | Value |
|-------|-------|
| Start | `2026-11-29T23:38:22Z` |
| End | `2026-11-29T23:40:51Z` |
| Wall clock | `2` |
| Model tier | primary |
| Skills loaded | ravintio-implement |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | none |

- In progress: U1 check field order (2026-11-29T23:38:37Z)
- In progress: U2 mark refuses unproven unit (2026-11-29T23:38:37Z)
- In progress: U3 dispatch standard text (2026-11-29T23:38:37Z)
- RED: U1 check field order (test, 2026-11-29T23:38:43Z)
- GREEN: U1 check field order (test, 2026-11-29T23:39:00Z)
- Done: U1 check field order (code, inline, none, 2026-11-29T23:39:00Z)
- Tests run: REQ-001: test-0000653-req-001-002-check-field-order.sh, test-0000358-req-002-003-build-log-checks.sh, test-0000580-req-003-check-docs-unit.sh (2026-11-29T23:39:00Z)
- Tests run: REQ-002: test-0000653-req-001-002-check-field-order.sh (2026-11-29T23:39:00Z)
- RED: U2 mark refuses unproven unit (test, 2026-11-29T23:39:12Z)
- GREEN: U2 mark refuses unproven unit (test, 2026-11-29T23:39:37Z)
- Done: U2 mark refuses unproven unit (code, inline, none, 2026-11-29T23:39:37Z)
- Pin update: ravintio-zero/tests/test-0000630-req-001-marker-inside-block.sh: the Done call uses tier primary, because tier inline now needs RED and GREEN lines (2026-11-29T23:39:37Z)
- Tests run: REQ-003: test-0000653-req-003-mark-refuses-unproven.sh, test-0000575-req-001-marker-script.sh, test-0000630-req-001-marker-inside-block.sh (2026-11-29T23:39:37Z)
- RED: U3 dispatch standard text (test, 2026-11-29T23:39:47Z)
- GREEN: U3 dispatch standard text (test, 2026-11-29T23:39:51Z)
- Done: U3 dispatch standard text (content, inline, none, 2026-11-29T23:39:51Z)
- Tests run: REQ-004: test-0000653-req-004-dispatch-text.sh, test-0000386-req-002-unit-class-tier-effort.sh, test-0000493-req-004-handoff-text.sh (2026-11-29T23:39:57Z)
- RED: U4 living docs (docs, 2026-11-29T23:40:14Z)
- GREEN: U4 living docs (docs, 2026-11-29T23:40:14Z)
- Done: U4 living docs (docs, inline, none, 2026-11-29T23:40:14Z)

- Batches: U1, U2, U3 planned in batch 1 and ran in sequence inline, because each unit is one small change. U4 ran in batch 2.
- Complete: P2 (2026-11-29T23:40:51Z)

### P3: Validate and Accept

| Field | Value |
|-------|-------|
| Start | `2026-11-29T23:40:51Z` |
| End | `2026-11-30T01:41:55Z` |
| Wall clock | `0` |
| Model tier | primary |
| Skills loaded | ravintio-validate-and-accept |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | none |

- Baseline: 0 failures on the base commit (2026-11-30T00:02:00Z)
- Tests run: full suite: 544 passed, 0 failed (2026-11-30T01:41:55Z)
- OS gap: local macos, CI ubuntu, windows
- Skipped: docs edit pass subagent (the pass ran inline, two sentences changed, prose-check exit 0)
- Complete: P3 (2026-11-30T01:41:55Z)

### P4: Ship

| Field | Value |
|-------|-------|
| Start | `2026-11-30T01:41:55Z` |
| End | `{{timestamp, filled when the phase completes}}` |
| Wall clock | `{{whole minutes from Start to End}}` |
| Model tier | primary |
| Skills loaded | ravintio-ship |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | none |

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
