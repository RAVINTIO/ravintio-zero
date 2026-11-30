# Execution Plan - Setup refuses a link at a boot file path

> Every requirement must be traceable to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000638-refuse-boot-file-link
**Version:** 0.172.0
**Status:** active

## Active Skills

| Skill | Scope | Purpose |
|-------|-------|---------|
| ravintio-implement | permanent | TDD loop for the requirement |

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-refuse-boot-file-link.md](requirements/req-001-refuse-boot-file-link.md) | Setup refuses a link at the boot file path |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Security | A link at the boot file path keeps its target bytes | 0 changed bytes | Test compares `cksum` before and after setup |

## API Summary

None. The feature builds no API.

## Data Model Summary

None. The feature adds no data.

## Component Interactions

```mermaid
flowchart LR
    A[setup.sh] -->|link check| B[boot file]
    C[setup.ps1] -->|link check| B
```

## Test impact

<!-- rule: piv-template-test-impact-table -->
| Cause | Test | Unit |
|-------|------|------|
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U-001, U-002 |
| New test file: repo-wide style tests | `test-0000164-req-008` (style), `test-0000042-req-010-pack-wording-allowlist.sh` | U-001, U-002 |
| New test file: source copy | `src/ravintio-zero/tests/` and `ravintio-zero/tests/` must match, `sync-installed.mjs --check` | U-001, U-002 |
| Output order: new setup line | `test-0000551-req-001-002-setup-sh.sh`, `test-0000551-req-001-002-setup-ps1.ps1` (both assert with contains) | U-001, U-002 |
| Skill count, size cap, anchor edit, fixture-pinned line | none found | none |
| Regression copies | none found in `ravintio-zero/tests/regression/` | none |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/setup.sh` | cc111766 | U-001 |
| `src/ravintio-zero/setup.ps1` | cc111766 | U-002 |
| `ravintio-zero/setup.sh` | cc111766 | U-001 |
| `ravintio-zero/setup.ps1` | cc111766 | U-002 |
| `src/ravintio-zero/tests/test-0000638-req-001-boot-file-link-sh.sh` | new | U-001 |
| `src/ravintio-zero/tests/test-0000638-req-001-boot-file-link-ps1.ps1` | new | U-002 |
| `docs/adr/0366-setup-refuses-boot-file-link.md` | new | U-003 |
| `docs/decisions-index.md` | 1b1d22b6 | U-003 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-001 | none | `setup.sh` and its test in both trees | 1 | none | none |
| U-002 | none | `setup.ps1` and its test in both trees | 1 | none | none |
| U-003 | U-001, U-002 | `docs/adr/0366-setup-refuses-boot-file-link.md`, `docs/decisions-index.md` | 2 | The ADR status and index follow the code | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Both boot files sit at the repo root. | A nested boot file behind a linked folder still gets written. |

## Open Questions

None.
