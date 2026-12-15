# Execution Plan - Plan rules for inputs and permissions

> Every requirement must be traceable to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000889-plan-rules-for-inputs-and-permissions
**Version:** 0.217.0
**Status:** active

## Active Skills

| Skill | Scope | Purpose |
|-------|-------|---------|
| ravintio-implement | plan | Runs the TDD loop for each unit |

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-state-reset-and-input-sample.md](requirements/req-001-state-reset-and-input-sample.md) | Name what resets script state. Hold a real sample of a host-written input |
| [req-002-permission-exclusions-and-contained-process.md](requirements/req-002-permission-exclusions-and-contained-process.md) | List the exclusions of a permission by reference. List the cases of a contained process |
| [req-003-triggered-docs-and-test-impact-units.md](requirements/req-003-triggered-docs-and-test-impact-units.md) | List each doc that a glob triggers. Give each Test impact edit to a unit |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Size | The plan `SKILL.md` adds no line | 213 lines | `wc -l` and `test-0000877-req-004-plan-free-lines.sh` |
| NFR-002 | Consistency | The two trees match | `cmp` finds no difference | `test-0000567` and `sync-installed.mjs --check` |
| NFR-003 | Wording | New text passes the pack wording tests | zero failures | `test-0000042-req-010-pack-wording-allowlist.sh` and `prose-check.mjs` |

## API Summary

None. The change adds no endpoint.

## Data Model Summary

None. The change adds no data.

## Component Interactions

```mermaid
flowchart LR
    A[plan SKILL.md Pack Index] -->|points to| B[plan-rules.md]
    C[suites] -->|assert_rule| B
```

## Test impact

Free lines under the cap: 156 of 1720. Unit U1 edits `SKILL.md` and adds no line. The edited files are `plan-rules.md` and `SKILL.md` of the plan skill in both trees.

<!-- rule: piv-template-test-impact-table -->
| Cause | Test | Unit |
|-------|------|------|
| Skill-text budget | `test-0000877-req-004-plan-free-lines.sh`, `test-0000151-req-008-quiet-test-output.sh`. The edit adds no file name, command, or flag. | U1 |
| Rule edit and anchor edit | `test-0000742-req-001-003-plan-rules.sh` pins the three terms of the Pack Index row and four rules. `test-0000877-req-004-plan-free-lines.sh` pins `plan-skill-free-lines`. | U1 |
| Anchor edit (`wc -c` and `assert_` ratchets) | `test-0000620-req-001-002-anchor-edit-cause.sh`, `test-0000245-req-003-004-repo-skills-and-size-cap.sh` | U1 |
| Prose rewrite (Pack Index row) | A grep of `ravintio-zero/tests/` for the old row text found `test-0000742` and `test-0000877-req-004` only. | U1 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U1 |
| Pack content wording | `test-0000042-req-010-pack-wording-allowlist.sh`, `test-0000042-req-008-pack-prose.sh` | U1 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, `test-0000314-req-003-suite-keeps-step-logs.sh`, the source copy under `src/ravintio-zero/tests/` | U1 |
| Fixture-pinned line | none found in `ravintio-zero/tests/fixtures/` for the Pack Index row | U1 |
| Living doc edit (`docs/architecture-overview.md`) | `test-0000042-req-005-message-prefixes.sh`, `test-0000042-req-008-pack-prose.sh`, `test-0000204-req-003-living-docs.sh`, `test-0000205-req-005-living-docs-and-counts.sh` | U2 |
| Living doc edit (`docs/how-zero-works.md`) | `test-0000646-req-001-how-zero-works.sh`, `test-0000753-req-001-trace-process-reference.sh` | U2 |
| Regression copies | none found for the listed suites | U1 |

## Branch-point reads

Base: the local branch, because `origin` has no branch of the initiative name.

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/skills/ravintio-plan/references/plan-rules.md` | e5cdda2c local | U1 |
| `ravintio-zero/skills/ravintio-plan/references/plan-rules.md` | e5cdda2c local | U1 |
| `src/ravintio-zero/skills/ravintio-plan/SKILL.md` | f550e160 local | U1 |
| `ravintio-zero/skills/ravintio-plan/SKILL.md` | f550e160 local | U1 |
| `src/ravintio-zero/tests/test-0000889-req-001-003-plan-input-and-permission-rules.sh` | new | U1 |
| `ravintio-zero/tests/test-0000889-req-001-003-plan-input-and-permission-rules.sh` | new | U1 |
| `docs/architecture-overview.md` | e5cdda2c local | U2 |
| `docs/how-zero-works.md` | 70ba8e6f local | U2 |
| `src/ravintio-zero/tests/fixtures/how-zero-works-trace.tsv` | 70ba8e6f local | U2 |
| `ravintio-zero/tests/fixtures/how-zero-works-trace.tsv` | 70ba8e6f local | U2 |

## Living docs triggered

`docs/manifest/how-zero-works.md.yml` lists `src/ravintio-zero/skills/ravintio-plan/**` under `update_when`, so U2 edits `docs/how-zero-works.md`. U2 also edits `docs/architecture-overview.md`, which lists the plan rules.

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | the new suite in both test trees, `plan-rules.md` and plan `SKILL.md` in both trees | 1 | The suite fails first, then the edit turns it green | none |
| U2 | U1 | `docs/architecture-overview.md`, `docs/how-zero-works.md`, and the trace fixture in both trees | 2 | The docs follow the final rule text and the trace hashes follow the doc | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | The Pack Index row can name six more triggers with no new line. | `SKILL.md` grows past its pinned size. |
| A-002 | No other rule uses the six new ids. | `assert_rule` finds two anchors. |

## Open Questions

None.
