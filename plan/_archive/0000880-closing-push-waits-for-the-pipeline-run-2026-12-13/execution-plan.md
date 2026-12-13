# Execution Plan - Closing push waits for the pipeline run

> Every requirement must be traceable to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000880-closing-push-waits-for-the-pipeline-run
**Version:** 0.213.0
**Status:** active

## Active Skills

| Skill | Scope | Purpose |
|-------|-------|---------|
| None | plan | No capability skill applies. |

## Functional Requirements Directory

Functional requirements are split into individual files, one user story per file, at `plan/current/requirements/`.

| File | Requirement |
|------|------------|
| [req-001-closing-push-refresh.md](requirements/req-001-closing-push-refresh.md) | The closing push merges the base and rebuilds shared files first |
| [req-002-conflict-exit-in-the-rule.md](requirements/req-002-conflict-exit-in-the-rule.md) | The rule names the pipeline wait conflict exit |
| [req-003-queue-waits-for-the-run.md](requirements/req-003-queue-waits-for-the-run.md) | The merge queue calls the pipeline wait |
| [req-004-driver-waits-for-the-run.md](requirements/req-004-driver-waits-for-the-run.md) | The driver calls the pipeline wait |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Performance | The driver check blocks for a bounded time | At most 60 seconds for one PR | A stub wait asserts `PIPELINE_WAIT_SECONDS=60` |
| NFR-002 | Security | The scripts give the wait its arguments as an array | 0 shell calls | A suite reads the call sites |

## API Summary

None. No endpoint changes.

## Data Model Summary

None. No data changes.

## Component Interactions

```mermaid
flowchart LR
    Q[merge-queue.mjs] -->|spawn| W[pipeline-wait.mjs]
    D[initiative-run.mjs] -->|spawn| W
    W -->|gh run list, gh pr view| G[GitHub]
```

## Test impact

<!-- rule: piv-template-test-impact-table -->
| Cause | Test | Unit |
|-------|------|------|
| Item 6 and item 7 text changes | `test-0000043-req-005-roadmap-advance.sh`, `test-0000452-req-001-archive-after-ci.sh`, `test-0000452-req-002-ready-needs-green.sh`, `test-0000657-req-004-ready-text.sh`, `test-0000748-req-003-005-006-text.sh`, `test-0000840-req-006-wait-exits-on-conflict.sh` | U1 |
| `waitForChecks` gains a wait | `test-0000043-req-005-roadmap-advance.sh`, `test-0000378-req-002-003-merge-queue.sh`, `test-0000392-req-003-queue-waits-for-ci.sh`, `test-0000405-req-001-short-base-merge-subject.sh`, `test-0000411-req-001-queue-waits.sh`, `test-0000454-req-001-queue-failure-recovery.sh`, `test-0000456-req-001-queue-resolves.sh`, `test-0000458-req-001-refuse-step-merge.sh`, `test-0000464-req-001-002-queue-branches.sh`, `test-0000464-req-003-dash-guard.sh`, `test-0000481-req-001-queue-regenerates.sh`, `test-0000481-req-002-renumber-then-regenerate.sh`, `test-0000483-req-001-queue-stops-on-conflict.sh`, `test-0000485-req-002-queue-renumbers.sh`, `test-0000546-req-001-restore-written-files.sh`, `test-0000615-req-001-003-queue-refuses-unarchived.sh`, `test-0000842-req-001-about-fields.sh` | U2 |
| `greenArchivedPr` gains a wait | `test-0000622-req-002-queue-green-archived-pr.sh` | U3 |
| Skill text budget | none found. No unit edits a `SKILL.md`. | none |
| Regression pack twins | none found | none |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/standards/roadmap-standards.md` | 121914c1 | U1 |
| `src/ravintio-zero/skills/ravintio-ship/references/ship-steps.md` | f550e160 | U1 |
| `src/ravintio-zero/scripts/merge-queue.mjs` | 121914c1 | U2 |
| `src/ravintio-zero/scripts/initiative-run.mjs` | 34d70039 | U3 |
| `docs/architecture-overview.md` | f550e160 | U4 |
| `ravintio-zero/tests/test-0000880-req-001-002-closing-push-text.sh` | new | U1 |
| `ravintio-zero/tests/test-0000880-req-003-queue-waits-for-the-run.sh` | new | U2 |
| `ravintio-zero/tests/test-0000880-req-004-driver-waits-for-the-run.sh` | new | U3 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | `src/ravintio-zero/standards/roadmap-standards.md`, `src/ravintio-zero/skills/ravintio-ship/references/ship-steps.md`, `src/ravintio-zero/tests/test-0000880-req-001-002-closing-push-text.sh`, `ravintio-zero/standards/roadmap-standards.md`, `ravintio-zero/skills/ravintio-ship/references/ship-steps.md`, `ravintio-zero/tests/test-0000880-req-001-002-closing-push-text.sh` | 1 | none | none |
| U2 | none | `src/ravintio-zero/scripts/merge-queue.mjs`, `src/ravintio-zero/tests/test-0000880-req-003-queue-waits-for-the-run.sh`, 17 queue suites, `ravintio-zero/scripts/merge-queue.mjs`, `ravintio-zero/tests/test-0000880-req-003-queue-waits-for-the-run.sh` | 1 | none | none |
| U3 | none | `src/ravintio-zero/scripts/initiative-run.mjs`, `src/ravintio-zero/tests/test-0000880-req-004-driver-waits-for-the-run.sh`, `src/ravintio-zero/tests/test-0000622-req-002-queue-green-archived-pr.sh`, `ravintio-zero/scripts/initiative-run.mjs`, `ravintio-zero/tests/test-0000880-req-004-driver-waits-for-the-run.sh`, `ravintio-zero/tests/test-0000622-req-002-queue-green-archived-pr.sh` | 1 | none | none |
| U4 | U1, U2, U3 | `docs/architecture-overview.md`, `docs/adr/0401-queue-and-driver-wait-for-the-pipeline-run.md`, `plan/changelog/` | 2 | The docs describe what U1 to U3 built | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | `pipeline-wait.mjs` runs from the queue worktree and the driver root. | The call needs a working folder argument. |
| A-002 | A wait of 60 seconds is enough for a finished run to list. | The driver falls back to the resume rule more often. |

## Open Questions

None.
