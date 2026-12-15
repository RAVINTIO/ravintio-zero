---
title: "Execution Plan - Docs pass and validate order"
summary: "Three units: skill text, the reuse check script, and living docs."
status: "active"
version: "0.1.0"
---
# Execution Plan - Docs pass and validate order

> Every requirement traces to a user story or acceptance criterion.

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000894-docs-pass-and-validate-order
**Version:** 0.218.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-p2-docs-pass-before-suite.md](requirements/req-001-p2-docs-pass-before-suite.md) | The P2 docs pass runs before the full suite |
| [req-002-docs-pass-runs-doc-suites.md](requirements/req-002-docs-pass-runs-doc-suites.md) | The docs pass runs the doc checks and doc suites |
| [req-003-security-review-before-p3-suite.md](requirements/req-003-security-review-before-p3-suite.md) | The security review runs before the P3 full suite |
| [req-004-suite-reuse-final-summary.md](requirements/req-004-suite-reuse-final-summary.md) | The reuse check reads the final summary block only |
| [req-005-suite-reuse-git-settings-and-command.md](requirements/req-005-suite-reuse-git-settings-and-command.md) | Local git settings and shell expansion cannot hide a change |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Size | Skill text stays under the line cap | Total of `skills/*/SKILL.md` at most 1720 lines | `cat ravintio-zero/skills/*/SKILL.md \| wc -l` |
| NFR-002 | Performance | The reuse check stays fast | Under 5 seconds on a clean repo | Timed run |

## API Summary

None. The feature has no API.

## Data Model Summary

None. The feature owns no data.

## Component Interactions

```mermaid
flowchart LR
    A[implement skill] -->|Suite output line| B[suite-reuse.mjs]
    C[validate skill] -->|check| B
```

## Test impact

Free lines under the cap: 156 of 1720. The units add under 20 lines to the two skills. New rule text goes in `implement-docs.md`.

| Cause | Test | Unit |
|-------|------|------|
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U-001, U-002 |
| Skill-text budget | `test-0000151-req-008-quiet-test-output.sh`, `test-0000519-req-002-p2-docs-timing.sh` | U-001 |
| Rule edit `implement-full-suite-once` | `test-0000385-req-001-affected-tests.sh`, `test-0000519-req-002-p2-docs-timing.sh`, `test-0000747-req-003-suite-reuse.sh` | U-001 |
| Rule edit `p3-docs-edit-pass`, `p3-suite-reuse`, `p3-clean-clone` | `test-0000390-req-004-docs-edit-pass.sh`, `test-0000747-req-003-suite-reuse.sh`, `test-0000385-req-003-clean-clone.sh` | U-001 |
| Rule edit `orc-p3-fast-suite-wait` | `test-0000557-req-001-safe-suite-wait.sh`, `test-0000633-req-001-monitor-expiry-rearm.sh`, `test-0000172-req-002-fast-batches.sh` | U-001 |
| Reference file edit `implement-docs.md` | `test-0000877-req-001-003-skill-references.sh`, `test-0000634-req-002-phase-text.sh` | U-001 |
| Output order of `suite-reuse.mjs` | `test-0000747-req-003-suite-reuse.sh` | U-002 |
| Rule text pinned by trace | `fixtures/how-zero-works-trace.tsv`, rows 18 and 21: `test-0000753-req-001-trace-process-reference.sh` | U-003 |
| Living doc edit | `docs/how-zero-works.md`, `docs/architecture-overview.md`: `test-0000646-req-001-how-zero-works.sh` | U-003 |
| Backlog entry ids 0000773, 0000776, 0000785, 0000793, 0000814 | none found | U-003 |
| New test file | `test-0000164-req-008`, `run-tests.sh`, `src/ravintio-zero/tests/` copy, `test-0000314-req-003-suite-keeps-step-logs.sh` | U-001, U-002 |

Each test above has a regression twin check: U-001 greps `ravintio-zero/tests/regression/` for the same file names and lists any match in the build log.

Pin update: U-001 updates the pins that its rule edits move. U-003 refreshes the trace rows.

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/skills/ravintio-implement/SKILL.md` | f550e160 | U-001 |
| `src/ravintio-zero/skills/ravintio-implement/references/implement-docs.md` | f550e160 | U-001 |
| `src/ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md` | dc4bab3d | U-001 |
| `src/ravintio-zero/scripts/suite-reuse.mjs` | 36b5ad74 | U-002 |
| `docs/how-zero-works.md` | 2d3f6123 | U-003 |
| `docs/architecture-overview.md` | 2d3f6123 | U-003 |
| `ravintio-zero/tests/fixtures/how-zero-works-trace.tsv` | 2d3f6123 | U-003 |
| `docs/decisions-index.md` | 70ba8e6f | U-003 |
| `docs/adr/0406-edits-finish-before-the-full-suite.md` | new | U-003 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-001 | none | `src/ravintio-zero/skills/ravintio-implement/`, `src/ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md`, the installed copies, two new suites | 1 | One agent builds the inline units with one RED time | none |
| U-002 | none | `src/ravintio-zero/scripts/suite-reuse.mjs`, the installed copy, one new suite | 2 | Runs after U-001 so each unit keeps its own RED time | none |
| U-003 | U-001, U-002 | `docs/`, the trace fixture, `ravintio-zero/component.yml`, `plan/changelog/` | 3 | Reads the final skill text | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | The skills hold 156 free lines under the cap | A unit moves rule text to a reference first |

## Open Questions

None.
