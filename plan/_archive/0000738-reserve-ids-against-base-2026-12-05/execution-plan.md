---
title: "Execution Plan - 0000738-reserve-ids-against-base"
summary: "Two units: the script with its suite, then the rule and living docs."
status: "active"
version: "0.1.0"
---
# Execution Plan - Steps reserve ids against the base counter

**Feature:** 0000738-reserve-ids-against-base
**Version:** 0.190.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-base-counter.md](requirements/req-001-base-counter.md) | Backlog ids start above the base counter |
| [req-002-adr-and-other-repos.md](requirements/req-002-adr-and-other-repos.md) | ADR numbers follow the same rule, and the read changes no git state |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Performance | Bound each git call to `origin` | 30 seconds | The timeout value in the script |
| NFR-002 | Security | Treat the branch name and counter as data | A bad branch name never reaches git | Suite case |

## API Summary

The feature adds no API.

## Data Model Summary

The counters keep their format.

## Component Interactions

```mermaid
flowchart LR
    A[reserve-id.mjs] -->|ls-remote and fetch| B[origin]
    A -->|read and write| C[local counter]
```

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Backlog entry id 0000677, 0000697, 0000710 | none found | U1 |
| New test file | `test-0000738-req-001-002-reserve-above-base.sh` in both trees. Style suite `test-0000164-req-008-no-process-substitution-loops.sh`. | U1 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U1, U2 |
| Output order: new warning line | `test-0000199-req-001-003-reserve-ids-from-counter.sh`, `test-0000247-req-002-commit-id-reservations.sh`, `test-0000352-req-001-reserve-id-refusal.sh`, `test-0000384-req-002-003-templates.sh` | U1 |
| Anchor edit in `roadmap-standards.md` | `test-0000043-req-001-roadmap-drafts.sh`, `test-0000382-req-006-pack-facts-file.sh` | U2 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `ravintio-zero/scripts/reserve-id.mjs` | ba2ce74b | U1 |
| `src/ravintio-zero/scripts/reserve-id.mjs` | c269f565 | U1 |
| `ravintio-zero/tests/test-0000738-req-001-002-reserve-above-base.sh` | new | U1 |
| `src/ravintio-zero/tests/test-0000738-req-001-002-reserve-above-base.sh` | new | U1 |
| `ravintio-zero/standards/roadmap-standards.md` | 6ed19886 | U2 |
| `src/ravintio-zero/standards/roadmap-standards.md` | 6ed19886 | U2 |
| `ravintio-zero/component.yml` | dc8b9c54 | U2 |
| `docs/architecture-overview.md` | 85db5455 | U2 |
| `docs/how-zero-works.md` | dc8b9c54 | U2 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | `src/ravintio-zero/scripts/reserve-id.mjs`, `ravintio-zero/scripts/reserve-id.mjs`, `src/ravintio-zero/tests/test-0000738-req-001-002-reserve-above-base.sh`, `ravintio-zero/tests/test-0000738-req-001-002-reserve-above-base.sh` | 1 | Both requirements change one function in one script | none |
| U2 | U1 | `src/ravintio-zero/standards/roadmap-standards.md`, `ravintio-zero/standards/roadmap-standards.md`, `src/ravintio-zero/component.yml`, `ravintio-zero/component.yml`, `docs/architecture-overview.md`, `docs/how-zero-works.md` | 2 | The living docs describe the behaviour that U1 builds | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | A merged step raises the counter on the initiative branch | The base value stays stale |

## Open Questions

None.
