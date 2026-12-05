---
title: "Execution Plan - The late-reply test waits on a marker"
summary: "Plan for the ordered late reply case and its docs sentence."
status: "active"
version: "0.1.0"
---
# Execution Plan - The late-reply test waits on a marker

**Feature:** 0000745-late-reply-test-marker
**Version:** 0.199.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-ordered-late-reply.md](requirements/req-001-ordered-late-reply.md) | The late reply arrives after the first hook read |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Reliability | The suite is stable under load. | 20 passes in 20 runs | A loop with parallel load |
| NFR-002 | Security | No guard widens. | 0 changed files under `hooks/` | `git diff --stat` against the base |

## API Summary

None.

## Data Model Summary

None.

## Component Interactions

```mermaid
flowchart LR
    A[suite] -->|require| B[preload]
    B -->|wraps readFileSync| C[reply prefix hook]
    B -->|append after first read| D[transcript]
    B -->|one line per read| E[marker file]
```

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | late-reply-case |
| Backlog entry id | none found | late-reply-case |
| Regression copies | none found | late-reply-case |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/tests/test-0000320-req-004-final-reply-prefix.sh` | c269f565 | late-reply-case |
| `ravintio-zero/tests/test-0000320-req-004-final-reply-prefix.sh` | 9ab9500b | late-reply-case |
| `docs/architecture-overview.md` | 9f183989 | living-docs |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| late-reply-case | none | the suite in both test trees | 1 | one suite, mirrored in two trees | none |
| living-docs | late-reply-case | `docs/architecture-overview.md` | 2 | it describes the finished case | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | The hook reads the transcript with `readFileSync` from `node:fs`. | No marker appears and the case fails. |

## Open Questions

None.
