# Execution Plan - Restarted step refreshes a stale worktree

> Every requirement must be traceable to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000622-restart-refreshes-stale-worktree
**Version:** 0.163.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

Functional requirements are split into individual files, one user story per file, at `plan/current/requirements/`.

| File | Requirement |
|------|------------|
| [req-001-refresh-stale-worktree.md](requirements/req-001-refresh-stale-worktree.md) | A reused step worktree moves to the initiative ref |
| [req-002-queue-green-archived-pr.md](requirements/req-002-queue-green-archived-pr.md) | The driver queues a green archived PR with no `ready` file |
| [req-003-watcher-own-build-log.md](requirements/req-003-watcher-own-build-log.md) | The watcher reads only the running step's own build log |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Safety | The driver writes `ready` only for an open, green PR into the initiative branch with no `plan/current/` file | 0 other cases | Fixture tests for each refusal case |
| NFR-002 | Consistency | The two pack trees hold identical files | 0 differences | `sync-installed.mjs --check` |
| NFR-003 | Responsiveness | The `gh` lookup adds one call per step that ends with no `ready` file | 1 call | The stub gh log in the fixture test |

## API Summary

None. The feature builds no API.

## Data Model Summary

None. The feature holds no data.

## Component Interactions

```mermaid
flowchart LR
    A[initiative-run.mjs] -->|git merge --ff-only| B[step worktree]
    A -->|gh pr list| C[GitHub]
    A -->|writes ready| D[control folder]
    E[initiative-watch.mjs] -->|reads| B
```

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Backlog entry id 0000599, 0000674, 0000675 | none found | U-1, U-2, U-3 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh`. No regression copy. | U-1, U-2, U-3, U-4 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`. Each new test is a `test-*.sh` suite, so `run-tests` finds it. The source copy goes under `src/ravintio-zero/tests/`. | U-1, U-2, U-3 |
| Output order | `test-0000354-req-001-driver-resume.sh` and `test-0000379-req-002-003-005-scheduler.sh` match the resume and start lines. `test-0000379-req-006-watcher.sh`, `test-0000354-req-005-watcher-wait.sh`, `test-0000450-req-002-watcher-events.sh`, and `test-0000241-req-001-watcher-false-events.sh` match heartbeat and event lines. | U-1, U-2, U-3 |
| Fixture helper edit | `helpers/scheduler-fixture.sh` feeds 0000379, 0000442, 0000501, 0000509, 0000555, and 0000583 suites. U-1 adds one line to the stub env file and no suite reads the new key. | U-1 |
| Anchor edit | `roadmap-standards.md` holds rule anchors. 32 suites name it, and `test-0000446-req-002-drain-rule-in-standards.sh` and `test-0000352-req-002-004-standards-rules.sh` pin its text. The edit adds rules and keeps every pinned line. | U-4 |
| Prose rewrite | none found | U-4 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `ravintio-zero/scripts/initiative-run.mjs` | 37fd7950 | U-1, U-2 |
| `src/ravintio-zero/scripts/initiative-run.mjs` | 37fd7950 | U-1, U-2 |
| `ravintio-zero/scripts/initiative-watch.mjs` | b7036830 | U-3 |
| `src/ravintio-zero/scripts/initiative-watch.mjs` | b7036830 | U-3 |
| `ravintio-zero/tests/helpers/scheduler-fixture.sh` | 61cf2a00 | U-1 |
| `src/ravintio-zero/tests/helpers/scheduler-fixture.sh` | 61cf2a00 | U-1 |
| `ravintio-zero/standards/roadmap-standards.md` | 8ba34c86 | U-4 |
| `src/ravintio-zero/standards/roadmap-standards.md` | 8ba34c86 | U-4 |
| `docs/architecture-overview.md` | cf770ef2 | U-4 |
| `test-0000622-req-001-refresh-stale-worktree.sh`, `test-0000622-req-002-queue-green-archived-pr.sh`, and `test-0000622-req-003-watcher-own-build-log.sh`, each in both test trees | new | U-1, U-2, U-3 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-1 | none | both copies of `initiative-run.mjs` (refresh), the fixture helper, and the REQ-001 test | 1 | none | none |
| U-3 | none | both copies of `initiative-watch.mjs` and the REQ-003 test | 1 | none | none |
| U-2 | U-1 | both copies of `initiative-run.mjs` (auto-ready) and the REQ-002 test | 2 | U-1 edits the same script | none |
| U-4 | U-1, U-2, U-3 | `ravintio-zero/standards/roadmap-standards.md`, `src/ravintio-zero/standards/roadmap-standards.md`, `docs/architecture-overview.md` | 3 | The text states what U-1 to U-3 built | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | `gh pr list --json statusCheckRollup` lists every check of the PR head | The driver queues a PR with a check it never saw |
| A-002 | A step with no commits of its own has a head that is an ancestor of the initiative ref | The step runs on an old chart, as today |
| A-003 | Both pack trees stay identical | A mirror test fails and the step syncs the trees |

## Open Questions

None.
