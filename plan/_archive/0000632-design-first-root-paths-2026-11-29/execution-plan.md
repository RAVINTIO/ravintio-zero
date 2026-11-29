# Execution Plan - P0 writes design.md first with root paths

> Every requirement traces to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000632-design-first-root-paths
**Version:** 0.159.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-design-first-root-paths.md](requirements/req-001-design-first-root-paths.md) | Rule `p0-start-sentinel` says to write `design.md` first and use root paths |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Compatibility | Every base line of the edited files stays as it was | 0 lost lines | `test-0000151-req-011` and `test-0000023-req-002` pass |

## API Summary

None. The feature builds no API.

## Data Model Summary

None. The feature changes skill text only.

## Component Interactions

```mermaid
flowchart LR
    A[orchestrator-p0-start-actions.md] -->|names design first| B[design.md write]
    B -->|before| C[writes outside plan and docs]
    A -->|names root paths| C
```

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U-001 |
| Prose rewrite (rule `p0-start-sentinel`) | `test-0000023-req-002-marker-commit-lifecycle.sh`, `test-0000559-req-001-baseline-first.sh`, `test-0000631-req-001-sentinel-own-call.sh`, `test-0000251-req-001-runners-clear-step-variable.sh`, `test-0000315-req-001-runners-clear-environment.sh` | U-001 |
| Reference file edit | `test-0000151-req-011-orchestrator-references-split.sh`, `test-0000321-req-004-pickup-text.sh`, `test-0000352-req-003-005-skill-rules.sh`, `test-0000557-req-001-safe-suite-wait.sh` | U-001 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, `test-0000042-req-010-pack-wording-allowlist.sh` | U-001 |
| Fixture-pinned line | `ravintio-zero/tests/fixtures/0000151-orchestrator-skill-base.md` holds the base lines. The step adds a sub-bullet and keeps each base line. | U-001 |
| Backlog entry id | none found for 0000588 | U-002 |
| Regression copies | none found in `ravintio-zero/tests/regression/` | U-001 |

## Branch-point reads

Base `origin/initiative/0000613-full-backlog` at 37fd7950, read after `git fetch origin`.

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/skills/ravintio-orchestrator/references/orchestrator-p0-start-actions.md` | 9353c27c | U-001 |
| `ravintio-zero/skills/ravintio-orchestrator/references/orchestrator-p0-start-actions.md` | 9353c27c | U-001 |
| `docs/architecture-overview.md` | 37fd7950 | U-002 |
| `docs/decisions-index.md` | 37fd7950 | U-002 |
| `ravintio-zero/tests/test-0000632-req-001-design-first-root-paths.sh` and its `src/` copy | new | U-001 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-001 | none | `orchestrator-p0-start-actions.md` in both trees, `test-0000632-req-001` in both trees | 1 | One small edit, no second unit to batch with | none |
| U-002 | U-001 | `docs/architecture-overview.md`, `docs/decisions-index.md`, `docs/adr/0359-design-first-and-root-paths.md`, `plan/changelog/` | 2 | The docs describe the finished unit | none |

U-002 is the living docs unit. It has no executable check, so it logs `RED:` and `GREEN:` lines with class `docs`. Each line names the prose check.

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | The `gate-write` hook keeps blocking a write outside `plan/` and `docs/` while no design exists. | The sub-bullet describes a block that no longer happens. |

## Open Questions

None.
