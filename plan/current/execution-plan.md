# Execution Plan - Marker script inserts inside the phase block

> Every requirement traces to a user story or acceptance criterion.

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000630-marker-insert-position
**Version:** 0.168.0
**Status:** active

## Active Skills

| Skill | Scope | Purpose |
|-------|-------|---------|
| None | none | none |

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-marker-inside-phase-block.md](requirements/req-001-marker-inside-phase-block.md) | The script inserts each marker above the divider that precedes `## Summary` |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Security | The script keeps its symlink refusal and its exit 2 refusals | 0 changed refusals | `test-0000575-req-001-marker-script.sh` |

## API Summary

None. The step adds no endpoint.

## Data Model Summary

None. The step adds no data.

## Component Interactions

```mermaid
flowchart LR
    A[build-log-mark.mjs] -->|writes| B[build-log.md]
    C[build-log-check.mjs] -->|reads| B
```

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U-001 |
| Source copy | `src/ravintio-zero/tests/test-0000630-req-001-marker-inside-block.sh` is the second write target of the new suite | U-001 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`. `run-tests.sh` discovers suites by name, so it needs no edit | U-001 |
| Output order | `test-0000575-req-001-marker-script.sh` and `test-0000580-req-002-class-on-markers.sh` read the line position. Both use a log with no divider, so they pass | U-001 |
| Fixture-pinned line | none found | U-001 |
| Anchor edit | none found | U-002 |
| Backlog entry id | none found for 0000593 | U-002 |

`ravintio-zero/tests/regression/` holds no file with the name of any listed test.

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/scripts/build-log-mark.mjs` | 7d1bbe17 | U-001 |
| `ravintio-zero/scripts/build-log-mark.mjs` | 7d1bbe17 | U-001 |
| `src/ravintio-zero/tests/test-0000630-req-001-marker-inside-block.sh` | new | U-001 |
| `ravintio-zero/tests/test-0000630-req-001-marker-inside-block.sh` | new | U-001 |
| `docs/architecture-overview.md` | cceefe7b | U-002 |
| `docs/decisions-index.md` | cceefe7b | U-002 |
| `src/ravintio-zero/component.yml` | cceefe7b | U-002 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-001 | none | `build-log-mark.mjs` and `test-0000630-req-001-marker-inside-block.sh` in both trees | 1 | One small edit, no second unit to batch with | none |
| U-002 | U-001 | `docs/architecture-overview.md`, `docs/decisions-index.md`, `docs/adr/0363-marker-inside-phase-block.md`, `plan/changelog/` | 2 | The docs describe the finished unit | none |

U-002 is the living docs unit. It has no executable check, so it logs `RED:` and `GREEN:` lines with class `docs`. Each line names the prose check.

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | A `---` line sits directly before `## Summary`, with blank lines allowed between | The line lands above `## Summary` as it does now |

## Open Questions

None.
