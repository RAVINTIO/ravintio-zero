# Execution Plan - Plan scan causes for anchors and living docs

> Every requirement must be traceable to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000887-plan-scan-causes-for-anchors-and-living-docs
**Version:** 0.216.0
**Status:** active

## Active Skills

| Skill | Scope | Purpose |
|-------|-------|---------|
| ravintio-implement | plan | Runs the TDD loop for each unit |

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-anchor-placement.md](requirements/req-001-anchor-placement.md) | A new anchor goes after the last bullet of the rule above it |
| [req-002-enclosing-rule-grep.md](requirements/req-002-enclosing-rule-grep.md) | Grep for suites that read the enclosing rule |
| [req-003-git-in-caller-repo.md](requirements/req-003-git-in-caller-repo.md) | Test an embedded bare repository |
| [req-004-section-readers.md](requirements/req-004-section-readers.md) | Grep for `orch_section` and for suites that count rows |
| [req-005-step-log-guard.md](requirements/req-005-step-log-guard.md) | List the step log guard suite |
| [req-006-living-doc-edit.md](requirements/req-006-living-doc-edit.md) | Grep the tests for each edited living doc |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Size | The scan stays within its cap | 25 non-blank lines or fewer | `test-0000567` and `test-0000741` |
| NFR-002 | Consistency | The two trees match | `cmp` finds no difference | `test-0000567` and `sync-installed.mjs --check` |
| NFR-003 | Wording | New text passes the pack wording tests | zero failures | `test-0000042-req-010-pack-wording-allowlist.sh` |

## API Summary

None. The change adds no endpoint.

## Data Model Summary

None. The change adds no data.

## Component Interactions

```mermaid
flowchart LR
    A[plan skill] -->|reads| B[test-impact-causes.md]
    C[suites] -->|assert_rule| B
```

## Test impact

The grep for each cause is in the build log. The edited file is `ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` and its copy under `src/ravintio-zero/`.

<!-- rule: piv-template-test-impact-table -->
| Cause | Test | Unit |
|-------|------|------|
| Reference file edit | `test-0000383-req-001-005-test-impact-causes.sh`, `test-0000562-req-001-003-pack-file-edit-cause.sh`, `test-0000563-req-001-output-order-cause.sh`, `test-0000564-req-001-hook-change-cause.sh`, `test-0000565-req-001-path-move-cause.sh`, `test-0000566-req-001-history-move-cause.sh`, `test-0000567-req-001-002-size-cap-frozen-lines.sh`, `test-0000568-req-001-prose-rewrite-cause.sh` | U2 |
| Reference file edit (cont.) | `test-0000569-req-001-pack-content-cause.sh`, `test-0000570-req-001-sibling-copy-line.sh`, `test-0000571-req-001-skill-wide-grep-pin.sh`, `test-0000577-req-001-diff-reader-cause.sh`, `test-0000620-req-001-002-anchor-edit-cause.sh`, `test-0000627-req-001-new-test-source-copy.sh`, `test-0000628-req-001-renumbered-list-cause.sh`, `test-0000741-req-001-003-new-scan-causes.sh`, `helpers/anchor-conversions.txt` | U2 |
| Rule edit (`piv-cause-anchor-edit`) | `test-0000620-req-001-002-anchor-edit-cause.sh` | U2 |
| Rule edit (`piv-cause-reference-edit`) | `test-0000383-req-001-005-test-impact-causes.sh`, `test-0000562-req-001-003-pack-file-edit-cause.sh`, `test-0000567-req-001-002-size-cap-frozen-lines.sh` | U2 |
| Rule edit (`piv-cause-new-test-file`) | `test-0000383-req-001-005-test-impact-causes.sh`, `test-0000562-req-001-003-pack-file-edit-cause.sh`, `test-0000577-req-001-diff-reader-cause.sh`, `test-0000627-req-001-new-test-source-copy.sh` | U2 |
| Rule edit (`piv-cause-diff-reader`) | `test-0000577-req-001-diff-reader-cause.sh` | U2 |
| Rule edit (`piv-cause-fixture-pinned`) | `test-0000383-req-001-005-test-impact-causes.sh`, `test-0000562-req-001-003-pack-file-edit-cause.sh` | U2 |
| Size cap and scan cap | `test-0000383` and `test-0000567` and `test-0000741` hold a cap of 25 | U2 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U2 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, `test-0000314-req-003-suite-keeps-step-logs.sh`, the source copy under `src/ravintio-zero/tests/` | U1 |
| Fixture-pinned line | none found in `ravintio-zero/tests/fixtures/` | U2 |
| Skill-text budget, skill count | none found. No `SKILL.md` edit. | U2 |
| Living doc edit | `docs/decisions-index.md`: grep of `ravintio-zero/tests/` for the file name | U3 |
| Regression copies | none found for the listed suites | U2 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | 013a9065 | U2 |
| `ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | 013a9065 | U2 |
| `src/ravintio-zero/tests/test-0000887-req-001-006-plan-scan-causes.sh` | new | U1 |
| `ravintio-zero/tests/test-0000887-req-001-006-plan-scan-causes.sh` | new | U1 |
| `docs/decisions-index.md` | e5cdda2c | U3 |
| `docs/adr/0405-scan-causes-fold-into-existing-bullets.md` | new | P1 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | the new suite in both test trees | 1 | The suite must fail before the edit | none |
| U2 | U1 | `test-impact-causes.md` in both trees | 2 | The edit turns the suite green | none |
| U3 | U2 | `docs/decisions-index.md` | 3 | The index row follows the final ADR text | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | A sub-label inside a bullet adds no line to the scan. | The cap suites fail. |
| A-002 | The suites named in the new text exist. | A pin cites a missing file. |

## Open Questions

None.
