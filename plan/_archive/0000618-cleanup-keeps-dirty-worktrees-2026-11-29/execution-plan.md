# Execution Plan - Cleanup keeps worktrees with unsaved work

> Every requirement must be traceable to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000618-cleanup-keeps-dirty-worktrees
**Version:** 0.162.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

Functional requirements are split into individual files, one user story per file, at `plan/current/requirements/`.

| File | Requirement |
|------|------------|
| [req-001-keep-uncommitted-worktrees.md](requirements/req-001-keep-uncommitted-worktrees.md) | Cleanup removes a worktree without `--force` and keeps one with uncommitted files |
| [req-002-keep-unpushed-worktrees.md](requirements/req-002-keep-unpushed-worktrees.md) | Cleanup keeps a worktree with unpushed commits and removes a clean, pushed one |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Safety | The script never deletes a worktree when a git check fails | 0 removals after a failed check | The REQ-001 AC-3 test |
| NFR-002 | Consistency | The two pack trees hold identical files | 0 differences | `cmp` on the script and both tests |

## API Summary

None. The feature builds no API.

## Data Model Summary

None. The feature holds no data.

## Component Interactions

```mermaid
flowchart LR
    A[initiative-cleanup.mjs] -->|git status, rev-list| B[step worktree]
    A -->|git worktree remove| B
```

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Backlog entry id 0000610 | none found | U-1 |
| Output order | `test-0000581-req-001-004-cleanup-script.sh` reads the `Removed:` and `Kept:` lines. The edit keeps every existing line. No regression copy. | U-1 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh`. No regression copy. | U-1, U-2 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, `run-tests.sh`, and `run-tests.ps1`. The new tests are `test-*.sh` suites under both test trees. | U-1 |
| Prose rewrite | `test-0000581-req-005-delivery-text.sh` pins `initiative-cleanup.mjs`, `plan/.initiative-runner.lock`, `.git/ravintio-archive/`, `plan/.initiative-queue/`, and `the human merges the PR` in `rm-delivery-cleanup`. The edit keeps all of them. | U-2 |
| Anchor edit | none, the unit adds no anchor | U-2 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `ravintio-zero/scripts/initiative-cleanup.mjs` | 52f29901 | U-1 |
| `src/ravintio-zero/scripts/initiative-cleanup.mjs` | 52f29901 | U-1 |
| `ravintio-zero/tests/test-0000618-req-001-keep-uncommitted-worktrees.sh` | new | U-1 |
| `src/ravintio-zero/tests/test-0000618-req-001-keep-uncommitted-worktrees.sh` | new | U-1 |
| `ravintio-zero/tests/test-0000618-req-002-keep-unpushed-worktrees.sh` | new | U-1 |
| `src/ravintio-zero/tests/test-0000618-req-002-keep-unpushed-worktrees.sh` | new | U-1 |
| `ravintio-zero/standards/roadmap-standards.md` | 37fd7950 | U-2 |
| `src/ravintio-zero/standards/roadmap-standards.md` | 37fd7950 | U-2 |
| `docs/architecture-overview.md` | cf770ef2 | U-2 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-1 | none | both `initiative-cleanup.mjs` copies, both copies of the two new tests | 1 | none | none |
| U-2 | none | both `roadmap-standards.md` copies, `docs/architecture-overview.md` | 1 | none | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Both pack trees stay identical | A mirror test fails and the step syncs the trees |

## Open Questions

None.
