---
title: "Execution Plan - Trace each process reference step to a rule"
summary: "Units, test impact, and the anchor for each of the 59 steps."
status: "active"
version: "0.1.0"
---
# Execution Plan - Trace each process reference step to a rule

> Every requirement traces to a user story or acceptance criterion.

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000753-trace-process-reference
**Version:** 0.209.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-trace-file.md](requirements/req-001-trace-file.md) | One trace row for each of the 59 steps |
| [req-002-trace-check.md](requirements/req-002-trace-check.md) | A check and a suite that fail a bad step |
| [req-003-missing-anchors.md](requirements/req-003-missing-anchors.md) | An anchor on each rule that a step describes |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Performance | The trace suite runs fast | under 10 seconds | suite timing |

## API Summary

None. The feature adds no endpoint.

## Data Model Summary

| Entity | Owner Component | Key Fields | Relationships |
|--------|----------------|------------|--------------|
| Trace row | ravintio-zero | list, step, anchor, step hash, rule hash | Names one rule anchor and one doc step |

## Component Interactions

```mermaid
flowchart LR
    A[process-trace.mjs] -->|reads| B[how-zero-works.md]
    A -->|reads| C[rule anchors]
    A -->|reads| D[trace.tsv]
```

## Anchor map

The unit `trace` writes each row from this table. The word `new` marks a new anchor. Step 24 shares `rm-delivery-steps` because a separate anchor on item 2 cut the rule text that three suites read. Its unit adds it before the trace unit runs. Paths sit under `src/ravintio-zero/` and mirror to `ravintio-zero/`.

| List | Steps and anchor |
|------|------------------|
| run | 1 `orc-one-route` new, 2 `p0-start-baseline`, 3 `p0-start-discovery-md`, 4 `records-audit-trail` new, 5 `p0-gate-confirm` new, 6 `piv-plan-impact-scan`, 7 `piv-story-map-order`, 8 `piv-artifacts-default` new, 9 `shp-plan-adr-write`, 10 `phase-run-mode`, 11 `tw-one-test` new, 12 `impl-min-code` new, 13 `refactor-affected-tests`, 14 `implement-unit-check`, 15 `implement-affected-tests`, 16 `implement-hook-block`, 17 `phase-run-mode`, 18 `p3-suite-reuse`, 19 `oa-validate-verify-run`, 20 `p3-security-report` new, 21 `p3-docs-edit-pass`, 22 `orc-p3-gate-gated`, 23 `shp-changelog` new, 24 `shp-archive-adrs`, 25 `shp-archive-copy`, 26 `rm-ship-retro`, 27 `oa-ship-product-version`, 28 `orc-ship-pr-gated`, 29 `shp-hard-limit-merge`, 30 `rm-ship-no-tag` |
| initiative | 1 `rm-run-sequence`, 2 `rm-chart-also`, 3 `rm-decisions-approval` new, 4 `rm-schema-intro`, 5 `rm-chart-guard-bullets`, 6 to 8 `rm-activate-steps`, 9 `driver-refresh-worktree`, 10 `rm-run-sequence`, 11 `rm-reserve-base`, 12 `ini-report-cadence`, 13 `rm-ini-report-parts`, 14 `rm-advance-intro`, 15 `rm-advance-pipeline-wait`, 16 `rm-advance-archive`, 17 `rm-advance-ready`, 18 and 19 `rm-advance-queue-merge`, 20 `rm-run-sequence`, 21 `driver-stop-stays-live` new, 22 `rm-delivery-renumber`, 23 and 24 `rm-delivery-steps`, 25 `rm-ini-delivery`, 26 `rm-delivery-history-check`, 27 `rm-delivery-pr-title`, 28 `rm-delivery-pr-body`, 29 `rm-delivery-cleanup` |

Where a step joins two rules, the anchor names the first claim. The unit checks each text and confirms the id exists once, because the maps came from a read of the sources. A step that no rule supports leaves the doc, as the chart decision requires.

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Anchor edit (`wc -c`, setup render, ratchets) | `test-0000245-req-003-004-repo-skills-and-size-cap.sh`, `test-0000243-req-005-short-rule.sh`, `test-0000151-req-011-orchestrator-references-split.sh`, `test-0000042-req-008-pack-prose.sh` | anchors-run, anchors-initiative |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | anchors-run, anchors-initiative |
| Reference file edit | `test-0000151-req-011-orchestrator-references-split.sh` (p0-gate, discovery-records) | anchors-run |
| New test file | `test-0000164-req-008`, `run-tests.sh`, `run-tests.ps1`, and the copy under `src/ravintio-zero/tests/` | trace-suite |
| Fixture-pinned line | none found | anchors-run |
| Rule edit | none found, because the run adds anchors and edits no rule text | anchors-run |
| Backlog entry id | none found for 0000728 | trace-suite |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/skills/ravintio-orchestrator/SKILL.md` | 6ed8e21c | anchors-run |
| `src/ravintio-zero/skills/ravintio-orchestrator/references/orchestrator-discovery-records.md` | c269f565 | anchors-run |
| `src/ravintio-zero/skills/ravintio-orchestrator/references/orchestrator-p0-gate.md` | bba6bd0f | anchors-run |
| `src/ravintio-zero/skills/ravintio-plan/SKILL.md` | 9f183989 | anchors-run |
| `src/ravintio-zero/skills/ravintio-test-writer/SKILL.md` | bba6bd0f | anchors-run |
| `src/ravintio-zero/skills/ravintio-implementer/SKILL.md` | c269f565 | anchors-run |
| `src/ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md` | 3de4c5c2 | anchors-run |
| `src/ravintio-zero/skills/ravintio-ship/SKILL.md` | 03920d17 | anchors-run |
| `src/ravintio-zero/standards/roadmap-standards.md` | e200633a | anchors-initiative |
| `docs/manifest/how-zero-works.md.yml` | dc8b9c54 | living-docs |
| `ravintio-zero/tests/helpers/process-trace.mjs` | new | trace-suite |
| `ravintio-zero/tests/fixtures/how-zero-works-trace.tsv` | new | trace |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| trace-suite | none | `ravintio-zero/tests/helpers/process-trace.mjs`, `ravintio-zero/tests/test-0000753-req-001-trace-process-reference.sh`, their `src/` copies, `run-tests.ps1` if it lists suites | 1 | none | none |
| anchors-run | none | `src/ravintio-zero/skills/ravintio-orchestrator/`, `src/ravintio-zero/skills/ravintio-plan/`, `src/ravintio-zero/skills/ravintio-test-writer/`, `src/ravintio-zero/skills/ravintio-implementer/`, `src/ravintio-zero/skills/ravintio-validate-and-accept/`, `src/ravintio-zero/skills/ravintio-ship/`, and the same folders under `ravintio-zero/skills/` | 1 | none | none |
| anchors-initiative | none | `src/ravintio-zero/standards/roadmap-standards.md`, `ravintio-zero/standards/roadmap-standards.md` | 1 | none | none |
| trace | trace-suite, anchors-run, anchors-initiative | `ravintio-zero/tests/fixtures/how-zero-works-trace.tsv`, its `src/` copy | 2 | The rows need every anchor and the helper | none |
| living-docs | trace | `docs/manifest/how-zero-works.md.yml`, `docs/architecture-overview.md` if it lists suites, `plan/current/` | 3 | It records the final state | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Suites that compare skill text strip anchors | One suite fails and the step updates its pin |

## Open Questions

None.
