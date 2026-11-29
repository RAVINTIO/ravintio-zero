# Execution Plan - Clean-clone suites set up what they need

> Every requirement traces to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000625-clean-clone-suite-gaps
**Version:** 0.163.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-hooks-path-skip.md](requirements/req-001-hooks-path-skip.md) | The hooks path suite skips its check with a named reason when the clone sets none |
| [req-002-merge-guard-pin.md](requirements/req-002-merge-guard-pin.md) | The merge-guard pin suite diffs against a base ref only on request |
| [req-003-repo-root.md](requirements/req-003-repo-root.md) | The report format suite builds the repo root from its own path |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Compatibility | Every assertion that the three suites keep still runs | 0 assertions removed except the stale AC-3 diff | Diff review at P3 |
| NFR-002 | Isolation | The new tests write nothing into the repo | 0 files added to `git status` after a run | `git status --short` after the suites |

## API Summary

None. The feature builds no API.

## Data Model Summary

None. The feature changes tests only.

## Component Interactions

```mermaid
flowchart LR
    A[clean-clone-test.mjs] -->|runs| B[three suites]
    B -->|exit code| C[baseline-failures.mjs check]
```

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U-001, U-002, U-003 |
| Prose rewrite (names of the three suites) | `test-0000042-req-009-pack-identifiers.sh` names `test-0000037-req-004-remove-old-folder.sh`. `helpers/anchor-conversions.txt` names `test-0000450-req-004-report-format.sh`. | U-001, U-003 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, `test-0000042-req-010-pack-wording-allowlist.sh`, and the `src/ravintio-zero/tests/` copy of each new file | U-001, U-002, U-003 |
| Path move (repo root by depth) | 24 suites use `$ZERO_DIR/../..` or `$SCRIPT_DIR/../..`. Only `test-0000450-req-004-report-format.sh` is in scope. | U-003 |
| Fixture-pinned line | none found in `ravintio-zero/tests/fixtures/` | U-001, U-002, U-003 |
| Backlog entry id | none found for 0000585 | U-004 |
| Regression copies | none found for the three suites in `ravintio-zero/tests/regression/` | U-001, U-002, U-003 |
| Hook pin | `test-0000160-req-002-runtime-names.sh` checks that setup writes `core.hooksPath`. This step leaves it as it is. | U-001 |

## Branch-point reads

Base `origin/initiative/0000613-full-backlog` at 40d3862e, read after `git fetch origin`.

| File | Commit read | Unit |
|------|-------------|------|
| `ravintio-zero/tests/test-0000037-req-004-remove-old-folder.sh` and its `src/` copy | c269f565 | U-001 |
| `ravintio-zero/tests/test-0000318-req-004-merge-guard-pinned.sh` and its `src/` copy | b3f9e10f | U-002 |
| `ravintio-zero/tests/test-0000450-req-004-report-format.sh` and its `src/` copy | bba6bd0f | U-003 |
| `docs/architecture-overview.md` | 40d3862e | U-004 |
| `ravintio-zero/tests/test-0000625-req-001-hooks-path-skip.sh` and its `src/` copy | new | U-001 |
| `ravintio-zero/tests/test-0000625-req-002-merge-guard-pin.sh` and its `src/` copy | new | U-002 |
| `ravintio-zero/tests/test-0000625-req-003-repo-root.sh` and its `src/` copy | new | U-003 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-001 | none | `ravintio-zero/tests/test-0000037-req-004-remove-old-folder.sh`, `src/ravintio-zero/tests/test-0000037-req-004-remove-old-folder.sh`, `ravintio-zero/tests/test-0000625-req-001-hooks-path-skip.sh`, `src/ravintio-zero/tests/test-0000625-req-001-hooks-path-skip.sh` | 1 | none | none |
| U-002 | none | `ravintio-zero/tests/test-0000318-req-004-merge-guard-pinned.sh`, `src/ravintio-zero/tests/test-0000318-req-004-merge-guard-pinned.sh`, `ravintio-zero/tests/test-0000625-req-002-merge-guard-pin.sh`, `src/ravintio-zero/tests/test-0000625-req-002-merge-guard-pin.sh` | 1 | none | none |
| U-003 | none | `ravintio-zero/tests/test-0000450-req-004-report-format.sh`, `src/ravintio-zero/tests/test-0000450-req-004-report-format.sh`, `ravintio-zero/tests/test-0000625-req-003-repo-root.sh`, `src/ravintio-zero/tests/test-0000625-req-003-repo-root.sh` | 1 | none | none |
| U-004 | U-001, U-002, U-003 | `docs/architecture-overview.md`, `plan/changelog/` | 2 | The docs describe the finished units | none |

U-004 is the living docs unit. It has no executable check, so it logs `RED:` and `GREEN:` lines with class `docs`. Each line names the prose check.

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | A test can run `git init` and `git clone` under `mktemp -d`. | The tests skip with a named reason and the step reports the gap. |
| A-002 | Both test trees stay identical. | A mirror check fails and the step syncs the trees. |

## Open Questions

None.
