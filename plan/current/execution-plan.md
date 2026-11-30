# Execution Plan - Ship writes a retrospective in every step

> Every requirement traces to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000657-retrospective-in-every-step
**Version:** 0.176.0
**Status:** active

## Active Skills

| Skill | Scope | Purpose |
|-------|-------|---------|
| none | plan | No capability skill applies |

## Functional Requirements Directory

Functional requirements sit at `plan/current/requirements/`, one user story per file.

| File | Requirement |
|------|------------|
| [req-001-ship-writes-step-retrospective.md](requirements/req-001-ship-writes-step-retrospective.md) | Ship writes a retrospective in each initiative step |
| [req-002-delivery-retro-check.md](requirements/req-002-delivery-retro-check.md) | `initiative-retro-check.mjs` lists each step with no record |
| [req-003-ready-read-back.md](requirements/req-003-ready-read-back.md) | `initiative-ready.mjs --pr` reads `ready` back before it prints `Ready:` |
| [req-004-ready-last-action-text.md](requirements/req-004-ready-last-action-text.md) | Ship and I-D Advance say `ready` is the last action |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Performance | The check script finishes on a large record folder | Under 1 second for 100 records | Timed test run |

## API Summary

None. The feature adds no endpoint.

## Data Model Summary

| Entity | Owner Component | Key Fields | Relationships |
|--------|----------------|------------|--------------|
| Retrospective record | ravintio-zero | File name starts with the feature id | One per step |
| Ready file | ravintio-zero | PR number, mode 600 | One per step control folder |

## Component Interactions

```mermaid
flowchart LR
    A[initiative.md step table] -->|feature ids| B[initiative-retro-check.mjs]
    C[plan/retrospectives/] -->|file names| B
    D[initiative-ready.mjs --pr] -->|writes, reads back| E[ready file]
```

## Test impact

<!-- rule: piv-template-test-impact-table -->
| Cause | Test | Unit |
|-------|------|------|
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U1, U2, U3 |
| New test file | `test-0000164-req-008` style tests, and a copy of each new suite under `src/ravintio-zero/tests/` | U1, U2, U3 |
| Output order | `test-0000442-req-001-ready-helper.sh` (AC-1 reads the `Ready: PR #42` line) | U2 |
| Pack content | `test-0000042-req-010-pack-wording-allowlist.sh` for the new script and its text | U1 |
| Rule `rm-ship-retro` text | `test-0000204-req-002-hooks-and-reads.sh` (lines 15 and 34 pin `never block`) | U3 |
| Rule `rm-ship-initiative-ready` text | `test-0000452-req-002-ready-needs-green.sh` (pins `only after every check`) | U3 |
| `Retrospective: none` text | none found | U3 |
| `initiative-ready.mjs` behaviour | `test-0000442-req-001-ready-helper.sh` | U2 |
| Roadmap standards text, `rm-advance-ready-line` | `test-0000043-req-005-roadmap-advance.sh` (pins `I-D Advance: Ready: PR #{n}`) | U3 |
| Roadmap standards text, I-E Delivery | `test-0000353-req-005-006-delivery-and-ship.sh`, `test-0000319-req-003-delivery-check.sh` (pin other delivery rules, not the retrospective line) | U3 |
| Fixture-pinned line | none found | U3 |
| Skill-text budget | none found | U3 |

Each listed test has no same-name file in `ravintio-zero/tests/regression/`.

Planned pin updates, each logged as `Pin update:`:

- `test-0000204-req-002-hooks-and-reads.sh` line 34 stops pinning `never block`. It pins the new ship rule text.
- `test-0000452-req-002-ready-needs-green.sh` keeps `only after every check`. U3 keeps that phrase in the rule.
- U3 keeps `I-D Advance: Ready: PR #{n}` in the roadmap standards, so the 0000043 pin holds.

## Living docs

U4 checked `docs/architecture-overview.md` by grep. Its Advance, Driver, and support skills paragraphs name the ready file and the retrospective, so U4 updates them. `docs/decisions-index.md` takes one ADR row.

## Branch-point reads

Base branch: `origin/initiative/0000613-full-backlog`.

| File | Commit read | Unit |
|------|-------------|------|
| `ravintio-zero/scripts/initiative-ready.mjs` | 15dcac0f | U2 |
| `src/ravintio-zero/scripts/initiative-ready.mjs` | 15dcac0f | U2 |
| `ravintio-zero/scripts/initiative-retro-check.mjs` | new | U1 |
| `src/ravintio-zero/scripts/initiative-retro-check.mjs` | new | U1 |
| `ravintio-zero/component.yml` | 6792624b | U1 |
| `src/ravintio-zero/component.yml` | 6792624b | U1 |
| `ravintio-zero/skills/ravintio-ship/SKILL.md` | b93f7ca6 | U3 |
| `src/ravintio-zero/skills/ravintio-ship/SKILL.md` | b93f7ca6 | U3 |
| `ravintio-zero/standards/roadmap-standards.md` | ef88c047 | U3 |
| `src/ravintio-zero/standards/roadmap-standards.md` | ef88c047 | U3 |
| `ravintio-zero/tests/test-0000204-req-002-hooks-and-reads.sh` | bba6bd0f | U3 |
| `ravintio-zero/tests/test-0000452-req-002-ready-needs-green.sh` | bba6bd0f | U3 |
| `docs/architecture-overview.md` | 6792624b | U4 |
| `docs/decisions-index.md` | 6792624b | U4 |
| `docs/adr/0367-retrospective-check-and-ready-read-back.md` | new | U4 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | `ravintio-zero/scripts/initiative-retro-check.mjs`, `src/ravintio-zero/scripts/initiative-retro-check.mjs`, both `component.yml` files, new suite `test-0000657-req-002-retro-check.sh` in both trees | 1 | none | none |
| U2 | none | `ravintio-zero/scripts/initiative-ready.mjs`, `src/ravintio-zero/scripts/initiative-ready.mjs`, new suite `test-0000657-req-003-ready-read-back.sh` in both trees | 1 | none | none |
| U3 | U1, U2 | `skills/ravintio-ship/SKILL.md`, `standards/roadmap-standards.md`, and the two pinned suites, in both trees, new suites `test-0000657-req-001-ship-retro.sh` and `test-0000657-req-004-ready-text.sh` in both trees | 2 | Both requirements edit the same ship skill and standards files | none |
| U4 | U1, U2, U3 | `docs/architecture-overview.md`, `docs/decisions-index.md`, `docs/adr/0367-retrospective-check-and-ready-read-back.md` | 3 | Records the ADR status after the code lands | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Ship commits the record, so the check reads it from the step branch | Delivery reports a false gap |
| A-002 | The run-mode record name starts with the feature id | The check misses records |

## Open Questions

None.
