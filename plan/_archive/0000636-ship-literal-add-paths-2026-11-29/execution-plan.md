# Execution Plan - Ship archive writes literal git add paths

> Every requirement traces to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000636-ship-literal-add-paths
**Version:** 0.172.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-literal-add-paths.md](requirements/req-001-literal-add-paths.md) | Rule `shp-archive-git-add` says to write each `git add` path as a literal |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Compatibility | Every base line of the ship skill stays as it was | 0 lost lines | `test-0000025-req-002` and `test-0000247-req-001` pass |

## API Summary

None. The feature builds no API.

## Data Model Summary

None. The feature changes skill text only.

## Component Interactions

```mermaid
flowchart LR
    A[ravintio-ship SKILL.md Step 4] -->|names literal paths| B[git add call]
    B --> C[block-forced-add hook passes the call]
```

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U-001 |
| Prose rewrite (rule `shp-archive-git-add`) | `test-0000025-req-002-ship-agent-p7-git-add.sh`, `test-0000247-req-001-stage-by-path.sh`, `test-0000327-req-003-ship-skill-rules.sh`, `test-0000384-skill-text.sh` | U-001 |
| Skill-text budget (ship `SKILL.md`) | `test-0000005-pack-governance.sh`, `test-0000010-pack-quality-improvements.sh`, `test-0000042-req-008-pack-prose.sh`, `test-0000391-req-008-standard-text.sh` | U-001 |
| Anchor edit | none found: the step adds no anchor | U-001 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, `test-0000042-req-010-pack-wording-allowlist.sh`. Also `run-tests.sh` and `run-tests.ps1` if the runner lists suites. The `src/ravintio-zero/tests/` copy is a second write target. | U-001 |
| Fixture-pinned line | none found for `shp-archive-git-add` in `ravintio-zero/tests/fixtures/` | U-001 |
| Backlog entry id | none found for 0000589 outside the entry folder | U-002 |
| Regression copies | none found in `ravintio-zero/tests/regression/` | U-001 |

## Branch-point reads

Base `origin/initiative/0000613-full-backlog` at 1b1d22b6, read after `git fetch origin`.

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/skills/ravintio-ship/SKILL.md` | bba6bd0f | U-001 |
| `ravintio-zero/skills/ravintio-ship/SKILL.md` | bba6bd0f | U-001 |
| `docs/architecture-overview.md` | 1b1d22b6 | U-002 |
| `ravintio-zero/tests/test-0000636-req-001-literal-add-paths.sh` and its `src/` copy | new | U-001 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-001 | none | the ship `SKILL.md` in both trees, `test-0000636-req-001` in both trees | 1 | One small edit, no second unit to batch with | none |
| U-002 | U-001 | `docs/architecture-overview.md`, `plan/changelog/` | 2 | The docs describe the finished unit | none |

U-002 is the living docs unit. It has no executable check, so it logs `RED:` and `GREEN:` lines with class `docs`. Each line names the prose check.

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | The `block-forced-add` guard keeps blocking a variable in a `git add` segment. | The new sentence names a block that no longer exists. |

## Open Questions

None.
