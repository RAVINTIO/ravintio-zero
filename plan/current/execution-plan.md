# Execution Plan - Ship fails a weakened doc manifest

> Every requirement must be traceable to a user story or acceptance criterion.

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000750-ship-fails-weakened-manifest
**Version:** 0.202.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-starter-mode-fails.md](requirements/req-001-starter-mode-fails.md) | Starter mode on a base manifest fails ship |
| [req-002-weakening-report.md](requirements/req-002-weakening-report.md) | Ship reports removed globs and raised limits |
| [req-003-no-hidden-weakening.md](requirements/req-003-no-hidden-weakening.md) | No weakening hides from ship or the PR |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Performance | The compare is fast | under 5 seconds | The new suite runs ship on fixture repos |
| NFR-002 | Size | The skill text stays within its caps | 1720 lines in total or fewer | The cap suites count the lines |
| NFR-003 | Consistency | The two pack trees hold the same files | 0 differences | `sync-installed.mjs --check` |

## API Summary

None. The feature builds no API.

## Data Model Summary

None. The feature holds no data.

## Component Interactions

```mermaid
flowchart LR
    A[ravintio-ship] -->|runs| B[docs-check.mjs ship]
    B -->|reads| C[base and HEAD manifests]
    B -->|prints| D[PR body lines]
```

## Pass signal paths

Ship judges `docs-check.mjs ship` by exit 0.

| Path | Exit | Result |
|------|------|--------|
| No breach, with or without `weakened:` lines | 0 | pass |
| The schema is absent from the base and the branch | 0 | pass, rules off |
| A starter addition, an invalid manifest, or another breach | 1 | stop |
| Bad usage, or `git` cannot diff the base | 2 | stop |
| `git` cannot read a changed manifest | 2 | stop |
| `node` or the script is missing, or the script crashes | not 0 | stop |

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Skill-text budget | `test-0000031-req-003-five-phases.sh`, `test-0000327-req-003-ship-skill-rules.sh`, `test-0000384-skill-text.sh`, `test-0000151-req-008-quiet-test-output.sh` | U-1 |
| Size cap | `test-0000353-req-005-006-delivery-and-ship.sh` | U-1 |
| Rule edit | `test-0000644-req-006-skill-rules.sh`, `test-0000747-req-001-002-ship-and-live-run-text.sh` | U-1 |
| Prose rewrite | none found | U-1 |
| Output order | `test-0000644-req-004-ship-checks.mjs`, `test-0000644-req-005-consumer-install.sh`, `test-0000644-req-007-existing-docs-pass.sh`, `test-0000646-req-001-how-zero-works.sh` | U-1 |
| Diff reader | The new suite holds an add world, a rename world, and a delete world | U-1 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, `test-0000042-req-010-pack-wording-allowlist.sh`, and the `src/ravintio-zero/tests/` copy | U-1 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U-1 |
| Backlog entry id 0000725 | none found | U-1 |
| Fixture-pinned line | none found | U-1 |
| Living doc | `test-0000644-req-007-existing-docs-pass.sh`, `test-0000646-req-001-how-zero-works.sh` | U-2 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/scripts/docs-check.mjs` | 85db5455 | U-1 |
| `ravintio-zero/scripts/docs-check.mjs` | 85db5455 | U-1 |
| `src/ravintio-zero/skills/ravintio-ship/SKILL.md` | 3de4c5c2 | U-1 |
| `ravintio-zero/skills/ravintio-ship/SKILL.md` | 3de4c5c2 | U-1 |
| `src/ravintio-zero/tests/test-0000750-req-001-003-weakened-manifest.sh` | new | U-1 |
| `ravintio-zero/tests/test-0000750-req-001-003-weakened-manifest.sh` | new | U-1 |
| `src/ravintio-zero/tests/test-0000750-req-001-003-weakened-manifest.mjs` | new | U-1 |
| `ravintio-zero/tests/test-0000750-req-001-003-weakened-manifest.mjs` | new | U-1 |
| `src/ravintio-zero/tests/run-tests.sh` | dfa13bbf | U-1 |
| `ravintio-zero/tests/run-tests.sh` | dfa13bbf | U-1 |
| `src/ravintio-zero/component.yml` | dfa13bbf | U-2 |
| `ravintio-zero/component.yml` | dfa13bbf | U-2 |
| `docs/architecture-overview.md` | dfa13bbf | U-2 |
| `docs/how-zero-works.md` | dfa13bbf | U-2 |

## Concurrency plan

U-1 covers REQ-001 to REQ-003, because all three share one script and one suite.

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-1 | none | both copies of `docs-check.mjs`, the ship skill, `run-tests.sh`, and the new suite | 1 | One script and one suite hold all three requirements | none |
| U-2 | U-1 | `docs/architecture-overview.md`, `docs/how-zero-works.md`, and both copies of `component.yml` | 2 | It describes the result of U-1 | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | A manifest keeps its path while its doc does | A renamed doc starts again in starter mode |

## Open Questions

None.
