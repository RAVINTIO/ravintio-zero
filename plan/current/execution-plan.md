# Execution Plan - Verify the Codex setup with a real run

**Feature:** 0000752-codex-real-run
**Version:** 0.208.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-verification-record.md](requirements/req-001-verification-record.md) | A record marks the four Codex criteria as not verified and states the trial evidence |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Cost | The step makes no model call | 0 calls | the build log |
| NFR-002 | Security | No file in the commit holds a credential or a sign-in copy | 0 files | `git diff` of the step |

## API Summary

None. The feature adds no endpoint.

## Data Model Summary

None.

## Component Interactions

None. The step writes records only.

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Prose rewrite or test docs edit | `test-0000204-req-003-living-docs.sh`, `test-0000205-req-005-living-docs-and-counts.sh`, `test-0000643-req-006-docs.sh` | unit-2 |
| Prose rewrite or test docs edit | `test-0000640-codex-e2e-script.sh` | unit-2 |
| Backlog entry id | none found | unit-1 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `plan/current/codex-criteria-record.md` | new | unit-1 |
| `docs/architecture-overview.md` | e200633a | unit-2 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| unit-1 | none | `plan/current/codex-criteria-record.md` | 1 | The docs sentence in unit-2 cites the record | none |
| unit-2 | unit-1 | `docs/architecture-overview.md` | 2 | It depends on unit-1 | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | The trial evidence in the build log is accurate | The record overstates what the trial showed |

## Open Questions

None.
