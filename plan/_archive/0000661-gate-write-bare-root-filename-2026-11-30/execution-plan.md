---
title: "Execution Plan - gate-write accepts a bare root filename"
summary: "Plan for the two gate-write changes, their tests, and the doc updates."
status: "active"
version: "0.1.0"
---
# Execution Plan - gate-write accepts a bare root filename

**Feature:** 0000661-gate-write-bare-root-filename
**Version:** 0.182.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-bare-root-filename.md](requirements/req-001-bare-root-filename.md) | A bare design entry names a root file |
| [req-002-path-after-cd.md](requirements/req-002-path-after-cd.md) | A write target resolves after a `cd` |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Security | The hook allows only paths the design lists. | 0 allowed writes to an unlisted root file or subfolder file | Tests for AC-2 and AC-3 of REQ-001 |
| NFR-002 | Reliability | The hook exits 0 on an unexpected error. | 0 blocked calls from a parse error | Existing hook tests stay green |

## API Summary

None. The hook reads JSON on stdin and exits 0 or 2.

## Data Model Summary

None.

## Component Interactions

```mermaid
flowchart LR
    A[Claude Code] -->|PreToolUse JSON| B[gate-write.mjs]
    B -->|reads| C[design.md]
```

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U-001 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, `run-tests.sh` exclusion list for each `.mjs`, and `src/ravintio-zero/tests/` copies | U-001 |
| Hook change | `test-0000164-req-002-gate-write-documented-scope.mjs`, `test-0000164-req-006-gate-write-symlink-cases.mjs`, `test-0000393-req-001-gate-write-shell.mjs`, and `test-gate-write-windows.mjs` | U-002 |
| Prose rewrite | `test-0000245-req-001-hook-enforcement-reference.sh` and `test-0000164-req-007-gate-write-doc-correction.sh` | U-003 |
| Anchor edit | none found | U-003 |
| Fixture-pinned line | none found | U-003 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `ravintio-zero/hooks/enforcement/gate-write.mjs` | `77a43b25` (local) | U-001 |
| `src/ravintio-zero/hooks/enforcement/gate-write.mjs` | `c269f565` (local) | U-001 |
| `ravintio-zero/tests/run-tests.sh` | `local` | U-001 |
| `ravintio-zero/standards/hook-enforcement.md` | `local` | U-003 |
| `ravintio-zero/tests/test-0000661-req-001-gate-write-bare-root-file.mjs` | new | U-001 |
| `ravintio-zero/tests/test-0000661-req-002-gate-write-path-after-cd.mjs` | new | U-002 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-001 | none | `ravintio-zero/hooks/enforcement/gate-write.mjs`, `src/ravintio-zero/hooks/enforcement/gate-write.mjs`, `ravintio-zero/tests/test-0000661-req-001-gate-write-bare-root-file.mjs`, `ravintio-zero/tests/test-0000661-req-001-gate-write-bare-root-file.sh`, `src/ravintio-zero/tests/test-0000661-req-001-gate-write-bare-root-file.mjs`, `src/ravintio-zero/tests/test-0000661-req-001-gate-write-bare-root-file.sh`, `ravintio-zero/tests/run-tests.sh`, `src/ravintio-zero/tests/run-tests.sh` | 1 | Edits the hook file that U-002 also edits | file:gate-write.mjs |
| U-002 | U-001 | `ravintio-zero/hooks/enforcement/gate-write.mjs`, `src/ravintio-zero/hooks/enforcement/gate-write.mjs`, `ravintio-zero/tests/test-0000661-req-002-gate-write-path-after-cd.mjs`, `ravintio-zero/tests/test-0000661-req-002-gate-write-path-after-cd.sh`, `src/ravintio-zero/tests/test-0000661-req-002-gate-write-path-after-cd.mjs`, `src/ravintio-zero/tests/test-0000661-req-002-gate-write-path-after-cd.sh`, `ravintio-zero/tests/run-tests.sh`, `src/ravintio-zero/tests/run-tests.sh` | 2 | Edits the hook file that U-001 edits | file:gate-write.mjs |
| U-003 | U-002 | `ravintio-zero/standards/hook-enforcement.md`, `src/ravintio-zero/standards/hook-enforcement.md`, `docs/architecture-overview.md` | 3 | Describes the final hook behaviour | none |

Unit names: U-001 is REQ-001 (bare root file). U-002 is REQ-002 (path after cd). U-003 is the living docs unit.

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | A `cd` with a plain word argument sets the folder for later commands. | A target resolves to the wrong folder. |

## Open Questions

None.
