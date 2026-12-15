# Execution Plan - ADR renumber covers every reference

> Every requirement must be traceable to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000884-adr-renumber-covers-every-reference
**Version:** 0.219.0
**Status:** active

## Active Skills

| Skill | Scope | Purpose |
|-------|-------|---------|
| ravintio-implement | plan | Runs the TDD loop for each unit |

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-spaced-adr-reference.md](requirements/req-001-spaced-adr-reference.md) | The renumber rewrites `ADR {id}` on the lines the PR added |
| [req-002-missed-id-warning.md](requirements/req-002-missed-id-warning.md) | The command prints a warning for each added line that holds an old id |
| [req-003-hand-renamed-adr.md](requirements/req-003-hand-renamed-adr.md) | The function skips a collision that the agent already renamed |
| [req-004-unfixable-collision.md](requirements/req-004-unfixable-collision.md) | The command names a collision it cannot fix and exits 1 |
| [req-005-queue-stop.md](requirements/req-005-queue-stop.md) | The queue prints each warning and stops on an unresolved collision |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Consistency | The two trees match | `cmp` finds no difference | `sync-installed.mjs --check` |
| NFR-002 | Wording | New text passes the pack wording tests | zero failures | `test-0000042-req-010-pack-wording-allowlist.sh` and `prose-check.mjs check` |
| NFR-003 | Compatibility | Every existing suite on the script keeps passing | zero failures | the suites in `## Test impact` |

## API Summary

None. The change adds no endpoint. The command adds three output line kinds: `warning:`, `skipped:`, and `unresolved:`.

## Data Model Summary

None. The change adds no data.

## Component Interactions

```mermaid
flowchart LR
    A[merge-queue.mjs] -->|calls| B[id-collisions.mjs]
    C[initiative-run.mjs] -->|runs the command| B
    D[I-D Advance] -->|runs the command| B
```

## Test impact

The edited files are `ravintio-zero/scripts/id-collisions.mjs`, `ravintio-zero/scripts/merge-queue.mjs`, `ravintio-zero/standards/roadmap-standards.md`, and their copies under `src/ravintio-zero/`.

<!-- rule: piv-template-test-impact-table -->
| Cause | Test | Unit |
|-------|------|------|
| Output order | `test-0000485-req-001-id-collisions.sh`, `test-0000485-req-002-queue-renumbers.sh`, `test-0000481-req-002-renumber-then-regenerate.sh`, `test-0000748-req-004-id-collisions-command.sh`, `test-0000883-req-004-renumber-reread-and-report.sh`, `test-0000883-req-006-id-collisions-hardening.sh`, `test-0000623-req-001-seven-digit-adr.sh` | U1 |
| Diff reader | Worlds for add, rename, and delete: the new suite adds a world for a rename by hand (REQ-003) and a world for an untracked target (REQ-004). | U1 |
| Git in a caller's repo | `test-0000883-req-006-id-collisions-hardening.sh` already holds an embedded bare repository world. | U1 |
| Rule edit (standards bullets) | none found. The Colliding ids bullets hold no anchor. | U2 |
| Standards file edit | `test-0000043-req-010-merge-carve-out-governance.sh`, `test-0000169-req-006-release-tag-ci-and-ship-flow.sh`, `test-0000171-req-006-pack-path-check.sh`, `test-0000172-req-001-run-speed.sh`, `test-0000189-req-001-glossary.sh`, `test-0000189-req-003-initiative-prefixes.sh`, `test-0000189-req-004-initiative-states.sh` | U2 |
| Standards file edit (cont.) | `test-0000199-req-001-003-reserve-ids-from-counter.sh`, `test-0000205-req-005-living-docs-and-counts.sh`, `test-0000205-req-007-stage-ownership.sh`, `test-0000240-req-002-activity-lines.sh`, `test-0000248-req-001-plain-merge-command.sh`, `test-0000250-req-001-routing-and-restart-rules.sh`, `test-0000318-req-001-002-coordinator-prs.sh` | U2 |
| Standards file edit (cont.) | `test-0000319-req-003-delivery-check.sh`, `test-0000327-req-004-005-prefixes-and-hotfix.sh`, `test-0000352-req-002-004-standards-rules.sh`, `test-0000353-req-005-006-delivery-and-ship.sh`, `test-0000391-req-001-002-resolver.sh`, `test-0000446-req-002-drain-rule-in-standards.sh`, `test-0000521-req-001-003-actor-names.sh` | U2 |
| Standards file edit (cont.) | `test-0000536-req-001-003-pending-migrations.sh`, `test-0000547-req-001-002-index-rebuild-rule.sh`, `test-0000619-req-002-early-branch-standards.sh`, `test-0000748-req-003-005-006-text.sh`, `test-0000151-req-011-orchestrator-references-split.sh` | U2 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U1, U2 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, `test-0000314-req-003-suite-keeps-step-logs.sh`, the source copy under `src/ravintio-zero/tests/` | U1 |
| Fixture-pinned line | `ravintio-zero/tests/fixtures/0000151-orchestrator-skill-base.md` holds no Colliding ids text. none found. | U2 |
| Living doc edit | `docs/how-zero-works.md`: `test-0000646-req-001-how-zero-works.sh`, `test-0000641-req-007-docs.sh`, `fixtures/how-zero-works-trace.tsv`, `test-0000753` | U2 |
| Living doc edit (decisions index) | `docs/decisions-index.md`: grep of `ravintio-zero/tests/` for the file name | U2 |
| Skill-text budget, skill count | none found. No `SKILL.md` edit. | U1 |
| Regression copies | none found for the listed suites | U1 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/scripts/id-collisions.mjs` | 2a22df80 | U1 |
| `ravintio-zero/scripts/id-collisions.mjs` | 2a22df80 | U1 |
| `src/ravintio-zero/scripts/merge-queue.mjs` | 0d90ea72 | U1 |
| `ravintio-zero/scripts/merge-queue.mjs` | 0d90ea72 | U1 |
| `src/ravintio-zero/tests/test-0000884-req-001-004-renumber-reports.sh` | new | U1 |
| `ravintio-zero/tests/test-0000884-req-001-004-renumber-reports.sh` | new | U1 |
| `src/ravintio-zero/tests/test-0000884-req-005-queue-stop.sh` | new | U1 |
| `ravintio-zero/tests/test-0000884-req-005-queue-stop.sh` | new | U1 |
| `src/ravintio-zero/standards/roadmap-standards.md` | d52c1f51 | U2 |
| `ravintio-zero/standards/roadmap-standards.md` | d52c1f51 | U2 |
| `docs/how-zero-works.md` | d52c1f51 | U2 |
| `ravintio-zero/tests/fixtures/how-zero-works-trace.tsv` | d52c1f51 | U2 |
| `docs/decisions-index.md` | d52c1f51 | U2 |
| `docs/adr/0408-renumber-reports-what-it-skips-and-misses.md` | new | P1 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | the new suite in both test trees, and `id-collisions.mjs` and `merge-queue.mjs` in both trees | 1 | The suite fails first, then the edit turns it green. REQ-001 to REQ-005 share one script family and one suite, so one unit builds them. | none |
| U2 | U1 | `roadmap-standards.md` in both trees, `docs/how-zero-works.md`, the trace fixture in both trees, and `docs/decisions-index.md` | 2 | The docs follow the final script behaviour | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | A hand-renamed ADR leaves the PR file absent from the index. | The skip never triggers and the command still fails. |
| A-002 | Callers ignore extra properties on the returned array. | A caller breaks. |

## Open Questions

None.
