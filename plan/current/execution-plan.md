# Execution Plan - Skill line cap leaves headroom

> Every requirement traces to a user story in the brief.

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000877-skill-line-cap-leaves-headroom
**Version:** 0.212.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

Functional requirements sit in `plan/current/requirements/`, one user story per file.

| File | Requirement |
|------|------------|
| [req-001-ship-references.md](requirements/req-001-ship-references.md) | Ship rule text lives in a reference file |
| [req-002-implement-references.md](requirements/req-002-implement-references.md) | Implement rule text lives in reference files |
| [req-003-total-headroom.md](requirements/req-003-total-headroom.md) | The skill total leaves headroom under the cap |
| [req-004-plan-records-free-lines.md](requirements/req-004-plan-records-free-lines.md) | A plan records the free lines under the cap |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Maintainability | The skills keep headroom under the cap. | At least 120 lines under 1720 | The REQ-003 suite |
| NFR-002 | Compatibility | Every moved rule keeps its anchor and its text. | Zero lost or duplicated anchors | The REQ-001 and REQ-002 suites |

## API Summary

None. The feature has no endpoint.

## Data Model Summary

None. The feature adds no stored entity.

## Component Interactions

```mermaid
flowchart LR
    SS[ravintio-ship SKILL.md] -->|Pack Index| SR[references/ship-steps.md]
    IS[ravintio-implement SKILL.md] -->|Pack Index| IR[references/implement-docs.md and implement-dispatch.md]
    RT[rule_text scan] -->|reads skills folder| SR
    RT -->|reads skills folder| IR
    PL[ravintio-plan SKILL.md] -->|Pack Index| PR[references/plan-rules.md]
```

## Test impact

The scan covers the causes that this run triggers. Each cause names the greps that found its tests.

| Cause | Test | Unit |
|-------|------|------|
| Backlog entry id 0000787 | none found | u-living-docs |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | each unit that edits a pack file |
| Skill-text budget | `test-0000384-skill-text.sh`, `test-0000743-req-001-002-p2-checks.sh`, `test-0000245-req-003-004-repo-skills-and-size-cap.sh`, `test-0000151-req-008-quiet-test-output.sh` | u-move-blocks, u-plan-rule |
| Size cap | `test-0000245-req-003-004-repo-skills-and-size-cap.sh`, which measures the ship and implement skills by byte count | u-move-blocks |
| Reference file edit | `test-0000151-req-011-orchestrator-references-split.sh` freezes orchestrator lines only. The plan reference edit has no frozen-line test. | u-plan-rule |
| New test file | `test-0000164-req-008` style tests, `run-tests.sh`, `run-tests.ps1`, and the copy under `src/ravintio-zero/tests/` | u-move-blocks, u-plan-rule |
| Rule edit (moved anchors) | the `assert_rule` suites that name a moved anchor, such as `test-0000327-req-003-ship-skill-rules.sh`, `test-0000247-req-001-stage-by-path.sh`, `test-0000248-req-001-plain-merge-command.sh`, `test-0000318-req-003-pr-number-before-squash.sh`, `test-0000392-req-004-pr-title-form.sh`, `test-0000519-req-002-p2-docs-timing.sh`, `test-0000359-req-001-no-tree-git-under-subagents.sh` | u-pins |
| Skill text read by path | the 58 suites that name `ravintio-ship` or `ravintio-implement/` run in full, and each failing pin moves to the reference file | u-pins |
| Skill text read by path, found at P2 | `test-0000006-build-assessment.sh`, `test-0000025-req-001-ship-agent-pr-footer.sh`, `test-0000027-req-003-005-007-008-governance-docs.sh`, `test-0000037-req-005-override-phase-names.sh`, `test-0000042-req-002-gate-and-exception-stops.sh`, `test-0000042-req-011-exception-stop-records-and-redaction.sh`, `test-0000169-req-003-attribution-check-in-ship-and-ci.sh`, `test-0000172-req-002-fast-batches.sh`, `test-0000172-req-003-phase-timing.sh`, `test-0000203-req-002-trigger-and-report.sh`, `test-0000388-req-003-explicit-agreement.sh`, `test-0000753-req-001-trace-process-reference.sh`, `regression/test-0000006-build-assessment.sh` | u-pins |
| Anchor edit | byte cap suites and `assert_` ratchet suites that name the edited files | u-move-blocks, u-plan-rule |
| New pack content | `test-0000042-req-010-pack-wording-allowlist.sh` and the repo-wide wording tests | u-move-blocks, u-plan-rule |

Free lines under the cap: 0 of 1720 at the base commit. The step ends with at least 120.

## Branch-point reads

The reads come from `origin/initiative/0000876-full-open-backlog` after `git fetch origin` on 2026-12-13.

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/skills/ravintio-ship/SKILL.md` | 121914c1 | u-move-blocks |
| `src/ravintio-zero/skills/ravintio-implement/SKILL.md` | 121914c1 | u-move-blocks |
| `src/ravintio-zero/skills/ravintio-ship/references/ship-steps.md` | new | u-move-blocks |
| `src/ravintio-zero/skills/ravintio-implement/references/implement-docs.md` | new | u-move-blocks |
| `src/ravintio-zero/skills/ravintio-implement/references/implement-dispatch.md` | new | u-move-blocks |
| `src/ravintio-zero/skills/ravintio-plan/SKILL.md` | dc4bab3d | u-plan-rule |
| `src/ravintio-zero/skills/ravintio-plan/references/plan-rules.md` | 66c417d2 | u-plan-rule |

## Concurrency plan

Units in one batch run at the same time. Each unit mirrors its pack edits from `src/ravintio-zero/` to `ravintio-zero/` and runs `sync-installed.mjs` for `.claude/skills/`. One agent builds the units inline, because the units are small.

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| u-move-blocks | none | `src/ravintio-zero/skills/ravintio-ship/`, `src/ravintio-zero/skills/ravintio-implement/`, the same folders under `ravintio-zero/` and `.claude/skills/`, and `test-0000877-req-001-003-skill-references.sh` in both test trees | 1 | none | none |
| u-plan-rule | none | `src/ravintio-zero/skills/ravintio-plan/`, the same folder under `ravintio-zero/` and `.claude/skills/`, and `test-0000877-req-004-plan-free-lines.sh` in both test trees | 1 | none | none |
| u-pins | u-move-blocks | each suite under both test trees that reads a moved block by file path | 2 | The pins name text that u-move-blocks moves. | none |
| u-living-docs | u-move-blocks, u-plan-rule, u-pins | `docs/architecture-overview.md` if the pass finds a difference | 3 | The pass reads the moved layout. | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Ship and implement free about 150 lines together. | The step moves more blocks to reach 1600. |
| A-002 | `sync-installed.mjs` copies `references/` folders. | The step adds the copy rule. |

## Open Questions

None.
