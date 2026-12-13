# Execution Plan - Stop lines and the step lifecycle

> Every requirement traces to a user story in the brief.

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000878-stop-lines-and-the-step-lifecycle
**Version:** 0.213.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

Functional requirements sit in `plan/current/requirements/`, one user story per file.

| File | Requirement |
|------|------------|
| [req-001-timed-resolved-line.md](requirements/req-001-timed-resolved-line.md) | A timed Resolved line clears a stop |
| [req-002-session-ends-at-result.md](requirements/req-002-session-ends-at-result.md) | A session ends at its result event |
| [req-003-status-names-ended-session.md](requirements/req-003-status-names-ended-session.md) | The status script names an ended session |
| [req-004-bounded-suite-wait.md](requirements/req-004-bounded-suite-wait.md) | A detached suite has a bounded wait |
| [req-005-watcher-relays-event-once.md](requirements/req-005-watcher-relays-event-once.md) | The watcher relays a phase event once |
| [req-006-heartbeat-names-worktree-suite.md](requirements/req-006-heartbeat-names-worktree-suite.md) | The heartbeat names a worktree suite |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Performance | The driver resolves a session that wrote its result and still has a child process. | Within the grace period of 5 seconds plus one poll | The REQ-002 suite with a 200 ms grace period |
| NFR-002 | Safety | The driver signals only descendants of its own session child. | Zero signals to an unrelated process | The REQ-002 AC-3 check |
| NFR-003 | Performance | The status script reads a step log. | At most 64 KB for each step | The REQ-003 suite with a 1 MB log |

## API Summary

None. The feature has no endpoint.

## Data Model Summary

None. The feature adds no stored entity. The status script prints one new line.

## Component Interactions

```mermaid
flowchart LR
    RUN[initiative-run.mjs] -->|imports| SS[step-stops.mjs]
    STA[initiative-status.mjs] -->|imports| SS
    RUN -->|reads result event| LOG[step-N.log]
    STA -->|reads log tail| LOG
    WAT[initiative-watch.mjs] -->|reads| BL[build-log.md]
    WAT -->|reads| PS[ps and lsof]
```

## Test impact

The scan covers the causes that this run triggers. Each cause names the greps that found its tests.

| Cause | Test | Unit |
|-------|------|------|
| Backlog entry id 0000854, 0000866, 0000869 | none found | u-living-docs |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | each unit that edits a pack file |
| Rule edit and pattern edit in `step-stops.mjs` | `test-0000737-req-002-uncounted-resume.sh`, `test-0000840-req-007-stop-record-hardening.sh`, `test-0000840-req-008-resume-and-binding.sh` | u-stop-lines |
| Output order (status) | `test-0000450-req-001-status-script.sh`, `test-0000450-req-004-report-format.sh`, `test-0000840-req-001-status-stopped-step.sh`, `test-0000840-req-002-status-recorded-stop.sh`, `test-0000641-req-001-002-readers.sh`, `test-0000641-req-003-006-server.sh`, `test-0000739-req-001-002-uncommitted-entries.sh` | u-stop-lines |
| Driver edit (`runStep`) | `test-0000840-req-005-driver-stop-no-build-log.sh`, `test-0000440-req-001-reply-block.sh`, `test-0000643-req-002-runner-options.sh`, `test-0000840-req-007-stop-record-hardening.sh`, and the 63 suites that run `initiative-run.mjs` | u-driver |
| Output order (watcher events and heartbeat) | `test-0000205-req-003-watch-script.sh`, `test-0000241-req-001-watcher-false-events.sh`, `test-0000354-req-005-watcher-wait.sh`, `test-0000379-req-006-watcher.sh`, `test-0000388-req-005-driver-watcher-time.sh`, `test-0000450-req-002-watcher-events.sh`, `test-0000622-req-003-watcher-own-build-log.sh`, `test-0000735-req-001-watcher-events.sh`, `test-0000840-req-003-heartbeat-last-event.sh`, `test-0000840-req-004-heartbeat-running-suite.sh`, `test-0000840-req-005-watcher-relays-stop.sh` | u-watch |
| Skill-text budget | `test-0000384-skill-text.sh`, `test-0000743-req-001-002-p2-checks.sh`, `test-0000245-req-003-004-repo-skills-and-size-cap.sh`, `test-0000151-req-008-quiet-test-output.sh` | u-validate-text |
| Rule edit (validate skill) | `test-0000557-req-001-safe-suite-wait.sh`, `test-0000633-req-001-monitor-expiry-rearm.sh`, `test-0000626-req-002-clean-clone-timeout.sh`, `test-0000385-req-003-clean-clone.sh`, `test-0000747-req-003-suite-reuse.sh`, `test-0000634-req-002-phase-text.sh` | u-validate-text |
| Docs edit of a run step | `test-0000753-req-001-trace-process-reference.sh` and `how-zero-works-trace.tsv` | u-living-docs |
| New test file | `test-0000164-req-008` style tests, `run-tests.sh`, `run-tests.ps1`, and the copy under `src/ravintio-zero/tests/` | each unit that adds a suite |
| Anchor edit | byte cap suites and `assert_` ratchet suites that name the validate skill | u-validate-text |
| New pack content | `test-0000042-req-010-pack-wording-allowlist.sh` and the repo-wide wording tests | u-validate-text |

