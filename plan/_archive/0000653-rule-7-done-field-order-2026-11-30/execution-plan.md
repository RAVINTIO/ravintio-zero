# Execution Plan - Rule 7 reads Done fields in any order

> Every requirement traces to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000653-rule-7-done-field-order
**Version:** 0.173.0
**Status:** active

## Active Skills

| Skill | Scope | Purpose |
|-------|-------|---------|
| none | plan | No capability skill applies |

## Functional Requirements Directory

Functional requirements sit at `plan/current/requirements/`, one user story per file.

| File | Requirement |
|------|------------|
| [req-001-any-field-order.md](requirements/req-001-any-field-order.md) | Check 7 finds inline or docs in any Done field |
| [req-002-out-of-order-finding.md](requirements/req-002-out-of-order-finding.md) | Check 7 reports a Done line with a value in the wrong field |
| [req-003-early-unit-check.md](requirements/req-003-early-unit-check.md) | `build-log-mark.mjs Done` refuses an unproven unit |
| [req-004-dispatch-standard-text.md](requirements/req-004-dispatch-standard-text.md) | The dispatch standard states the early check |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Performance | Check and mark scripts finish on a large log | Under 1 second for 1000 lines | Timed test run |

## API Summary

None. The feature adds no endpoint.

## Data Model Summary

| Entity | Owner Component | Key Fields | Relationships |
|--------|----------------|------------|--------------|
| Build log | ravintio-zero | Done line fields: class, tier, effort, time | none |

## Component Interactions

```mermaid
flowchart LR
    A[build-log-mark.mjs] -->|writes Done line| B[build-log.md]
    C[build-log-check.mjs] -->|reads| B
```

## Test impact

<!-- rule: piv-template-test-impact-table -->
| Cause | Test | Unit |
|-------|------|------|
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U1, U2, U3 |
| New test file | `test-0000164-req-008` style tests, and a copy of each new suite under `src/ravintio-zero/tests/` | U1, U2, U3 |
| Output order | none found | U1 |
| Backlog entry id 0000648 | none found | U1 |
| Fixture-pinned line | none found | U3 |
| Reference file edit | none found | U3 |
| Existing `Done` call with tier `inline` and no RED line | `test-0000575-req-001-marker-script.sh` (AC-2 and the checker case) | U2 |
| Existing `Done` call with tier `inline` and no RED line | `test-0000630-req-001-marker-inside-block.sh` (AC-1) | U2 |
| Rule `dispatch-done-line` text | `test-0000386-req-002-unit-class-tier-effort.sh` | U3 |
| Check 7 behaviour | `test-0000358-req-002-003-build-log-checks.sh`, `test-0000580-req-003-check-docs-unit.sh` | U1 |

Each listed test has no same-name file in `ravintio-zero/tests/regression/`, except where the manifest lists it. U2 reads the manifest before it edits a pin.

## Branch-point reads

Base branch: `origin/initiative/0000613-full-backlog`.

| File | Commit read | Unit |
|------|-------------|------|
| `ravintio-zero/scripts/build-log-check.mjs` | 10b59c0b | U1 |
| `src/ravintio-zero/scripts/build-log-check.mjs` | 10b59c0b | U1 |
| `ravintio-zero/scripts/build-log-mark.mjs` | 1b1d22b6 | U2 |
| `src/ravintio-zero/scripts/build-log-mark.mjs` | 1b1d22b6 | U2 |
| `ravintio-zero/tests/test-0000575-req-001-marker-script.sh` | 0bb32a4a | U2 |
| `ravintio-zero/tests/test-0000630-req-001-marker-inside-block.sh` | 1b1d22b6 | U2 |
| `ravintio-zero/standards/agent-dispatch-standards.md` | 7d1bbe17 | U3 |
| `src/ravintio-zero/standards/agent-dispatch-standards.md` | 7d1bbe17 | U3 |
| `docs/decisions-index.md` | 1b1d22b6 | U4 |
| `docs/adr/0366-done-fields-any-order-and-early-check.md` | new | U4 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | `ravintio-zero/scripts/build-log-check.mjs`, `src/ravintio-zero/scripts/build-log-check.mjs`, new suite `test-0000653-req-001-002-check-field-order.sh` in both trees | 1 | none | none |
| U2 | none | `ravintio-zero/scripts/build-log-mark.mjs`, `src/ravintio-zero/scripts/build-log-mark.mjs`, new suite `test-0000653-req-003-mark-refuses-unproven.sh`, the two pinned suites, in both trees | 1 | none | none |
| U3 | none | `ravintio-zero/standards/agent-dispatch-standards.md`, `src/ravintio-zero/standards/agent-dispatch-standards.md`, new suite `test-0000653-req-004-dispatch-text.sh` in both trees | 1 | none | none |
| U4 | U1, U2, U3 | `docs/decisions-index.md`, `docs/adr/0366-done-fields-any-order-and-early-check.md` | 2 | Records the ADR status after the code lands | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | No archived log needs a new pass of the check | Ship would fail an old log |

## Open Questions

None.
