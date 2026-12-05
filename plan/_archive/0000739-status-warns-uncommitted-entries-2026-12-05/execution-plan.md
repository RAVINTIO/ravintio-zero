---
title: "Execution Plan - 0000739-status-warns-uncommitted-entries"
summary: "Three units: the status warning, the renumber helper, then the rule and living docs."
status: "active"
version: "0.1.0"
---
# Execution Plan - The status script warns about uncommitted entries

**Feature:** 0000739-status-warns-uncommitted-entries
**Version:** 0.195.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-status-warning.md](requirements/req-001-status-warning.md) | The status script warns about each untracked backlog folder |
| [req-002-renumber-helper.md](requirements/req-002-renumber-helper.md) | A helper renumbers the entries that clash |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Performance | Keep the status view fast | Under 2 seconds for 60 steps | The timing case in `test-0000450-req-001-status-script.sh` |
| NFR-002 | Security | Treat names and file text as data | No name reaches a shell | Suite cases |

## API Summary

The feature adds no API.

## Data Model Summary

Backlog entries and the counter keep their format.

## Component Interactions

```mermaid
flowchart LR
    A[initiative-status.mjs] -->|import| B[backlog-uncommitted.mjs]
    B -->|local refs| C[git]
    B -->|apply| D[reserve-id.mjs]
```

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Backlog entry id 0000732 | none found | U1 |
| New test file | `test-0000739-req-001-002-uncommitted-entries.sh` in both trees. Style suite `test-0000164-req-008-no-process-substitution-loops.sh`. | U1, U2 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U1, U2, U3 |
| Output order: new warning lines | `test-0000450-req-001-status-script.sh`, `test-0000450-req-004-report-format.sh`, `test-0000625-req-003-repo-root.sh`, `test-0000581-req-001-004-cleanup-script.sh`, `test-0000641-req-001-002-readers.sh`, `test-0000641-req-003-006-server.sh` | U1 |
| Pack content: new script | `test-0000042-req-010-pack-wording-allowlist.sh` | U1 |
| Anchor edit in `roadmap-standards.md` | `test-0000043-req-008-roadmap-delivery.sh`, `test-0000151-req-011-orchestrator-references-split.sh`, `test-0000199-req-001-003-reserve-ids-from-counter.sh`, `test-0000205-req-005-living-docs-and-counts.sh`, `test-0000318-req-001-002-coordinator-prs.sh`, `test-0000319-req-003-delivery-check.sh`, `test-0000353-req-005-006-delivery-and-ship.sh`, `test-0000521-req-001-003-actor-names.sh`, `test-0000536-req-001-003-pending-migrations.sh`, `test-0000581-req-005-delivery-text.sh` | U3 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `ravintio-zero/scripts/initiative-status.mjs` | 6ed19886 | U1 |
| `src/ravintio-zero/scripts/initiative-status.mjs` | 6ed19886 | U1 |
| `ravintio-zero/scripts/backlog-uncommitted.mjs` | new | U1, U2 |
| `src/ravintio-zero/scripts/backlog-uncommitted.mjs` | new | U1, U2 |
| `ravintio-zero/tests/test-0000739-req-001-002-uncommitted-entries.sh` | new | U1, U2 |
| `src/ravintio-zero/tests/test-0000739-req-001-002-uncommitted-entries.sh` | new | U1, U2 |
| `ravintio-zero/standards/roadmap-standards.md` | 63e76d1c | U3 |
| `src/ravintio-zero/standards/roadmap-standards.md` | 63e76d1c | U3 |
| `ravintio-zero/component.yml` | 09b69a00 | U3 |
| `src/ravintio-zero/component.yml` | 09b69a00 | U3 |
| `docs/architecture-overview.md` | 09b69a00 | U3 |
| `docs/how-zero-works.md` | 09b69a00 | U3 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | `src/ravintio-zero/scripts/backlog-uncommitted.mjs`, `ravintio-zero/scripts/backlog-uncommitted.mjs`, `src/ravintio-zero/scripts/initiative-status.mjs`, `ravintio-zero/scripts/initiative-status.mjs`, `src/ravintio-zero/tests/test-0000739-req-001-002-uncommitted-entries.sh`, `ravintio-zero/tests/test-0000739-req-001-002-uncommitted-entries.sh` | 1 | It builds the detection that U2 uses | none |
| U2 | U1 | `src/ravintio-zero/scripts/backlog-uncommitted.mjs`, `ravintio-zero/scripts/backlog-uncommitted.mjs`, `src/ravintio-zero/tests/test-0000739-req-001-002-uncommitted-entries.sh`, `ravintio-zero/tests/test-0000739-req-001-002-uncommitted-entries.sh` | 2 | It edits the script and suite that U1 creates | none |
| U3 | U2 | `src/ravintio-zero/standards/roadmap-standards.md`, `ravintio-zero/standards/roadmap-standards.md`, `src/ravintio-zero/component.yml`, `ravintio-zero/component.yml`, `docs/architecture-overview.md`, `docs/how-zero-works.md` | 3 | The living docs describe the behaviour that U1 and U2 build | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | A reference to a renumbered id inside an untracked entry means the untracked sibling | The reference moves to the wrong entry |

## Open Questions

None.
