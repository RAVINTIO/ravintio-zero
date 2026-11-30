# Execution Plan - Route a human approval to a stopped step

> Every requirement traces to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000655-route-approval-to-stopped-step
**Version:** 0.177.0
**Status:** active

## Active Skills

| Skill | Scope | Purpose |
|-------|-------|---------|
| None | plan | No capability skill applies |

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-approval-route-standard.md](requirements/req-001-approval-route-standard.md) | The roadmap standards name the approval route |
| [req-002-approval-skill-rule.md](requirements/req-002-approval-skill-rule.md) | The initiative skill forbids an uncommitted approval |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Size | The initiative skill stays short | Fewer than 120 lines | `wc -l` in `test-0000313-req-002` |
| NFR-002 | Consistency | The two pack trees match | 0 differing files | `sync-installed.mjs --check` |

## API Summary

No API. The feature edits Markdown and a test.

## Data Model Summary

No data model. No entity changes owner.

## Component Interactions

```mermaid
flowchart LR
    A[Coordinator] -->|git commit| B[Step worktree]
    B -->|restart| C[Step session]
```

## Test impact

<!-- rule: piv-template-test-impact-table -->
| Cause | Test | Unit |
|-------|------|------|
| Skill-text budget | `test-0000313-req-002-initiative-skill-setup-stop.sh` (under 120 lines) | U-SKILL |
| Skill-text budget | `test-0000205-req-004-initiative-skill.sh`, `test-0000318-req-001-002-coordinator-prs.sh`, `test-0000319-req-003-delivery-check.sh`, `test-0000353-req-005-006-delivery-and-ship.sh` (each under 120 lines) | U-SKILL |
| Skill-text budget | `test-0000151-req-008-quiet-test-output.sh` loops over skills but matches no term that the run adds | none found |
| Size cap | none found, because no cap test measures the initiative skill in bytes | U-SKILL |
| Backlog entry id | none found for 0000650 in any test | U-STD |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh` (style). Copy the new test to `src/ravintio-zero/tests/` | U-TEST |
| Fixture-pinned line | none found in `ravintio-zero/tests/fixtures/` | U-STD |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` reads the roadmap standards | U-STD |
| Anchor edit | `test-0000521-req-001-003-actor-names.sh` caps the orchestrator only. No anchor cap covers the edited files | U-STD |
| Pack file edit | `sync-installed.mjs --check` needs the same edit in both trees | U-STD |
| Reference file edit | none found, because the run edits no `references/` file | none found |
| Regression pack | none found, because `tests/regression/` holds no matching name | U-TEST |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `ravintio-zero/standards/roadmap-standards.md` | ef88c047 | U-STD |
| `src/ravintio-zero/standards/roadmap-standards.md` | ef88c047 | U-STD |
| `ravintio-zero/skills/ravintio-initiative/SKILL.md` | 52f29901 | U-SKILL |
| `src/ravintio-zero/skills/ravintio-initiative/SKILL.md` | 52f29901 | U-SKILL |
| `ravintio-zero/tests/test-0000655-req-001-approval-route.sh` | new | U-TEST |
| `src/ravintio-zero/tests/test-0000655-req-001-approval-route.sh` | new | U-TEST |
| `docs/decisions-index.md` | 7647056e | U-DOCS |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-STD | none | `ravintio-zero/standards/roadmap-standards.md`, `src/ravintio-zero/standards/roadmap-standards.md` | 1 | none | none |
| U-SKILL | none | `ravintio-zero/skills/ravintio-initiative/SKILL.md`, `src/ravintio-zero/skills/ravintio-initiative/SKILL.md` | 1 | none | none |
| U-TEST | U-STD, U-SKILL | `ravintio-zero/tests/test-0000655-req-001-approval-route.sh`, `src/ravintio-zero/tests/test-0000655-req-001-approval-route.sh` | 2 | The test reads both edited files | none |
| U-DOCS | U-TEST | `docs/decisions-index.md`, `docs/adr/0367-approval-commit-on-step-branch.md` | 3 | The index lists the ADR after the work lands | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | The coordinator knows the step worktree path | The commit lands on the wrong branch |

## Open Questions

None.
