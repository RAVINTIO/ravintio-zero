---
title: "Execution Plan - Build log mark script and template"
summary: "Six inline units that extend the mark script, the template, and the implement skill."
status: "active"
version: "0.1.0"
---
# Execution Plan - Build log mark script and template

> Every requirement traces to a user story.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000891-build-log-mark-script-and-template
**Version:** 0.213.0
**Status:** active

## Active Skills

| Skill | Scope | Purpose |
|-------|-------|---------|
| ravintio-implement | plan | Builds each unit inline. |

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-open-block-placement.md](requirements/req-001-open-block-placement.md) | Markers land in the open block |
| [req-002-progress-marker-kinds.md](requirements/req-002-progress-marker-kinds.md) | In progress, Tests run, and Rework kinds |
| [req-003-phase-close-command.md](requirements/req-003-phase-close-command.md) | Close P{n} fills End, Wall clock, and Complete |
| [req-004-template-close-rules.md](requirements/req-004-template-close-rules.md) | Template names the close rules |
| [req-005-unit-marker-form.md](requirements/req-005-unit-marker-form.md) | Implement skill states the exact marker form |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Size | The skills stay under the line cap | under 1720 lines in total | `cat ravintio-zero/skills/*/SKILL.md \| wc -l` |

## API Summary

No API. The change adds script arguments only.

## Data Model Summary

| Entity | Owner Component | Key Fields | Relationships |
|--------|----------------|------------|--------------|
| build log | ravintio-zero | phase blocks, marker lines | read by `build-log-check.mjs` |

## Component Interactions

```mermaid
flowchart LR
    A[build-log-mark.mjs] -->|writes| B[build-log.md]
    C[build-log-check.mjs] -->|reads| B
```

## Test impact

Free lines under the cap: 156 of 1720.

<!-- rule: piv-template-test-impact-table -->
| Cause | Test | Unit |
|-------|------|------|
| Skill-text budget | none found beyond the cap, and `test-0000151-req-008-quiet-test-output.sh` needs no new command | u-skill-form |
| Rule edit: implement-inline-unit | `test-0000575-req-002-skill-wiring.sh` | u-skill-form |
| Rule edit: implement-docs-red and implement-unit-check | `test-0000842-req-010-docs-unit-red.sh`, `test-0000746-req-002-unit-check.sh` (not edited) | u-skill-form |
| Pack edit | `test-0000493-req-004-handoff-text.sh` | u-open-block |
| Template edit | `test-0000172-req-003-phase-timing.sh`, `test-0000248-req-002-build-log-wall-clock-check.sh`, `test-0000043-req-012-progress-markers-and-resume.sh` | u-template |
| Script edit | `test-0000575-req-001-marker-script.sh`, `test-0000580-req-002-class-on-markers.sh`, `test-0000630-req-001-marker-inside-block.sh`, `test-0000653-req-003-mark-refuses-unproven.sh` | u-open-block |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, and a copy under `src/ravintio-zero/tests/` | u-open-block |
| Backlog entry ids | none found | u-living-docs |
| Regression folder | none found in `ravintio-zero/tests/regression/` | u-open-block |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `ravintio-zero/scripts/build-log-mark.mjs` | 121914c1 | u-open-block |
| `ravintio-zero/templates/build-log.template.md` | f550e160 | u-template |
| `ravintio-zero/skills/ravintio-implement/SKILL.md` | f550e160 | u-skill-form |
| `docs/decisions-index.md` | f550e160 | u-living-docs |
| `docs/adr/0401-mark-script-writes-every-marker-and-closes-phases.md` | new | u-living-docs |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| u-open-block | none | `ravintio-zero/scripts/build-log-mark.mjs`, `src/ravintio-zero/scripts/build-log-mark.mjs`, new suite in both test trees | 1 | The units share one script. | none |
| u-kinds | u-open-block | `ravintio-zero/scripts/build-log-mark.mjs`, `src/ravintio-zero/scripts/build-log-mark.mjs`, new suite in both test trees | 2 | It edits the script that u-open-block edits. | none |
| u-close | u-kinds | `ravintio-zero/scripts/build-log-mark.mjs`, `src/ravintio-zero/scripts/build-log-mark.mjs`, new suite in both test trees | 3 | It edits the script that u-kinds edits. | none |
| u-template | u-close | `ravintio-zero/templates/build-log.template.md`, `src/ravintio-zero/templates/build-log.template.md`, new suite in both test trees | 4 | It names the Close command that u-close adds. | none |
| u-skill-form | u-template | `ravintio-zero/skills/ravintio-implement/SKILL.md`, `src/ravintio-zero/skills/ravintio-implement/SKILL.md`, `.claude/skills/ravintio-implement/SKILL.md`, new suite in both test trees | 5 | One agent builds each unit inline. | none |
| u-living-docs | u-skill-form | `docs/decisions-index.md`, `docs/adr/0401-mark-script-writes-every-marker-and-closes-phases.md`, `docs/architecture-overview.md` | 6 | It records what the earlier units built. | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | A closed block always holds a `Complete: P{n}` line. | The open-block search picks the wrong block. |

## Open Questions

None.
