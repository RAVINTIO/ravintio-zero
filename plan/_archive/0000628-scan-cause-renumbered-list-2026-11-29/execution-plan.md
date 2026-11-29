# Execution Plan - Plan scan cause for a renumbered list

> Every requirement must be traceable to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000628-scan-cause-renumbered-list
**Version:** 0.163.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

Functional requirements are split into individual files, one user story per file, at `plan/current/requirements/`.

| File | Requirement |
|------|------------|
| [req-001-renumbered-list-cause.md](requirements/req-001-renumbered-list-cause.md) | The scan holds a `Renumbered list` cause and keeps 22 lines |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Size | The edit leaves the Test impact scan at the cap | 22 lines or fewer | `test-0000383-req-001-005-test-impact-causes.sh` counts the lines |
| NFR-002 | Consistency | The two pack trees hold identical files | 0 differences | `cmp` on the reference, the skill, and the new test |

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
| Backlog entry id 0000594 | none found | U-1 |
| Reference file edit | `test-0000383-req-001-005-test-impact-causes.sh`, `test-0000562-req-001-003-pack-file-edit-cause.sh`, `test-0000577-req-001-diff-reader-cause.sh`, and the 0000563 to 0000571, 0000620, and 0000627 cause suites. No regression copy. | U-1 |
| Skill-text budget | `test-0000246-req-001-test-impact-scan.sh` caps the SKILL.md scan section at 15 lines. The merge lowers the count. No regression copy. | U-1 |
| Size cap | Nine suites cap the scan at 22 lines. The merge frees one line for the new cause. | U-1 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, `run-tests.sh`, `run-tests.ps1`, and the `src/ravintio-zero/tests/` copy. No regression copy. | U-1 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh`. No regression copy. | U-1 |
| Anchor edit | `test-0000620-req-001-002-anchor-edit-cause.sh` checks the mirror and `helpers/anchor-conversions.txt`. The new anchor adds one line to the reference. No regression copy. | U-1 |
| Prose rewrite | `test-0000246`, `test-0000383`, and `test-0000620` pin `references/test-impact-causes.md` in SKILL.md. The merge keeps the sentence. | U-1 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | cf770ef2 | U-1 |
| `ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | cf770ef2 | U-1 |
| `src/ravintio-zero/skills/ravintio-plan/SKILL.md` | bba6bd0f | U-1 |
| `ravintio-zero/skills/ravintio-plan/SKILL.md` | bba6bd0f | U-1 |
| `src/ravintio-zero/tests/test-0000628-req-001-renumbered-list-cause.sh` | new | U-1 |
| `ravintio-zero/tests/test-0000628-req-001-renumbered-list-cause.sh` | new | U-1 |
| `docs/architecture-overview.md` | 40d3862e | U-2 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-1 | none | both `test-impact-causes.md` copies, both plan `SKILL.md` copies, both copies of the new test | 1 | none | none |
| U-2 | none | `docs/architecture-overview.md` | 1 | none | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Both pack trees stay identical | A mirror test fails and the step syncs the trees |

## Open Questions

None.
