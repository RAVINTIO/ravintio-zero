# Execution Plan - Name the monitor expiry and re-arm

> Every requirement traces to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000633-monitor-expiry-rearm
**Version:** 0.162.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-monitor-expiry-rearm.md](requirements/req-001-monitor-expiry-rearm.md) | Rules `p0-start-baseline` and `orc-p3-fast-suite-wait` name the Monitor expiry, the re-arm, and a wait that never expires |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Compatibility | Every base line of the edited files stays as it was | 0 lost lines | `test-0000557-req-001`, `test-0000626-req-001`, and `test-0000151-req-011` pass |

## API Summary

None. The feature builds no API.

## Data Model Summary

None. The feature changes skill text only.

## Component Interactions

```mermaid
flowchart LR
    A[orchestrator-p0-start-actions.md] -->|names background wait and re-arm| C[suite wait]
    B[ravintio-validate-and-accept SKILL.md] -->|names the same| C
```

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U-001 |
| Prose rewrite (rules `p0-start-baseline`, `orc-p3-fast-suite-wait`) | `test-0000557-req-001-safe-suite-wait.sh`, `test-0000626-req-001-baseline-timeout.sh`, `test-0000559-req-001-baseline-first.sh`, `test-0000385-req-002-baseline-failures.sh` | U-001 |
| Reference file edit | `test-0000151-req-011-orchestrator-references-split.sh`, `test-0000321-req-004-pickup-text.sh`, `test-0000352-req-003-005-skill-rules.sh` | U-001 |
| Skill-text budget (validate `SKILL.md`) | `test-0000005-pack-governance.sh`, `test-0000010-pack-quality-improvements.sh`, `test-0000031-req-003-five-phases.sh`, `test-0000043-req-012-progress-markers-and-resume.sh`, `test-0000042-req-008-pack-prose.sh`, `test-0000390-req-004-docs-edit-pass.sh`, `test-0000391-req-008-standard-text.sh` | U-001 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, `test-0000042-req-010-pack-wording-allowlist.sh` | U-001 |
| Fixture-pinned line | `ravintio-zero/tests/fixtures/0000151-orchestrator-skill-base.md` holds the base lines. The step adds sub-bullets and keeps each base line. | U-001 |
| Backlog entry id | none found for 0000591 | U-002 |
| Regression copies | none found in `ravintio-zero/tests/regression/` | U-001 |

## Branch-point reads

Base `origin/initiative/0000613-full-backlog` at cf770ef2, read after `git fetch origin`.

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/skills/ravintio-orchestrator/references/orchestrator-p0-start-actions.md` | eeaaa5f0 | U-001 |
| `ravintio-zero/skills/ravintio-orchestrator/references/orchestrator-p0-start-actions.md` | eeaaa5f0 | U-001 |
| `src/ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md` | 58597307 | U-001 |
| `ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md` | 58597307 | U-001 |
| `docs/architecture-overview.md` | cf770ef2 | U-002 |
| `docs/decisions-index.md` | cc111766 | U-002 |
| `ravintio-zero/tests/test-0000633-req-001-monitor-expiry-rearm.sh` and its `src/` copy | new | U-001 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-001 | none | `orchestrator-p0-start-actions.md` and the validate `SKILL.md` in both trees, `test-0000633-req-001` in both trees | 1 | One small edit, no second unit to batch with | none |
| U-002 | U-001 | `docs/architecture-overview.md`, `docs/decisions-index.md`, `docs/adr/0363-monitor-expiry-and-rearm.md`, `plan/changelog/` | 2 | The docs describe the finished unit | none |

U-002 is the living docs unit. It has no executable check, so it logs `RED:` and `GREEN:` lines with class `docs`. Each line names the prose check.

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | The Monitor tool keeps its 10-minute expiry with no event. | The sub-bullets name a limit that no longer holds. |

## Open Questions

None.
