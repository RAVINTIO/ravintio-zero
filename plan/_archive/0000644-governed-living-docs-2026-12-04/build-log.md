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
| End | `2026-12-04T06:27:05Z` |
| Wall clock | `65` |
| Model tier | primary |
| Skills loaded | ravintio-implement |
| Agents spawned | `1` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | none |

- In progress: U1 (2026-12-04T05:21:30Z)
- In progress: U2 (2026-12-04T05:21:30Z)
- RED: U1 (2026-12-04T05:24:56Z)
- GREEN: U1 (2026-12-04T05:24:56Z)
- Tests run: REQ-001: test-0000644-req-001, test-0000644-req-002, test-0000644-req-004 (2026-12-04T05:24:56Z)

Departure: P2 units U1 to U5 run inline without the test-writer, implementer, and refactor subagents. Each unit writes its failing test first. One fresh-context review covers the code before P2 closes.
- Done: U1 (code, inline, none, 2026-12-04T05:25:03Z)
- RED: U2 (2026-12-04T05:25:10Z)
- GREEN: U2 (2026-12-04T05:25:28Z)
- Done: U2 (content, inline, none, 2026-12-04T05:25:28Z)
- Tests run: REQ-008: test-0000644-req-008-latest-release-rule.sh (2026-12-04T05:25:28Z)
- In progress: U3 (2026-12-04T05:25:28Z)
- RED: U3 (2026-12-04T05:25:47Z)
- GREEN: U3 (2026-12-04T05:30:31Z)
- Done: U3 (code, inline, none, 2026-12-04T05:30:31Z)
- Tests run: REQ-003: test-0000644-req-003-write-hook.sh and every gate-write suite (2026-12-04T05:30:31Z)
- In progress: U4 (2026-12-04T05:30:31Z)
- RED: U4 (2026-12-04T05:31:06Z)
- GREEN: U4 (2026-12-04T05:44:34Z)
- Done: U4 (code, inline, none, 2026-12-04T05:44:34Z)
- RED: U5 (2026-12-04T05:44:35Z)
- GREEN: U5 (2026-12-04T05:44:35Z)
- Done: U5 (content, inline, none, 2026-12-04T05:44:35Z)
- RED: U6 (docs, 2026-12-04T05:44:35Z)
- GREEN: U6 (docs, 2026-12-04T05:44:35Z)
- Done: U6 (docs, inline, none, 2026-12-04T05:44:35Z)
- Tests run: REQ-005: test-0000644-req-005-consumer-install.sh (2026-12-04T05:44:35Z)
- Tests run: REQ-006: test-0000644-req-006-skill-rules.sh (2026-12-04T05:44:35Z)
- Tests run: REQ-007: test-0000644-req-007-existing-docs-pass.sh (2026-12-04T05:44:35Z)

Deviation: the existing docs needed no split. Each passes within one file. U6 logs RED for a docs unit, and its check is test-0000644-req-007.

- Improve: REQ-004: cycle 1: ship read uncommitted files: ship reads commits and fails a removed schema: suite pass (2026-12-04T06:27:05Z)
- Improve: REQ-005: cycle 1: init followed a nested link: init refuses links and --staged reads the index: suite pass (2026-12-04T06:27:05Z)
- Improve: REQ-001: cycle 1: --files form, uppercase extension, and slow patterns: paths normalised and patterns bounded: suite pass (2026-12-04T06:27:05Z)
- Improve: REQ-003: cycle 1: a look-alike manifest folder passed: the exemption matches case: suite pass (2026-12-04T06:27:05Z)
- Tests run: full suite: 606 passed, 0 failed (2026-12-04T06:27:05Z)
Complete: P2 (2026-12-04T06:27:05Z)

---

### P3: Validate and Accept

| Field | Value |
|-------|-------|
| Start | `2026-12-04T06:27:05Z` |
| End | `2026-12-04T06:30:15Z` |
| Wall clock | `3` |
| Model tier | primary |
| Skills loaded | ravintio-validate-and-accept |
| Agents spawned | `1` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | none |

OS gap: local macos, CI ubuntu, windows

Docs edit pass: 1 cycle, docs-edit loop. Changed docs/architecture-overview.md and the changelog (8 edits). prose-check exit 0.

Blocked call: gate-write refused a scratch script under `.t/`, so the execution checks ran from standard input.

Full suite: the clean-clone run at the end of P2 covers the code. Later commits change docs and plan records only. CI runs it again.

Complete: P3 (2026-12-04T06:30:15Z)
Queue item langfuse-runbook-manifest: applied in docs/manifest/langfuse-local-install.md.yml, type how-to, naming eval-run.mjs

Queue item favour-latest-releases: applied in _version-policy.md and ravintio-plan/SKILL.md


---

### P4: Ship

| Field | Value |
|-------|-------|
| Start | `2026-12-04T06:30:40Z` |
| End | `2026-12-04T06:30:40Z` |
| Wall clock | `0` |
| Model tier | primary |
| Skills loaded | ravintio-ship |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | initiative step 31 |

Skips: none

Complete: P4 (2026-12-04T06:30:40Z)

---

## Summary (filled at ship, P4)

| Metric | Value |
|--------|-------|
| Total phases completed | `5` |
| Total wall clock | `74 minutes` |
| Total agents spawned | `2` |
| Total MCP calls | `0` |
| Phases using parallelism | `none` |
| Primary tier agent calls | `2` |
| Cheaper tier agent calls | `0` |
| Self-corrections | `0` |
| Phases skipped | `none` |

CI duration: 496s (run 47282010918, 2026-12-04T06:39:55Z)
