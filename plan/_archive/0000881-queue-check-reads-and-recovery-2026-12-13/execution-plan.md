# Execution Plan - Queue check reads and recovery

> Every requirement traces to a user story in the brief.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000881-queue-check-reads-and-recovery
**Version:** 0.214.0
**Status:** active

## Active Skills

| Skill | Scope | Purpose |
|-------|-------|---------|
| ravintio-implement | plan | Builds each unit with the TDD loop |

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-queue-recovers-held-runs.md](requirements/req-001-queue-recovers-held-runs.md) | One empty commit when every run reads `queued` |
| [req-002-queue-reads-run-conclusion.md](requirements/req-002-queue-reads-run-conclusion.md) | A passing run counts a pending check as passed |
| [req-003-billing-failure-named.md](requirements/req-003-billing-failure-named.md) | A stop line names a billing failure |
| [req-004-restart-keeps-tracked-changes.md](requirements/req-004-restart-keeps-tracked-changes.md) | A restart commits tracked changes before the merge |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Performance | The held-run recovery adds one wait at most | One extra `MQ_NOCHECKS_MS` | Queue suite with a fake `gh` |
| NFR-002 | Security | The billing quote stays inert text | 300 characters, no control characters | Helper unit test |

## API Summary

No API changes. The queue adds two `gh run list` calls and one `gh api` call.

## Data Model Summary

No data model. The queue stores no new state.

## Component Interactions

```mermaid
flowchart LR
    Q[merge-queue.mjs] -->|gh run list| G[GitHub]
    Q -->|import| B[billing-failure.mjs]
    A[initiative-activate.mjs] -->|import| B
    D[initiative-run.mjs] -->|git commit| W[step worktree]
```

## Test impact

Free lines under the cap: not applicable, no unit edits a `SKILL.md`.

| Cause | Test | Unit |
|-------|------|------|
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U1, U2, U3, U4 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, `run-tests.sh`, `run-tests.ps1`, and the copy under `src/ravintio-zero/tests/` | U1, U2, U3 |
| Import copy | `test-0000464-req-001-002-queue-branches.sh` copies the queue imports into a stub, so U2 adds `billing-failure.mjs` to that copy | U2 |
| Output order | `test-0000740-req-001-restart-merge.sh` reads the restart lines | U3 |
| Output order | `test-0000483-req-001-queue-stops-on-conflict.sh` reads the no-check stop line | U1 |
| Living doc | `test-0000646-req-001-how-zero-works.sh` and `test-0000753-req-001-trace-process-reference.sh` pin the how-zero-works steps and the rule text behind step 9 | U4 |
| Anchor edit | `test-0000391-req-008-standard-text.sh` and the byte cap suites that read `roadmap-standards.md` | U4 |
| Rule edit | none found, because U4 adds a rule and edits none | U4 |
| Skill text budget | none found, no skill edit | none |
| Hook change | none found | none |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `ravintio-zero/scripts/merge-queue.mjs` | 0d90ea72 | U1, U2 |
| `ravintio-zero/scripts/initiative-activate.mjs` | 92c7b643 | U2 |
| `ravintio-zero/scripts/initiative-run.mjs` | 0d90ea72 | U3 |
| `ravintio-zero/standards/roadmap-standards.md` | 0d90ea72 | U4 |
| `ravintio-zero/scripts/billing-failure.mjs` | new | U2 |
| `ravintio-zero/tests/test-0000881-req-001-002-queue-reads-runs.sh` | new | U1 |
| `ravintio-zero/tests/test-0000881-req-003-billing-failure.sh` | new | U2 |
| `ravintio-zero/tests/test-0000881-req-004-restart-saves-changes.sh` | new | U3 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | `src/ravintio-zero/scripts/merge-queue.mjs`, `ravintio-zero/scripts/merge-queue.mjs`, `src/ravintio-zero/tests/test-0000881-req-001-002-queue-reads-runs.sh`, `ravintio-zero/tests/test-0000881-req-001-002-queue-reads-runs.sh` | 1 | none | none |
| U3 | none | `src/ravintio-zero/scripts/initiative-run.mjs`, `ravintio-zero/scripts/initiative-run.mjs`, `src/ravintio-zero/tests/test-0000881-req-004-restart-saves-changes.sh`, `ravintio-zero/tests/test-0000881-req-004-restart-saves-changes.sh` | 1 | none | none |
| U2 | U1 | `src/ravintio-zero/scripts/billing-failure.mjs`, `ravintio-zero/scripts/billing-failure.mjs`, `src/ravintio-zero/scripts/initiative-activate.mjs`, `ravintio-zero/scripts/initiative-activate.mjs`, `src/ravintio-zero/scripts/merge-queue.mjs`, `ravintio-zero/scripts/merge-queue.mjs`, `src/ravintio-zero/tests/test-0000881-req-003-billing-failure.sh`, `ravintio-zero/tests/test-0000881-req-003-billing-failure.sh` | 2 | It edits `merge-queue.mjs` after U1 | none |
| U4 | U1, U2, U3 | `src/ravintio-zero/standards/roadmap-standards.md`, `ravintio-zero/standards/roadmap-standards.md`, `docs/about.md` | 3 | It describes the finished behaviour | none |

U1 is the queue reads unit. U2 is the billing failure unit. U3 is the restart saves changes unit. U4 is the rule text and living docs unit.

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | `gh run list --commit` lists runs for a commit within one poll | The recovery waits for the next poll |
| A-002 | A billing failure shows as a check run annotation | The stop line keeps the generic text |

## Open Questions

None.
