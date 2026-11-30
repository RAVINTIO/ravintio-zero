# Execution Plan - Activation waits for the first CI check

> Every requirement traces to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000659-activate-waits-for-first-check
**Version:** 0.177.0
**Status:** active

## Active Skills

| Skill | Scope | Purpose |
|-------|-------|---------|
| none | plan | No capability skill applies |

## Functional Requirements Directory

Functional requirements sit at `plan/current/requirements/`, one user story per file.

| File | Requirement |
|------|------------|
| [req-001-wait-for-first-check.md](requirements/req-001-wait-for-first-check.md) | The script polls for a first check before it watches |
| [req-002-block-when-no-check.md](requirements/req-002-block-when-no-check.md) | The script blocks and completes nothing when no check appears |
| [req-003-docs-for-the-wait.md](requirements/req-003-docs-for-the-wait.md) | The roadmap standards describe the wait and the block |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Performance | The wait limit | 120 seconds by default, set by `RAVINTIO_ACTIVATE_CHECK_WAIT` | Test with a fake `gh` and a 2 second limit |

## API Summary

None. The feature adds no endpoint. It adds one `gh pr checks {n} --json name --jq length` call, which the script already allows as a `gh` call.

## Data Model Summary

| Entity | Owner Component | Key Fields | Relationships |
|--------|----------------|------------|--------------|
| none | ravintio-zero | none | none |

## Component Interactions

```mermaid
flowchart LR
    A[initiative-activate.mjs] -->|polls check count| B[gh pr checks]
    A -->|watches after a check shows| B
```

## Test impact

<!-- rule: piv-template-test-impact-table -->
| Cause | Test | Unit |
|-------|------|------|
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U1, U2 |
| New test file | `test-0000164-req-008` style tests, and a copy of each new suite under `src/ravintio-zero/tests/` | U1, U2 |
| Output order | `test-0000399-req-001-activate.sh`, `test-0000619-req-001-activate-named-draft.sh` (fake `gh` lists no check, so each needs a check) | U1 |
| Prose rewrite | `test-0000399-req-003-004-question-rule.sh` (asserts `initiative-activate.mjs` in `coord-activate-command`) | U2 |
| Backlog entry id 0000652 | none found | U1 |
| Fixture-pinned line | none found | U2 |
| Reference file edit | none found | U2 |
| Anchor edit | none found | U2 |

Each listed test has no same-name file in `ravintio-zero/tests/regression/`.

## Branch-point reads

Base branch: `origin/initiative/0000613-full-backlog`.

| File | Commit read | Unit |
|------|-------------|------|
| `ravintio-zero/scripts/initiative-activate.mjs` | 18b372cb | U1 |
| `src/ravintio-zero/scripts/initiative-activate.mjs` | 18b372cb | U1 |
| `ravintio-zero/tests/test-0000399-req-001-activate.sh` | a1d31cee | U1 |
| `src/ravintio-zero/tests/test-0000399-req-001-activate.sh` | a1d31cee | U1 |
| `ravintio-zero/tests/test-0000619-req-001-activate-named-draft.sh` | 18b372cb | U1 |
| `src/ravintio-zero/tests/test-0000619-req-001-activate-named-draft.sh` | 18b372cb | U1 |
| `ravintio-zero/standards/roadmap-standards.md` | ef88c047 | U2 |
| `src/ravintio-zero/standards/roadmap-standards.md` | ef88c047 | U2 |
| `docs/architecture-overview.md` | 6792624b | U3 |
| `docs/decisions-index.md` | 6792624b | U3 |
| `docs/adr/0368-activate-waits-for-first-check.md` | new | U3 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | `ravintio-zero/scripts/initiative-activate.mjs`, `src/ravintio-zero/scripts/initiative-activate.mjs`, new suites `test-0000659-req-001-002-wait-and-block.sh` in both trees, and the two pinned activate suites in both trees | 1 | none | none |
| U2 | none | `ravintio-zero/standards/roadmap-standards.md`, `src/ravintio-zero/standards/roadmap-standards.md`, new suite `test-0000659-req-003-rule-text.sh` in both trees | 1 | none | none |
| U3 | U1, U2 | `docs/architecture-overview.md`, `docs/decisions-index.md`, `docs/adr/0368-activate-waits-for-first-check.md` | 2 | Records the ADR status after the code lands | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | `gh pr checks --json name --jq length` prints a count, or exits non-zero, while no check exists | The wait ends at once and the script acts as it does today |

## Open Questions

None.
