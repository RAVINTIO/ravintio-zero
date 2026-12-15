# Execution Plan - Archived chart paths and activation

**Feature:** 0000899-archived-chart-paths-and-activation
**Version:** 0.227.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001](requirements/req-001-chart-link-check.md) | Block links to the active chart |
| [req-002](requirements/req-002-retro-check-archive.md) | Retrospective check reads the archive |
| [req-003](requirements/req-003-activation-archives-logs.md) | Activation moves old step logs |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Security | New file moves and reads refuse symlinks | 0 symlinks followed | REQ-003 suite |

## Test impact

Free lines under the cap: not needed, because no unit edits a `SKILL.md`.

| Cause | Test | Unit |
|-------|------|------|
| Workflow step edit | `test-0000319-req-002-ci-jobs.sh`, `test-0000397-req-003-ci-uses-source.sh`, and the other `ravintio.yml` suites | U1 |
| Standards edit | `test-0000043-req-011-chart-time-schema-approval.sh`, which the unit leaves passing | U2 |
| Script behaviour | `test-0000657-req-002-retro-check.sh` | U2 |
| Script behaviour | `test-0000399-req-001-activate.sh`, `test-0000619-req-001-activate-named-draft.sh`, `test-0000659-req-001-002-wait-and-block.sh` | U3 |
| New test file | `test-0000164-req-008`, `test-0000314-req-003-suite-keeps-step-logs.sh` | U1, U2, U3 |
| Backlog entry id | none found | none |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| src/ravintio-zero/scripts/chart-link-check.mjs | new | U1 |
| src/ravintio-zero/hooks/ravintio.yml | 85db5455 | U1 |
| .github/workflows/ravintio.yml | e46f215e | U1 |
| src/ravintio-zero/standards/database-standards.md | c269f565 | U1 |
| src/ravintio-zero/scripts/initiative-retro-check.mjs | 8db9984e | U2 |
| src/ravintio-zero/standards/roadmap-standards.md | 5c7f9186 | U2 |
| src/ravintio-zero/scripts/initiative-activate.mjs | 2a22df80 | U3 |
| docs/architecture-overview.md | 5c7f9186 | U4 |
| docs/decisions-index.md | 4861ea3d | U4 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | chart-link-check.mjs, both workflow files, database-standards.md, one suite | 1 | runs inline, too small for a subagent | none |
| U2 | U1 | initiative-retro-check.mjs, roadmap-standards.md, one suite | 2 | runs inline, too small for a subagent | none |
| U3 | U2 | initiative-activate.mjs, one suite | 3 | runs inline, too small for a subagent | none |
| U4 | U3 | docs/architecture-overview.md, docs/decisions-index.md | 4 | living docs follow the code | none |

Each pack file unit writes `src/ravintio-zero/` and mirrors it to `ravintio-zero/`.

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Component docs never need to name the active chart | A PR fails and needs new wording |

## Open Questions

None.
