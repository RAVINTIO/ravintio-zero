---
title: "Execution Plan - 0000735-watcher-relays-every-event"
summary: "Plan for the watcher fix."
---
# Execution Plan - The watcher relays every phase event

**Feature:** 0000735-watcher-relays-every-event
**Version:** 0.190.0
**Status:** active

## Active Skills

| Skill | Scope | Purpose |
|-------|-------|---------|
| none | | |

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-relay-inserted-events.md](requirements/req-001-relay-inserted-events.md) | Print each new event wherever the step writes it |
| [req-002-follow-archived-step-log.md](requirements/req-002-follow-archived-step-log.md) | Keep reading after ship moves a step's log |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Performance | An event prints on the first pass after the write | One poll of 10000 ms | The live suite |
| NFR-002 | Security | The watcher refuses a symlinked path | Every path it reads | The suite |

## API Summary

No API.

## Data Model Summary

No data model.

## Component Interactions

```mermaid
flowchart LR
    A[step session] -->|writes| B[build log]
    C[watcher] -->|reads| B
```

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Skill count | none found | U1 |
| Backlog entry id 0000687 | none found | U1 |
| New test file | `test-0000735-req-001-watcher-events.sh` in both test trees, `test-0000164-req-008`, `test-0000042-req-010-pack-wording-allowlist.sh` | U1 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U3 |
| Pack content | `test-0000042-req-010-pack-wording-allowlist.sh` | U1 |
| Output order | `test-0000205-req-003`, `test-0000241-req-001`, `test-0000354-req-005`, `test-0000379-req-006`, `test-0000388-req-005`, `test-0000450-req-002`, `test-0000499-req-004`, `test-0000622-req-003` | U1, U2 |
| Anchor edit | `test-0000151-req-011-orchestrator-references-split.sh`, `test-0000521-req-001-003-actor-names.sh`, `test-0000205-req-005-living-docs-and-counts.sh`, `test-0000199-req-001-003-reserve-ids-from-counter.sh`, `test-0000252-req-001-guard-widening-rule.sh` | U3 |
| Prose rewrite | none found | U3 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| ravintio-zero/scripts/initiative-watch.mjs | 8af057ae | U1, U2 |
| src/ravintio-zero/scripts/initiative-watch.mjs | 8af057ae | U1, U2 |
| ravintio-zero/tests/test-0000735-req-001-watcher-events.sh | new | U1, U2 |
| src/ravintio-zero/tests/test-0000735-req-001-watcher-events.sh | new | U1, U2 |
| ravintio-zero/standards/roadmap-standards.md | 6ed19886 | U3 |
| src/ravintio-zero/standards/roadmap-standards.md | 6ed19886 | U3 |
| docs/architecture-overview.md | 85db5455 | U3 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | both watcher copies, both suite copies | 1 | The other units describe or extend its code | none |
| U2 | U1 | both watcher copies, both suite copies | 2 | Same files as U1 | none |
| U3 | U1, U2 | both roadmap standards copies, docs/architecture-overview.md, docs/decisions-index.md | 3 | Living docs unit that describes the final code | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | A new event differs in text or adds one more copy | A line removed and written again unchanged prints once |

## Open Questions

| ID | Question | Blocking |
|----|----------|----------|
| none | | |
