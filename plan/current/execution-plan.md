# Execution Plan - How Zero works process reference

**Feature:** 0000646-how-zero-works
**Version:** 0.189.0 planned
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-process-reference-doc.md](requirements/req-001-process-reference-doc.md) | The reference doc |
| [req-002-doc-manifest.md](requirements/req-002-doc-manifest.md) | Its manifest and triggers |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Maintainability | The doc stays short | The manifest limit of 800 words | `docs-check.mjs check` |

## API Summary

The feature has no API.

## Data Model Summary

The feature owns no data.

## Component Interactions

```mermaid
flowchart LR
    A[Flow sources] -->|update_when| B[docs-check.mjs]
    B -->|checks| C[docs/how-zero-works.md]
```

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Backlog entry id 0000647 | none found | docs |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh` | test |
| New test file, source copy | `src/ravintio-zero/tests/test-0000646-req-001-how-zero-works.sh` | test |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | test |
| Pack content | `test-0000042-req-010-pack-wording-allowlist.sh`, `regression/test-0000042-req-010-pack-wording-allowlist.sh` | test |
| New doc under `docs/` | `test-0000644-req-007-existing-docs-pass.sh` | docs |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/tests/test-0000646-req-001-how-zero-works.sh` | new | test |
| `ravintio-zero/tests/test-0000646-req-001-how-zero-works.sh` | new | test |
| `docs/how-zero-works.md` | new | docs |
| `docs/manifest/how-zero-works.md.yml` | new | docs |
| `docs/manifest/README.md` | 88f199c1 | docs |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| test | none | `src/ravintio-zero/tests/test-0000646-req-001-how-zero-works.sh`, `ravintio-zero/tests/test-0000646-req-001-how-zero-works.sh` | 1 | The test must fail before the doc exists | none |
| docs | test | `docs/how-zero-works.md`, `docs/manifest/how-zero-works.md.yml`, `docs/manifest/README.md` | 2 | The doc turns the test green | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Globs over whole skill folders match the wording of entry 0000647 | More forced doc edits |

## Open Questions

None.
