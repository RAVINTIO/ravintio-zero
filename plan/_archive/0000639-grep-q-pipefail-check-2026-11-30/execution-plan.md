# Execution Plan - Style test for grep -q under pipefail

> Every requirement must be traceable to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000639-grep-q-pipefail-check
**Version:** 0.182.0
**Status:** active

## Active Skills

| Skill | Scope | Purpose |
|-------|-------|---------|
| ravintio-implement | permanent | TDD loop for each requirement |

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-style-test.md](requirements/req-001-style-test.md) | A style test fails on `| grep -q` in a suite that sets `pipefail` |
| [req-002-convert-hits.md](requirements/req-002-convert-hits.md) | The change converts each existing hit or lists it as reviewed |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Performance | The style test runs fast | Under 5 seconds | One timed solo run |

## API Summary

None. The feature builds no API.

## Data Model Summary

None. The feature adds no data.

## Component Interactions

```mermaid
flowchart LR
    A[style test] -->|scans| B[test suites under tests/]
    A -->|reads| C[reviewed exceptions in the test]
```

## Test impact

<!-- rule: piv-template-test-impact-table -->
| Cause | Test | Unit |
|-------|------|------|
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U-001, U-002 |
| New test file: repo-wide style tests | `test-0000164-req-008-no-process-subst-loops.sh` (style), `test-0000042-req-010-pack-wording-allowlist.sh` | U-001 |
| New test file: source copy | `src/ravintio-zero/tests/` and `ravintio-zero/tests/` must match, `sync-installed.mjs --check` | U-001, U-002 |
| Edit to 61 existing suites and 3 regression copies | The edited suites are their own tests. The style test in U-001 scans them. | U-002 |
| Regression copies | `ravintio-zero/tests/regression/test-0000017-req-001-regression-promotion.sh`, `test-0000017-req-002-ratchet-approve.sh`, and `test-0000019-req-002-component-yml-matcher.sh` hold their own hits and differ from the top-level suites | U-002 |
| Backlog entry id | `0000597` is pulled in and its folder deleted, so a test that reads the backlog index sees the change. Run `backlog-index.mjs --check`. | U-002 |
| Skill count, size cap, anchor edit, fixture-pinned line, output order | none found | none |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/tests/test-0000639-req-001-grep-q-pipefail-style.sh` | new | U-001 |
| `ravintio-zero/tests/test-0000639-req-001-grep-q-pipefail-style.sh` | new | U-001 |
| `src/ravintio-zero/tests/` (64 files with hits) | 41ebe298 | U-002 |
| `ravintio-zero/tests/` (64 files with hits) | 41ebe298 | U-002 |
| `docs/adr/0371-grep-q-pipefail-style-test.md` | new | U-003 |
| `docs/decisions-index.md` | 41ebe298 | U-003 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-001 | none | the style test in both trees | 1 | The test names each hit that U-002 converts, so nothing runs beside it | none |
| U-002 | U-001 | the converted suites in both trees, and the exceptions list in the style test | 2 | The style test names each hit that U-002 converts | none |
| U-003 | U-002 | `docs/adr/0371-grep-q-pipefail-style-test.md`, `docs/decisions-index.md` | 3 | The ADR status and the index follow the code | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Dropping `q` and sending output to `/dev/null` keeps each assertion's result. | A converted suite changes result, and the solo run shows it. |
| A-002 | Each hit has `grep` options of `q` with `F`, `E`, `i`, `x`, or `--`. | The script skips the line and the style test lists it. |

## Open Questions

None.
