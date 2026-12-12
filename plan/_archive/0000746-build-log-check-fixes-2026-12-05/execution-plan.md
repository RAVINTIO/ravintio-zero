# Execution Plan - Build log check fixes

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000746-build-log-check-fixes
**Version:** 0.199.0 planned
**Status:** active

## Active Skills

| Skill | Scope | Purpose |
|-------|-------|---------|
| none | plan | none |

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-check-13-range.md](requirements/req-001-check-13-range.md) | Check 13 reads the step's own commits |
| [req-002-unit-check.md](requirements/req-002-unit-check.md) | Check one unit at its `Done:` line |
| [req-003-commit-time.md](requirements/req-003-commit-time.md) | Reject a time later than its commit |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Performance | The unit mode is fast | under 1 second on a 1000-line log | local run |
| NFR-002 | Security | The unit name never reaches a shell or a pattern | exact string match | code review |

## Component Interactions

```mermaid
flowchart LR
    A[ravintio-implement] -->|--unit after Done| B[build-log-check.mjs]
    C[ravintio-ship] -->|full check| B
```

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Skill-text budget | `test-0000151-req-008-quiet-test-output.sh`, `test-0000384-skill-text.sh`, `test-0000743-req-001-002-p2-checks.sh`, `test-0000151-req-007-dispatch-model-tiers.sh`, `test-0000359-req-001-no-tree-git-under-subagents.sh` | U-all |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U-all |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, `test-0000042-req-010-pack-wording-allowlist.sh`, `test-0000583-req-004-scratch-under-tmpdir.sh` | U-all |
| Output order (check 6 finding text) | `test-0000358-req-002-003-build-log-checks.sh`, `test-0000576-req-001-start-time-check.sh` | U-all |
| Backlog entry id | none found | U-all |
| Fixture-pinned line | none found | U-all |
| Anchor edit | none found for `wc -c` on the implement skill or setup renders of it | U-all |
| Script callers | `test-0000248-req-002-build-log-wall-clock-check.sh`, `test-0000386-req-001-inline-tdd-path.sh`, `test-0000392-req-001-ship-postmortem-check.sh`, `test-0000487-req-002-check-decisions.sh`, `test-0000575-req-001-marker-script.sh`, `test-0000580-req-003-check-docs-unit.sh`, `test-0000617-req-001-batched-markers.sh`, `test-0000617-req-002-backdated-red.sh`, `test-0000617-req-003-early-complete.sh`, `test-0000617-req-004-clean-log-passes.sh`, `test-0000628-req-002-check-10-base-merge.sh`, `test-0000629-req-001-pin-update-marker.sh`, `test-0000653-req-001-002-check-field-order.sh` | U-all |
| Living docs trigger | `test-0000646-req-001-how-zero-works.sh` | U-docs |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/scripts/build-log-check.mjs` | 1add2f72 | U-all |
| `ravintio-zero/scripts/build-log-check.mjs` | 1add2f72 | U-all |
| `src/ravintio-zero/skills/ravintio-implement/SKILL.md` | 94f09830 | U-all |
| `ravintio-zero/skills/ravintio-implement/SKILL.md` | 94f09830 | U-all |
| `docs/architecture-overview.md` | 9f183989 | U-docs |
| `docs/how-zero-works.md` | 94f09830 | U-docs |

## Concurrency plan

The three requirements share one script, one skill, and one test folder, so they form one unit.

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-all | none | `src/ravintio-zero/scripts/build-log-check.mjs`, `ravintio-zero/scripts/build-log-check.mjs`, both implement skills, both test trees | 1 | All three requirements write one script | none |
| U-docs | U-all | `docs/architecture-overview.md`, `docs/how-zero-works.md`, `docs/adr/0387-build-log-check-unit-mode-and-time-skew.md`, `docs/decisions-index.md` | 2 | The docs describe the finished script | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Every phase reads the clock before it writes a time | A true time fails check 6 |

## Open Questions

| ID | Question | Blocking |
|----|----------|----------|
| none | none | none |
