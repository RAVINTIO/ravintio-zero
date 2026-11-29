# Execution Plan - Plan lists both test trees for a new test

> Every requirement must be traceable to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000627-plan-names-both-test-trees
**Version:** 0.159.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

Functional requirements are split into individual files, one user story per file, at `plan/current/requirements/`.

| File | Requirement |
|------|------------|
| [req-001-new-test-source-copy.md](requirements/req-001-new-test-source-copy.md) | The new test file cause lists the `src/ravintio-zero/tests/` copy |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Size | The edit adds no line to the Test impact scan | 22 lines or fewer | `test-0000383-req-001-005-test-impact-causes.sh` counts the lines |
| NFR-002 | Consistency | The two pack trees hold identical files | 0 differences | `cmp` on the reference and the new test |

## API Summary

None. The feature builds no API.

## Data Model Summary

None. The feature holds no data.

## Component Interactions

```mermaid
flowchart LR
    A[ravintio-plan skill] -->|reads| B[test-impact-causes.md]
```

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Backlog entry id 0000590 and 0000596 | none found | U-1 |
| Reference file edit | `test-0000383-req-001-005-test-impact-causes.sh`, `test-0000562-req-001-003-pack-file-edit-cause.sh`, `test-0000577-req-001-diff-reader-cause.sh`, and the 0000620, 0000563 to 0000571 cause suites. No regression copy. | U-1 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`. No regression copy. | U-1 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh`. No regression copy. | U-1 |
| Prose rewrite | `test-0000383` and `test-0000562` pin the labels `New test file` and `Non-suite file`, and the text `test-0000164-req-008`, `run-tests.sh`, `run-tests.ps1`. The edit keeps all of them. | U-1 |
| Size cap | Seven suites cap the scan at 22 lines. The edit adds no line. | U-1 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | b76d5985 | U-1 |
| `ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | b76d5985 | U-1 |
| `src/ravintio-zero/tests/test-0000627-req-001-new-test-source-copy.sh` | new | U-1 |
| `ravintio-zero/tests/test-0000627-req-001-new-test-source-copy.sh` | new | U-1 |
| `docs/architecture-overview.md` | read at tip of `origin/initiative/0000613-full-backlog` in U-2 | U-2 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-1 | none | both `test-impact-causes.md` copies, both copies of the new test | 1 | none | none |
| U-2 | none | `docs/architecture-overview.md` | 1 | none | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Both pack trees stay identical | A mirror test fails and the step syncs the trees |

## Open Questions

None.
