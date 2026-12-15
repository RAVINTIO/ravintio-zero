# Execution Plan - Plan rules for guards and P3 runs

> Every requirement must be traceable to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000890-plan-rules-for-guards-and-p3-runs
**Version:** 0.223.0
**Status:** active

## Active Skills

| Skill | Scope | Purpose |
|-------|-------|---------|
| ravintio-implement | plan | Runs the TDD loop for each unit |

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-p3-run-method.md](requirements/req-001-p3-run-method.md) | Name the P3 run method for a criterion that needs a driving script |
| [req-002-free-text-guard-forms.md](requirements/req-002-free-text-guard-forms.md) | List the text forms of a guard that matches free text |
| [req-003-guard-input-sources.md](requirements/req-003-guard-input-sources.md) | Ask where a guard reads each input and list each working tree read |
| [req-004-workflow-text-bans.md](requirements/req-004-workflow-text-bans.md) | Grep the tests for each name that a workflow edit adds |
| [req-005-ui-message-read.md](requirements/req-005-ui-message-read.md) | Read the code that draws a named UI message |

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
    A -->|points to| D[test-impact-causes.md]
    C[suites] -->|assert_rule| B
    C -->|assert_rule| D
```

## Test impact

Free lines under the cap: 151 of 1720. Unit U1 edits `SKILL.md` and adds no line. The edited files are `plan-rules.md`, `test-impact-causes.md`, and the plan `SKILL.md` in both trees.

<!-- rule: piv-template-test-impact-table -->
| Cause | Test | Unit |
|-------|------|------|
| Skill-text budget | `test-0000877-req-004-plan-free-lines.sh` and `test-0000151-req-008-quiet-test-output.sh`. The edit adds no file name, command, or flag. | U1 |
| Rule edit and anchor edit | `test-0000742-req-001-003-plan-rules.sh`, `test-0000889-req-001-003-plan-input-and-permission-rules.sh`, and `test-0000888-req-001-003-plan-scan-doc-reader-causes.sh` pin rules and Pack Index terms. | U1 |
| Workflow job cause text | `test-0000355-req-003-workflow-marker.sh` pins `ravintio.yml`. `test-0000562-req-001-003-pack-file-edit-cause.sh` pins `Workflow job or step edit`. | U1 |
| Cause list pins | `test-0000383-req-001-005-test-impact-causes.sh`, `test-0000741-req-001-003-new-scan-causes.sh`, and `test-0000887-req-001-006-plan-scan-causes.sh` | U1 |
| Anchor edit (`wc -c` and `assert_` ratchets) | `test-0000620-req-001-002-anchor-edit-cause.sh`, `test-0000245-req-003-004-repo-skills-and-size-cap.sh` | U1 |
| Prose rewrite (Pack Index row) | A grep of `ravintio-zero/tests/` for the old row text found `test-0000742`, `test-0000877-req-004`, and `test-0000889` only. | U1 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U1 |
| Pack content wording | `test-0000042-req-010-pack-wording-allowlist.sh`, `test-0000042-req-008-pack-prose.sh` | U1 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, `test-0000314-req-003-suite-keeps-step-logs.sh`, the source copy under `src/ravintio-zero/tests/` | U1 |
| Fixture-pinned line | none found in `ravintio-zero/tests/fixtures/` for the Pack Index row | U1 |
| Living doc edit (`docs/how-zero-works.md`) | `test-0000646-req-001-how-zero-works.sh`, `test-0000753-req-001-trace-process-reference.sh` | U2 |
| Living doc edit (`docs/architecture-overview.md`) | `test-0000042-req-005-message-prefixes.sh`, `test-0000042-req-008-pack-prose.sh`, `test-0000204-req-003-living-docs.sh`, `test-0000205-req-005-living-docs-and-counts.sh` | U2 |
| Backlog entry ids (0000796, 0000805, 0000809, 0000816, 0000821) | none found in `ravintio-zero/tests/` | U1 |
| Regression copies | none found for the listed suites | U1 |

## Branch-point reads

Base: `origin/initiative/0000876-full-open-backlog`, read after `git fetch origin`.

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/skills/ravintio-plan/references/plan-rules.md` | 826146d4 | U1 |
| `ravintio-zero/skills/ravintio-plan/references/plan-rules.md` | 826146d4 | U1 |
| `src/ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | 826146d4 | U1 |
| `ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | 826146d4 | U1 |
| `src/ravintio-zero/skills/ravintio-plan/SKILL.md` | 826146d4 | U1 |
| `ravintio-zero/skills/ravintio-plan/SKILL.md` | 826146d4 | U1 |
| `src/ravintio-zero/tests/test-0000890-req-001-005-plan-guard-and-p3-rules.sh` | new | U1 |
| `ravintio-zero/tests/test-0000890-req-001-005-plan-guard-and-p3-rules.sh` | new | U1 |
| `docs/how-zero-works.md` | 826146d4 | U2 |
| `docs/architecture-overview.md` | 826146d4 | U2 |
| `src/ravintio-zero/tests/fixtures/how-zero-works-trace.tsv` | 826146d4 | U2 |
| `ravintio-zero/tests/fixtures/how-zero-works-trace.tsv` | 826146d4 | U2 |

## Living docs triggered

`docs/manifest/how-zero-works.md.yml` lists `src/ravintio-zero/skills/ravintio-plan/**` under `update_when`, so U2 edits `docs/how-zero-works.md`. U2 also edits `docs/architecture-overview.md`, which describes the plan rules and the test impact scan.

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | the new suite in both test trees, `plan-rules.md`, `test-impact-causes.md`, and plan `SKILL.md` in both trees | 1 | The suite fails first, then the edits turn it green. REQ-001 to REQ-005 share one batch and one `RED:` time, so they form one unit. | none |
| U2 | U1 | `docs/architecture-overview.md`, `docs/how-zero-works.md`, and the trace fixture in both trees | 2 | The docs follow the final rule text and the trace hashes follow the doc | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | The Pack Index row can name the new triggers with no new line. | `SKILL.md` grows past its pinned size. |
| A-002 | No other rule uses the four new ids. | `assert_rule` finds two anchors. |

## Open Questions

None.
