# Execution Plan - New plan scan causes

> Every requirement must be traceable to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000741-new-plan-scan-causes
**Version:** 0.190.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

Functional requirements are split into individual files, one user story per file, at `plan/current/requirements/`.

| File | Requirement |
|------|------------|
| [req-001-driver-environment-cause.md](requirements/req-001-driver-environment-cause.md) | The scan holds a `Driver environment` cause |
| [req-002-rule-edit-cause.md](requirements/req-002-rule-edit-cause.md) | The scan holds a `Rule edit` cause |
| [req-003-new-pack-folder-cause.md](requirements/req-003-new-pack-folder-cause.md) | The scan holds a `New pack folder` cause and keeps a cap of 25 lines |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Size | The scan stays small | 25 non-blank lines or fewer | The cap suites count the lines |
| NFR-002 | Consistency | The two pack trees hold identical files | 0 differences | `sync-installed.mjs --check` |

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

The cap suites are `test-0000383`, `0000567`, `0000568`, `0000569`, `0000570`, `0000571`, `0000577`, `0000620`, `0000627`, and `0000628` (the `-req-001` suites).

| Cause | Test | Unit |
|-------|------|------|
| Backlog entry ids 0000665, 0000684, and 0000698 | none found | U-1 |
| Reference file edit | The ten cap suites, plus `test-0000562-req-001-003-pack-file-edit-cause.sh`, `test-0000563-req-001-output-order-cause.sh`, `test-0000564-req-001-hook-change-cause.sh`, `test-0000565-req-001-path-move-cause.sh`, and `test-0000566-req-001-history-move-cause.sh`. No regression copy. | U-1 |
| Size cap | The ten cap suites cap the scan at 22 lines. `test-0000620-req-001-002-anchor-edit-cause.sh` also checks that seven of them hold `le 22`. `test-0000246-req-001-test-impact-scan.sh` caps the `SKILL.md` section, which stays unchanged. | U-1 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, `test-0000042-req-010-pack-wording-allowlist.sh`, `run-tests.sh`, `run-tests.ps1`, and the `src/ravintio-zero/tests/` copy. No regression copy. | U-1 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh`. No regression copy. | U-1 |
| Anchor edit | `wc -c` on the reference: none found. Setup render list: none found. `helpers/anchor-conversions.txt` needs no new row, because the new suite calls `assert_rule`. | U-1 |
| Fixture-pinned line | none found | U-1 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | 2a6fd55c | U-1 |
| `ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | 2a6fd55c | U-1 |
| `src/ravintio-zero/tests/test-0000383-req-001-005-test-impact-causes.sh` | 11f0bee7 | U-1 |
| `ravintio-zero/tests/test-0000383-req-001-005-test-impact-causes.sh` | 11f0bee7 | U-1 |
| `src/ravintio-zero/tests/test-0000567-req-001-002-size-cap-frozen-lines.sh` | 11f0bee7 | U-1 |
| `ravintio-zero/tests/test-0000567-req-001-002-size-cap-frozen-lines.sh` | 11f0bee7 | U-1 |
| `src/ravintio-zero/tests/test-0000568-req-001-prose-rewrite-cause.sh` | 11f0bee7 | U-1 |
| `ravintio-zero/tests/test-0000568-req-001-prose-rewrite-cause.sh` | 11f0bee7 | U-1 |
| `src/ravintio-zero/tests/test-0000569-req-001-pack-content-cause.sh` | 11f0bee7 | U-1 |
| `ravintio-zero/tests/test-0000569-req-001-pack-content-cause.sh` | 11f0bee7 | U-1 |
| `src/ravintio-zero/tests/test-0000570-req-001-sibling-copy-line.sh` | 11f0bee7 | U-1 |
| `ravintio-zero/tests/test-0000570-req-001-sibling-copy-line.sh` | 11f0bee7 | U-1 |
| `src/ravintio-zero/tests/test-0000571-req-001-skill-wide-grep-pin.sh` | 11f0bee7 | U-1 |
| `ravintio-zero/tests/test-0000571-req-001-skill-wide-grep-pin.sh` | 11f0bee7 | U-1 |
| `src/ravintio-zero/tests/test-0000577-req-001-diff-reader-cause.sh` | 11f0bee7 | U-1 |
| `ravintio-zero/tests/test-0000577-req-001-diff-reader-cause.sh` | 11f0bee7 | U-1 |
| `src/ravintio-zero/tests/test-0000620-req-001-002-anchor-edit-cause.sh` | 11f0bee7 | U-1 |
| `ravintio-zero/tests/test-0000620-req-001-002-anchor-edit-cause.sh` | 11f0bee7 | U-1 |
| `src/ravintio-zero/tests/test-0000627-req-001-new-test-source-copy.sh` | 0c2b8d3e | U-1 |
| `ravintio-zero/tests/test-0000627-req-001-new-test-source-copy.sh` | 0c2b8d3e | U-1 |
| `src/ravintio-zero/tests/test-0000628-req-001-renumbered-list-cause.sh` | 2a6fd55c | U-1 |
| `ravintio-zero/tests/test-0000628-req-001-renumbered-list-cause.sh` | 2a6fd55c | U-1 |
| `src/ravintio-zero/tests/test-0000741-req-001-003-new-scan-causes.sh` | new | U-1 |
| `ravintio-zero/tests/test-0000741-req-001-003-new-scan-causes.sh` | new | U-1 |
| `docs/architecture-overview.md` | 85db5455 | U-2 |

## Concurrency plan

U-1 covers REQ-001 to REQ-003, because all three edit one file and share one suite.

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-1 | none | both `test-impact-causes.md` copies, both copies of the ten cap suites, both copies of the new suite | 1 | none | none |
| U-2 | none | `docs/architecture-overview.md` | 1 | none | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Both pack trees stay identical | A mirror test fails and the step syncs the trees |

## Open Questions

None.
