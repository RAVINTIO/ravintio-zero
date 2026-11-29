# Execution Plan - Pin update marker needs no postmortem

> Every requirement traces to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000629-pin-update-marker
**Version:** 0.162.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-pin-update-marker.md](requirements/req-001-pin-update-marker.md) | Check 8 accepts a `Pin update:` line with no postmortem when the plan names the suite |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Compatibility | Every existing check 8 case keeps its result | 0 changed results | The suites in `## Test impact` pass |
| NFR-002 | Security | The marker passes only when the plan names the suite | 0 passes with an unnamed suite | The new test covers AC-2 |

## API Summary

None. The feature builds no API.

## Data Model Summary

None. The feature changes a script check and text.

## Component Interactions

```mermaid
flowchart LR
    A[build-log.md Pin update line] -->|read by| B[build-log-check.mjs check 8]
    B -->|looks up suite in| C[execution-plan.md]
```

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Check 8 edit | `test-0000392-req-001-ship-postmortem-check.sh`, `test-0000358-req-002-003-build-log-checks.sh`, `test-0000580-req-003-check-docs-unit.sh`, `test-0000617-req-001-batched-markers.sh`, `test-0000617-req-003-early-complete.sh`, `test-0000617-req-004-clean-log-passes.sh`, `test-0000487-req-002-check-decisions.sh`, `test-0000576-req-001-start-time-check.sh`, `test-0000248-req-002-build-log-wall-clock-check.sh` | U-001 |
| Prose rewrite (governance standard marker list) | `test-0000173-req-002-thresholds-gate.sh`, `test-0000173-req-003-metric-markers.sh`, `test-0000202-req-002-improve-marker.sh`, `test-0000575-req-002-skill-wiring.sh`, `test-0000472-req-002-ci-duration-standards.sh`, `test-0000386-req-001-inline-tdd-path.sh` | U-001 |
| Reference file edit (`orchestrator-exception-stops.md`) | `test-0000151-req-011-orchestrator-references-split.sh` | U-001 |
| Template edit (`build-log.template.md`) | `test-0000172-req-003-phase-timing.sh`, `test-0000043-req-012-progress-markers-and-resume.sh`, `test-0000580-req-001-docs-class.sh`, `test-0000386-req-002-unit-class-tier-effort.sh`, `test-0000006-build-assessment.sh` | U-001 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U-001 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, `test-0000042-req-010-pack-wording-allowlist.sh`, and the same new test under `src/ravintio-zero/tests/` | U-001 |
| Fixture-pinned line | `ravintio-zero/tests/fixtures/0000151-orchestrator-skill-base.md` holds base lines. The step adds text and keeps each base line. | U-001 |
| Regression copies | `ravintio-zero/tests/regression/test-0000006-build-assessment.sh` | U-001 |
| Backlog entry id | none found for 0000586 | U-002 |

## Branch-point reads

Base `origin/initiative/0000613-full-backlog`, read after `git fetch origin`.

| File | Commit read | Unit |
|------|-------------|------|
| `ravintio-zero/scripts/build-log-check.mjs` and its `src/` copy | 12abf996 | U-001 |
| `ravintio-zero/standards/workflow-governance-standards.md` and its `src/` copy | bba6bd0f | U-001 |
| `ravintio-zero/skills/ravintio-orchestrator/references/orchestrator-exception-stops.md` and its `src/` copy | 6bc409da | U-001 |
| `ravintio-zero/templates/build-log.template.md` and its `src/` copy | 7d1bbe17 | U-001 |
| `ravintio-zero/tests/test-0000629-req-001-pin-update-marker.sh` and its `src/` copy | new | U-001 |
| `docs/architecture-overview.md`, `docs/decisions-index.md` | read at U-002 | U-002 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-001 | none | `build-log-check.mjs`, `workflow-governance-standards.md`, `orchestrator-exception-stops.md`, `build-log.template.md`, `test-0000629-req-001` in both trees | 1 | One check with its text and test, no second unit to batch with | none |
| U-002 | U-001 | `docs/architecture-overview.md`, `docs/decisions-index.md`, `docs/adr/0361-pin-update-marker.md`, `plan/changelog/` | 2 | The docs describe the finished unit | none |

U-002 is the living docs unit. It has no executable check, so it logs `RED:` and `GREEN:` lines with class `docs`. Each line names the prose check.

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | The plan names a suite by its file name. | The check finds no match, and the step names the file in the plan. |
| A-002 | `workflow-metrics.mjs` counts only `Rework: REQ-{nnn}:` lines. | A metrics test fails and the step adjusts it. |

## Open Questions

None.
