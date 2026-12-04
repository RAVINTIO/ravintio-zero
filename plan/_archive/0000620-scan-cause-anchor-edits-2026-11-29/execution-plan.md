# Execution Plan - Plan scan cause for anchor edits

> Every requirement traces to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000620-scan-cause-anchor-edits
**Version:** 0.156.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-anchor-edit-cause.md](requirements/req-001-anchor-edit-cause.md) | The scan has an `Anchor edit` cause with three greps |
| [req-002-scan-pins.md](requirements/req-002-scan-pins.md) | A suite names the cause, and the scan size caps allow the new line |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Compatibility | Every existing cause line stays as it was | 0 changed lines | `git diff` of the reference shows only added lines |
| NFR-002 | Size | The scan stays small | 22 lines or fewer | The seven cap suites count the lines |

## API Summary

None. The feature builds no API.

## Data Model Summary

None. The feature changes skill text and tests only.

## Component Interactions

```mermaid
flowchart LR
    A[plan SKILL.md] -->|points to| B[test-impact-causes.md]
    B -->|names| C[Anchor edit cause]
    D[new suite] -->|checks| C
```

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Reference file edit | `test-0000383-req-001-005-test-impact-causes.sh`, `test-0000562` to `test-0000571`, and `test-0000577` name `test-impact-causes.md` | U-002 |
| Size cap | `test-0000383-req-001-005`, `test-0000567-req-001-002`, `test-0000568-req-001`, `test-0000569-req-001`, `test-0000570-req-001`, `test-0000571-req-001`, and `test-0000577-req-001` cap the scan at 21 lines | U-003 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U-002 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, `test-0000042-req-010-pack-wording-allowlist.sh` | U-001 |
| Anchor edit (this run) | Byte cap on the reference: none found. Setup copy: `setup.sh` copies `references/` as a folder, so no rendered change. Ratchet: none found, because the new suite has no regression copy. | U-002 |
| Backlog entry id | none found for 0000606 | U-004 |
| Fixture-pinned line | none found | U-002 |
| Regression copies | none found in `ravintio-zero/tests/regression/` for the seven cap suites | U-003 |

## Branch-point reads

Base `origin/initiative/0000613-full-backlog` at 23392f41, read after `git fetch origin`.

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` and its mirror in `ravintio-zero/` | bba6bd0f | U-002 |
| The seven cap suites in `src/ravintio-zero/tests/` and `ravintio-zero/tests/` | bba6bd0f | U-003 |
| `helpers/anchor-conversions.txt` in both test trees | bba6bd0f | U-001 |
| `docs/architecture-overview.md` | 61cf2a00 | U-004 |
| `docs/decisions-index.md` | 61cf2a00 | U-004 |
| `test-0000620-req-001-002-anchor-edit-cause.sh` in both test trees | new | U-001 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-001 | none | `test-0000620-req-001-002-anchor-edit-cause.sh` and `helpers/anchor-conversions.txt` in both test trees | 1 | The test must fail before the cause exists | none |
| U-002 | U-001 | `test-impact-causes.md` in both trees | 2 | The cause turns the new test green | none |
| U-003 | U-002 | The seven cap suites in both test trees | 3 | The new bullet breaks the caps, so the fix follows it | none |
| U-004 | U-002, U-003 | `docs/architecture-overview.md`, `docs/decisions-index.md`, `plan/changelog/` | 4 | The docs describe the finished units | none |

U-004 is the living docs unit. It has no executable check, so it logs `RED:` and `GREEN:` lines with class `docs`. Each line names the prose check.

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | The scan holds 21 non-empty lines before the change. | The caps need another value. |

## Open Questions

None.
