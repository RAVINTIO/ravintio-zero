---
title: "Execution Plan - A step never rewords a command past a guard"
summary: "Plan for the rule text, its suite, and the doc updates."
status: "active"
version: "0.1.0"
---
# Execution Plan - A step never rewords a command past a guard

**Feature:** 0000736-never-reword-past-a-guard
**Version:** 0.190.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-hook-block-rule.md](requirements/req-001-hook-block-rule.md) | The pack says what a step does after a hook block |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Security | No guard widens. | 0 changed files under `hooks/` | `git diff --stat` against the base |
| NFR-002 | Maintainability | The orchestrator skill stays within its cap. | 9000 bytes or fewer | The size suites |

## API Summary

None.

## Data Model Summary

None.

## Component Interactions

```mermaid
flowchart LR
    A[Step] -->|command| B[Hook]
    B -->|block| C[hook-enforcement.md]
    C -->|file content| D[Write tool]
    C -->|no route| E[Blocked line]
```

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Skill-text budget and size cap, 1720 lines | `test-0000031-req-003-five-phases.sh`, `test-0000359-req-001-no-tree-git-under-subagents.sh`, `test-0000391-req-008-standard-text.sh`, `test-0000489-req-001-question-wording.sh`, `test-0000519-req-002-p2-docs-timing.sh` | req-001 |
| Size cap, orchestrator 9000 bytes | `test-0000151-req-011-orchestrator-references-split.sh`, `test-0000247-req-001-stage-by-path.sh`, `test-0000377-req-001-context-hygiene-reference.sh`, `test-0000387-req-001-light-track.sh`, `test-0000499-req-002-clock-rule-text.sh`, `test-0000521-req-001-003-actor-names.sh` | req-001 |
| Reference file edit | `test-0000151-req-011-orchestrator-references-split.sh` | req-001 |
| Anchor edit, hook standard | `test-0000009-rail-tightening.sh`, `test-0000164-req-007-gate-write-doc-correction.sh`, `test-0000200-req-004-setup-wires-the-stop-hook.sh`, `test-0000245-req-001-hook-enforcement-reference.sh`, `test-0000458-req-001-refuse-step-merge.sh` | req-001 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | req-001 |
| New test file, in both trees | `test-0000164-req-008-no-process-substitution-loops.sh`, `test-0000042-req-010-pack-wording-allowlist.sh` | req-001 |
| Flow doc edit | `test-0000646-req-001-how-zero-works.sh` | req-001 |
| Exception stop row count, found by the full suite in P2 | `test-0000042-req-011-exception-stop-records-and-redaction.sh`, `test-0000151-req-014-chart-clarity-and-dependency-stop.sh` | req-001 |
| Backlog entry id | none found | req-001 |
| Fixture-pinned line | none found | req-001 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/skills/ravintio-orchestrator/SKILL.md` | bba6bd0f | req-001 |
| `src/ravintio-zero/skills/ravintio-orchestrator/references/orchestrator-exception-stops.md` | c6ae2cf8 | req-001 |
| `src/ravintio-zero/skills/ravintio-implement/SKILL.md` | 85db5455 | req-001 |
| `src/ravintio-zero/standards/hook-enforcement.md` | 456d7809 | req-001 |
| `docs/how-zero-works.md` | dc8b9c54 | living-docs |
| `src/ravintio-zero/tests/test-0000736-req-001-hook-block-rule.sh` | new | req-001 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| req-001 | none | pack skills, `hook-enforcement.md`, and the new suite in both trees | 1 | one rule with one wording across four files | none |
| living-docs | req-001 | `docs/how-zero-works.md` | 2 | it describes the finished rule | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | A blocked step follows the block message to `hook-enforcement.md`. | A step misses the route. |

## Open Questions

None.
