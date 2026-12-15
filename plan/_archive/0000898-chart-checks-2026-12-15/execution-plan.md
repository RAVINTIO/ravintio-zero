# Execution Plan - Chart checks

> Every requirement must be traceable to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000898-chart-checks
**Version:** 0.219.0
**Status:** active

## Active Skills

| Skill | Scope | Purpose |
|-------|-------|---------|
| ravintio-implement | plan | Runs the TDD loop for each unit |

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-path-check.md](requirements/req-001-path-check.md) | Chart opens each path in an answer and confirms the content |
| [req-002-key-clash-check.md](requirements/req-002-key-clash-check.md) | Chart lists each clash between an added key and a binding |
| [req-003-module-check.md](requirements/req-003-module-check.md) | Chart lists each module that `go.sum` lacks for a Go package |
| [req-004-doc-glob-lane.md](requirements/req-004-doc-glob-lane.md) | Chart reads the `update_when` globs when it sets lanes |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Consistency | The two trees match | `cmp` finds no difference | `sync-installed.mjs --check` |
| NFR-002 | Wording | New text passes the pack wording tests | zero failures | `test-0000042-req-010-pack-wording-allowlist.sh` and `prose-check.mjs check` |

## API Summary

None. The change adds no endpoint.

## Data Model Summary

None. The change adds no data.

## Component Interactions

```mermaid
flowchart LR
    A[Chart] -->|follows| B[roadmap-standards.md]
    C[suites] -->|assert_rule| B
```

## Test impact

The edited files are `ravintio-zero/standards/roadmap-standards.md` and its copy under `src/ravintio-zero/`.

<!-- rule: piv-template-test-impact-table -->
| Cause | Test | Unit |
|-------|------|------|
| Rule edit (chart rules) | `test-0000151-req-014-chart-clarity-and-dependency-stop.sh`, `test-0000206-req-001-chart-rules.sh`, `test-0000252-req-001-guard-widening-rule.sh`, `test-0000252-req-002-step-confirmation-rule.sh`, `test-0000252-req-003-p1-skip-record.sh`, `test-0000043-req-011-chart-time-schema-approval.sh` | U1 |
| Standards file edit | `test-0000043-req-010-merge-carve-out-governance.sh`, `test-0000169-req-006-release-tag-ci-and-ship-flow.sh`, `test-0000171-req-006-pack-path-check.sh`, `test-0000172-req-001-run-speed.sh`, `test-0000189-req-001-glossary.sh`, `test-0000189-req-003-initiative-prefixes.sh`, `test-0000189-req-004-initiative-states.sh` | U1 |
| Standards file edit (cont.) | `test-0000199-req-001-003-reserve-ids-from-counter.sh`, `test-0000205-req-005-living-docs-and-counts.sh`, `test-0000205-req-007-stage-ownership.sh`, `test-0000240-req-002-activity-lines.sh`, `test-0000248-req-001-plain-merge-command.sh`, `test-0000250-req-001-routing-and-restart-rules.sh`, `test-0000318-req-001-002-coordinator-prs.sh` | U1 |
| Standards file edit (cont.) | `test-0000319-req-003-delivery-check.sh`, `test-0000327-req-004-005-prefixes-and-hotfix.sh`, `test-0000352-req-002-004-standards-rules.sh`, `test-0000353-req-005-006-delivery-and-ship.sh`, `test-0000391-req-001-002-resolver.sh`, `test-0000446-req-002-drain-rule-in-standards.sh`, `test-0000521-req-001-003-actor-names.sh` | U1 |
| Standards file edit (cont.) | `test-0000536-req-001-003-pending-migrations.sh`, `test-0000547-req-001-002-index-rebuild-rule.sh`, `test-0000619-req-002-early-branch-standards.sh`, `test-0000748-req-003-005-006-text.sh`, `test-0000151-req-011-orchestrator-references-split.sh` | U1 |
| Anchor edit | byte cap and `assert_` ratchet suites: grep of `wc -c` and `assert_` found none that name `roadmap-standards.md`. `ravintio-zero/setup.sh` does not render the file. | U1 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U1 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, `test-0000314-req-003-suite-keeps-step-logs.sh`, the source copy under `src/ravintio-zero/tests/` | U1 |
| Fixture-pinned line | `ravintio-zero/tests/fixtures/0000151-orchestrator-skill-base.md` | U1 |
| Living doc edit | `docs/how-zero-works.md`: `test-0000646-req-001-how-zero-works.sh`, `test-0000641-req-007-docs.sh`, `fixtures/how-zero-works-trace.tsv`, `test-0000753` | U2 |
| Living doc edit (decisions index) | `docs/decisions-index.md`: grep of `ravintio-zero/tests/` for the file name | U2 |
| Skill-text budget, skill count | none found. No `SKILL.md` edit. | U1 |
| Regression copies | none found for the listed suites | U1 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/standards/roadmap-standards.md` | bd0b0ec4 | U1 |
| `ravintio-zero/standards/roadmap-standards.md` | bd0b0ec4 | U1 |
| `src/ravintio-zero/tests/test-0000898-req-001-004-chart-checks.sh` | new | U1 |
| `ravintio-zero/tests/test-0000898-req-001-004-chart-checks.sh` | new | U1 |
| `docs/how-zero-works.md` | bd0b0ec4 | U2 |
| `docs/decisions-index.md` | bd0b0ec4 | U2 |
| `docs/adr/0407-chart-checks-are-standards-rules.md` | new | P1 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | the new suite in both test trees, and `roadmap-standards.md` in both trees | 1 | The suite fails first, then the edit turns it green | none |
| U2 | U1 | `docs/how-zero-works.md`, the trace fixture in both trees, and `docs/decisions-index.md` | 2 | The doc follows the final rule text | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Each new anchor placed after an existing rule splits no rule text. | An `assert_rule` suite fails. |
| A-002 | The four section headings keep their names. | A rule lands in the wrong section. |

## Open Questions

None.
