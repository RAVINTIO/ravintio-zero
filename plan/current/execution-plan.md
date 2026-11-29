# Execution Plan - ID collisions accept seven-digit ADR ids

> Every requirement traces to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000623-seven-digit-adr-collisions
**Version:** 0.167.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-seven-digit-adr-collisions.md](requirements/req-001-seven-digit-adr-collisions.md) | The module finds and renumbers ADRs of four to seven digits and keeps the width |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Compatibility | Every four-digit case keeps its result | 0 changed results | `test-0000485-req-001-id-collisions.sh` passes |
| NFR-002 | Security | The module builds no shell command from file text | 0 shell calls | Every git call keeps an argument array |

## API Summary

None. The feature builds no API.

## Data Model Summary

None. The feature changes a script and its text.

## Component Interactions

```mermaid
flowchart LR
    A[merge-queue.mjs] -->|calls| B[id-collisions.mjs]
    B -->|reads counter| C[docs/adr/.next-id]
```

## Decisions

No ADR. The change widens one pattern and keeps the module's design, so none of the ADR criteria hold. ADR-0312 still describes the module.

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Edit of `id-collisions.mjs` | `test-0000485-req-001-id-collisions.sh` and `test-0000464-req-001-002-queue-branches.sh`, each in both test trees | U-001 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, `test-0000042-req-010-pack-wording-allowlist.sh`, and the same new test under `src/ravintio-zero/tests/` | U-001 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U-001, U-002 |
| Prose rewrite (`roadmap-standards.md`) | none found | U-002 |
| Fixture-pinned line | none found | U-001, U-002 |
| Regression copies | none found for `test-0000485` in `ravintio-zero/tests/regression/` | U-001 |
| Backlog entry id | none found for 0000600 | U-001 |

## Branch-point reads

Base `origin/initiative/0000613-full-backlog`, read after `git fetch origin`.

| File | Commit read | Unit |
|------|-------------|------|
| `ravintio-zero/scripts/id-collisions.mjs` and its `src/` copy | 46ae426b | U-001 |
| `ravintio-zero/tests/test-0000485-req-001-id-collisions.sh` and its `src/` copy | 46ae426b | U-001 |
| `ravintio-zero/tests/test-0000630-req-001-seven-digit-adr.sh` and its `src/` copy | new | U-001 |
| `ravintio-zero/standards/roadmap-standards.md` and its `src/` copy | cceefe7b | U-002 |
| `docs/architecture-overview.md`, `docs/decisions-index.md` | cceefe7b | U-002 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-001 | none | `id-collisions.mjs` and `test-0000630-req-001-seven-digit-adr.sh` in both trees | 1 | One script change with its test, no second unit to batch with | none |
| U-002 | U-001 | `roadmap-standards.md` in both trees, `docs/architecture-overview.md`, `docs/decisions-index.md`, `plan/changelog/` | 2 | The docs describe the finished unit | none |

U-002 is the living docs unit. It has no executable check, so it logs `RED:` and `GREEN:` lines with class `docs`. Each line names the prose check.

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | The new test file name `test-0000630-req-001-seven-digit-adr.sh` is free. | The step picks the next free name. |

## Open Questions

None.