Free lines under the cap: 156 of 1720 at the base commit. The validate unit adds one line.

## Branch-point reads

The reads come from `origin/initiative/0000876-full-open-backlog` after `git fetch origin` on 2026-12-13.

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/scripts/step-stops.mjs` | 34d70039 | u-stop-lines |
| `src/ravintio-zero/scripts/initiative-status.mjs` | 34d70039 | u-stop-lines |
| `src/ravintio-zero/scripts/initiative-run.mjs` | 34d70039 | u-driver |
| `src/ravintio-zero/scripts/initiative-watch.mjs` | 34d70039 | u-watch |
| `src/ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md` | dc4bab3d | u-validate-text |
| `src/ravintio-zero/tests/test-0000878-req-001-003-stop-lines.sh` | new | u-stop-lines |
| `src/ravintio-zero/tests/test-0000878-req-002-session-ends-at-result.sh` | new | u-driver |
| `src/ravintio-zero/tests/test-0000878-req-004-bounded-suite-wait.sh` | new | u-validate-text |
| `src/ravintio-zero/tests/test-0000878-req-005-006-watcher.sh` | new | u-watch |

## Concurrency plan

Units in one batch run at the same time, each in its own subagent. Each unit mirrors its pack edits from `src/ravintio-zero/` to `ravintio-zero/`. The agent runs `sync-installed.mjs` once after batch 1.

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| u-stop-lines | none | `step-stops.mjs`, `initiative-status.mjs`, and `test-0000878-req-001-003-stop-lines.sh` in both trees | 1 | none | none |
| u-driver | none | `initiative-run.mjs` and `test-0000878-req-002-session-ends-at-result.sh` in both trees | 1 | none | none |
| u-watch | none | `initiative-watch.mjs` and `test-0000878-req-005-006-watcher.sh` in both trees | 1 | none | none |
| u-validate-text | none | `src/ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md`, the same file under `ravintio-zero/`, and `test-0000878-req-004-bounded-suite-wait.sh` in both trees | 1 | none | none |
| u-pins | u-stop-lines, u-driver, u-watch, u-validate-text | each suite under both test trees that pins changed text | 2 | The pins name text that batch 1 changes. | none |
| u-living-docs | u-pins | `docs/architecture-overview.md` and each other file under `docs/` that the run changes | 3 | The pass reads the final code. | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | A leftover wait loop descends from the `claude -p` child. | The child ends and the process stays. The queue still runs. |
| A-002 | `lsof` exists on macOS and Linux runners. | The heartbeat names no worktree suite. Nothing else changes. |

## Open Questions

None.
