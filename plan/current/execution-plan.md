# Execution Plan - Plan scan causes for doc readers and pins

> Every requirement must be traceable to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000888-plan-scan-causes-for-doc-readers-and-pins
**Version:** 0.222.0
**Status:** active

## Active Skills

| Skill | Scope | Purpose |
|-------|-------|---------|
| ravintio-implement | plan | Runs the TDD loop for each unit |

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-doc-and-line-window-causes.md](requirements/req-001-doc-and-line-window-causes.md) | List suites that read an edited doc, its limits, a trace anchor, or a line window |
| [req-002-human-stop-edits-and-detached-run.md](requirements/req-002-human-stop-edits-and-detached-run.md) | List the edits for each human stop answer. Run a long full suite detached |
| [req-003-runner-discovery-check.md](requirements/req-003-runner-discovery-check.md) | Compare a new test file with the runner discovery rule |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Size | The scan section plus the causes file hold few lines | 25 non-blank lines or fewer | `test-0000887-req-001-006-plan-scan-causes.sh` |
| NFR-002 | Size | The plan `SKILL.md` adds no line | 213 lines | `wc -l` and `test-0000877-req-004-plan-free-lines.sh` |
| NFR-003 | Consistency | The two trees match | `cmp` finds no difference | `test-0000567` and `sync-installed.mjs --check` |
| NFR-004 | Wording | New text passes the pack wording tests | zero failures | `test-0000042-req-010-pack-wording-allowlist.sh` and `prose-check.mjs` |

## API Summary

None. The change adds no endpoint.

## Data Model Summary

None. The change adds no data.

## Component Interactions

```mermaid
flowchart LR
    A[plan SKILL.md Pack Index] -->|points to| B[plan-rules.md]
    A -->|points to| C[test-impact-causes.md]
    D[suites] -->|assert_rule| B
    D -->|assert_rule| C
```

## Test impact

Free lines under the cap: 151 of 1720. U1 edits the P3 `SKILL.md` and the plan `SKILL.md` and adds no line to either.

<!-- rule: piv-template-test-impact-table -->
| Cause | Test | Unit |
|-------|------|------|
| Skill-text budget | `test-0000877-req-004-plan-free-lines.sh`, `test-0000151-req-008-quiet-test-output.sh`. The edit adds no file name, command, or flag to a `SKILL.md`. | U1 |
| Rule edit (`piv-cause-fixture-pinned`, `piv-cause-new-test-file`, `piv-p3-test-step`) | `test-0000383-req-001-005-test-impact-causes.sh`, `test-0000562-req-001-003-pack-file-edit-cause.sh`, `test-0000577-req-001-diff-reader-cause.sh`, `test-0000627-req-001-new-test-source-copy.sh`, `test-0000887-req-001-006-plan-scan-causes.sh`, `test-0000634-req-002-phase-text.sh` | U1 |
| Reference file edit | `test-0000567-req-001-002-size-cap-frozen-lines.sh` pins `piv-cause-reference-edit`, which the edit leaves unchanged. | U1 |
| Line window | `test-0000742-req-001-003-plan-rules.sh` and `test-0000889-req-001-003-plan-input-and-permission-rules.sh` read the Pack Index row with `grep -F`, not a line range. none found for `sed -n` or `head -` on the edited files. | U1 |
| Prose rewrite (Pack Index row) | `test-0000742-req-001-003-plan-rules.sh`, `test-0000889-req-001-003-plan-input-and-permission-rules.sh`, `test-0000877-req-004-plan-free-lines.sh` | U1 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U1 |
| Pack content wording | `test-0000042-req-010-pack-wording-allowlist.sh`, `test-0000042-req-008-pack-prose.sh` | U1 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, `test-0000314-req-003-suite-keeps-step-logs.sh`, the source copy under `src/ravintio-zero/tests/`. The new suite is a `test-*.sh` file in the tests root, so `is_known_file` accepts it. | U1 |
| Living doc edit (`docs/architecture-overview.md`) | `test-0000042-req-005-message-prefixes.sh`, `test-0000042-req-008-pack-prose.sh`, `test-0000204-req-003-living-docs.sh`, `test-0000205-req-005-living-docs-and-counts.sh`. The manifest limits are 14000 words, 40 list items, and 120 words a paragraph. | U2 |
| Living doc edit (`docs/how-zero-works.md`) | `test-0000646-req-001-how-zero-works.sh`, `test-0000753-req-001-trace-process-reference.sh`. The trace fixture holds no row for an anchor that U1 edits. | U2 |
| Regression copies | none found for the listed suites | U1 |

## Branch-point reads

Base: `origin/initiative/0000876-full-open-backlog`, tip 9618ce10.

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | 70ba8e6f | U1 |
| `ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | 70ba8e6f | U1 |
| `src/ravintio-zero/skills/ravintio-plan/references/plan-rules.md` | 2d3f6123 | U1 |
| `ravintio-zero/skills/ravintio-plan/references/plan-rules.md` | 2d3f6123 | U1 |
| `src/ravintio-zero/skills/ravintio-plan/SKILL.md` | 2d3f6123 | U1 |
| `ravintio-zero/skills/ravintio-plan/SKILL.md` | 2d3f6123 | U1 |
| `src/ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md` | bd0b0ec4 | U1 |
| `ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md` | bd0b0ec4 | U1 |
| `src/ravintio-zero/tests/test-0000888-req-001-003-plan-scan-doc-reader-causes.sh` | new | U1 |
| `ravintio-zero/tests/test-0000888-req-001-003-plan-scan-doc-reader-causes.sh` | new | U1 |
| `docs/architecture-overview.md` | 9618ce10 | U2 |
| `docs/how-zero-works.md` | 9618ce10 | U2 |

## Living docs triggered

`docs/manifest/how-zero-works.md.yml` lists the plan and validate skill globs under `update_when`, so U2 edits `docs/how-zero-works.md`. U2 also edits `docs/architecture-overview.md`, which lists the causes and the plan rules.

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | the new suite in both test trees, `test-impact-causes.md`, `plan-rules.md`, plan `SKILL.md`, and P3 `SKILL.md` in both trees | 1 | The suite fails first, then the edits turn it green | none |
| U2 | U1 | `docs/architecture-overview.md` and `docs/how-zero-works.md` | 2 | The docs follow the final rule text | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Both new causes fit as added sentences in existing bullets, with no new line. | The scan passes 25 lines and four suites fail. |
| A-002 | The P3 step takes one more sentence with no new line. | The skill line total rises past 1569. |

## Open Questions

None.
