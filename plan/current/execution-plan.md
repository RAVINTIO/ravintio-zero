---
title: "Execution Plan - runner-named-suites"
summary: "Named suite runs and a per-suite time limit in run-tests.sh."
status: "active"
version: "0.199.0"
---
# Execution Plan - runner-named-suites

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000744-runner-named-suites
**Version:** 0.199.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-named-suites.md](requirements/req-001-named-suites.md) | Suites named as arguments run with the full run's environment |
| [req-002-suite-time-limit.md](requirements/req-002-suite-time-limit.md) | A suite past its limit stops and is named |
| [req-003-pass-signal.md](requirements/req-003-pass-signal.md) | The limit never turns a failure into a pass |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Performance | The limit adds little time to a suite | under 1 second for each suite | A named run of a passing suite in the new test |
| NFR-002 | Reliability | The default limit leaves a wide margin | 1800 s, over 4 times the slowest CI shard of 378 s | CI job times of run 47494063141 |

## Data Model Summary

None. The run changes no stored data.

## Pass signal paths

The runner judges a suite by its exit code. Exit 0 is the pass signal.

| Path | Result | Criterion |
|------|--------|-----------|
| Suite exits 0 before the limit | pass | REQ-001 AC-1 |
| Suite reaches the limit, then exits 0 on `TERM` | fail | REQ-003 AC-1 |
| Suite reaches the limit and a signal ends it | fail | REQ-002 AC-1 |
| Suite exits non-zero, including 124, or a signal ends it early | fail | REQ-003 AC-2 |
| No `perl`, so the suite runs with no limit | the suite's own code | REQ-003 AC-3 |
| `perl` cannot start the suite | fail, exit 127 | REQ-003 AC-2 |

## Component Interactions

```mermaid
flowchart LR
    A[step agent] -->|suite names| B[run-tests.sh]
    B -->|limit| C[suite process tree]
```

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Skill-text budget: the total is 1720 of 1720 lines | `test-0000359-req-001-no-tree-git-under-subagents.sh`, `test-0000384-skill-text.sh`, `test-0000578-req-001-pass-signal-paths.sh`, `test-0000743-req-001-002-p2-checks.sh` | U2 adds no line |
| Skill-text budget: new `run-tests` command | `test-0000151-req-008-quiet-test-output.sh` | U2 |
| Rule edit: `implement-affected-tests` | `test-0000385-req-001-affected-tests.sh` | U2 |
| Runner copied into a fixture | `test-0000036-req-001-003-runner.sh` (also in `regression/`), `test-0000151-req-008-quiet-test-output.sh`, `test-0000251-req-001-runners-clear-step-variable.sh`, `test-0000315-req-001-runners-clear-environment.sh`, `test-0000315-req-002-003-final-tree-check.sh`, `test-0000358-req-004-failed-suite-list.sh`, `test-0000409-req-001-runner-shards.sh`, `test-0000548-req-001-suite-marker.sh`, `test-0000614-req-002-runner-step-tmp.sh`, `test-0000614-req-003-runner-git-ceiling.sh`, `test-0000743-req-001-002-p2-checks.sh` | U1 |
| Runner text pins | `test-0000314-req-003-suite-keeps-step-logs.sh`, `test-0000380-req-003-timeout-helper.sh`, `test-0000462-req-001-git-identity-isolation.sh`, `test-0000621-req-005-no-live-control-writes.sh` | U1 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U1, U2 |
| New test file | `test-0000164-req-008` style suites. Copies go in `src/ravintio-zero/tests/` and `ravintio-zero/tests/` | U1, U2 |
| Backlog entry id 0000726 | none found | none |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/tests/run-tests.sh` | 85db5455 | U1 |
| `src/ravintio-zero/tests/README.md` | 3de4c5c2 | U1 |
| `src/ravintio-zero/skills/ravintio-implement/SKILL.md` | 94f09830 | U2 |
| `src/ravintio-zero/component.yml` | 94f09830 | U3 |
| `docs/architecture-overview.md` | 9f183989 | U3 |

## Concurrency plan

- U1 is the runner: REQ-001 AC-1 and AC-2, REQ-002, and REQ-003.
- U2 is the skill rule: REQ-001 AC-3.
- U3 is the living docs.
- U1 and U2 add their new suite to `src/ravintio-zero/tests/` and mirror it in `ravintio-zero/tests/`.

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | `run-tests.sh`, tests `README.md`, `test-0000744-req-001-003-named-suites.sh` | 1 | none | none |
| U2 | none | implement `SKILL.md`, `test-0000744-req-001-skill-text.sh` | 1 | none | none |
| U3 | U1, U2 | `docs/architecture-overview.md`, `component.yml` | 2 | Describes what U1 and U2 built | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | No suite needs more than 1800 seconds | A valid suite fails |
| A-002 | `perl` and `ps` exist where `run-tests.sh` runs | The limit does not apply or leaves child processes |

## Open Questions

None.
