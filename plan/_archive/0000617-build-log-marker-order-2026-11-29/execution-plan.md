# Execution Plan - Build log check rejects out-of-order markers

> Every requirement must be traceable to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000617-build-log-marker-order
**Version:** 0.153.0
**Status:** active

## Active Skills

| Skill | Scope | Purpose |
|-------|-------|---------|
| None | plan | No capability skill applies |

## Functional Requirements Directory

Functional requirements are split into individual files, one user story per file, at `plan/current/requirements/`.

Each file follows the naming convention `req-{NNN}-{kebab-slug}.md` and the [Requirement Template](../templates/requirement.template.md).

| File | Requirement |
|------|------------|
| [req-001-batched-markers.md](requirements/req-001-batched-markers.md) | Fail three or more units at one `RED:` and `GREEN:` time |
| [req-002-backdated-red.md](requirements/req-002-backdated-red.md) | Fail a `RED:` time before its `In progress:` time |
| [req-003-early-complete.md](requirements/req-003-early-complete.md) | Fail a `Complete:` time before the phase artefacts |
| [req-004-clean-log-passes.md](requirements/req-004-clean-log-passes.md) | Add no finding to an archived clean log |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Correctness | The new checks add no finding to a clean log | 0 new findings on the archived log of step 0000583 | REQ-004 test |
| NFR-002 | Performance | The check finishes on one log | Under 2 seconds | Time of the REQ-004 test run |

## API Summary

None. The check is a command line script. It exits 0 for clean and 1 for findings.

## Data Model Summary

None. The check reads `plan/current/build-log.md` and git history. It writes nothing.

## Component Interactions

```mermaid
flowchart LR
    A[ravintio-ship Step 3] -->|command line| B[build-log-check.mjs]
    B -->|git log| C[git history]
```

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U-001 |
| Output order: the script prints findings | `test-0000248-req-002-build-log-wall-clock-check.sh`, `test-0000358-req-002-003-build-log-checks.sh`, `test-0000386-req-001-inline-tdd-path.sh`, `test-0000392-req-001-ship-postmortem-check.sh`, `test-0000487-req-002-check-decisions.sh`, `test-0000575-req-001-marker-script.sh`, `test-0000576-req-001-start-time-check.sh`, `test-0000580-req-003-check-docs-unit.sh` | U-001 |
| Output order: a suite reads the last line | `test-0000575-req-001-marker-script.sh`, `test-0000580-req-002-class-on-markers.sh` | U-001 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh` | U-001 |
| Fixture-pinned line | none found | U-001 |
| Regression copy of a listed test | none found | U-001 |
| Skill-text budget | none found, because no `SKILL.md` changes | U-004 |
| Reference file edit | none found | U-004 |

A suite with a fixture log that holds three units at one time now fails. The unit that finds one updates the fixture and logs a `Rework:` line.

## Branch-point reads

Base branch: `initiative/0000613-full-backlog`.

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/scripts/build-log-check.mjs` | 7d1bbe17 | U-001, U-002, U-003 |
| `ravintio-zero/scripts/build-log-check.mjs` | 7d1bbe17 | U-001, U-002, U-003 |
| `docs/architecture-overview.md` | 69600f83 | U-004 |
| `src/ravintio-zero/tests/test-0000617-req-001-batched-markers.sh` | new | U-001 |
| `ravintio-zero/tests/test-0000617-req-001-batched-markers.sh` | new | U-001 |
| `src/ravintio-zero/tests/test-0000617-req-004-clean-log-passes.sh` | new | U-001 |
| `ravintio-zero/tests/test-0000617-req-004-clean-log-passes.sh` | new | U-001 |
| `src/ravintio-zero/tests/test-0000617-req-002-backdated-red.sh` | new | U-002 |
| `ravintio-zero/tests/test-0000617-req-002-backdated-red.sh` | new | U-002 |
| `src/ravintio-zero/tests/test-0000617-req-003-early-complete.sh` | new | U-003 |
| `ravintio-zero/tests/test-0000617-req-003-early-complete.sh` | new | U-003 |

## Concurrency plan

U-001 to U-003 edit one script, so they run in order. U-004 writes only a doc and shares no write target.

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-001 | none | `src/ravintio-zero/scripts/build-log-check.mjs`, `ravintio-zero/scripts/build-log-check.mjs`, REQ-001 and REQ-004 tests in both trees | 1 | none | none |
| U-004 | none | `docs/architecture-overview.md` | 1 | none | none |
| U-002 | U-001 | `src/ravintio-zero/scripts/build-log-check.mjs`, `ravintio-zero/scripts/build-log-check.mjs`, REQ-002 test in both trees | 2 | The unit edits the script that U-001 edits | none |
| U-003 | U-002 | `src/ravintio-zero/scripts/build-log-check.mjs`, `ravintio-zero/scripts/build-log-check.mjs`, REQ-003 test in both trees | 3 | The unit edits the script that U-002 edits | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Ship runs the check before the archive. | A P4 archive rule would fail every step. |
| A-002 | Archived logs of clean steps carry real times in order. | The REQ-004 test fails and P2 picks another clean log. |

## Open Questions

None.
