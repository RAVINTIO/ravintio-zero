# Execution Plan - Background suite runs pass a long timeout

> Every requirement traces to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000626-background-suite-timeout
**Version:** 0.153.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-p0-baseline-timeout.md](requirements/req-001-p0-baseline-timeout.md) | Step 4 of Discovery Start Actions names a background `timeout` of 7200000 |
| [req-002-p3-clean-clone-timeout.md](requirements/req-002-p3-clean-clone-timeout.md) | The `p3-clean-clone` rule names the same `timeout` |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Compatibility | Every base line of the edited files stays as it was | 0 lost lines | `test-0000151-req-011` and `test-0000557-req-001` pass |

## API Summary

None. The feature builds no API.

## Data Model Summary

None. The feature changes skill text only.

## Component Interactions

```mermaid
flowchart LR
    A[orchestrator-p0-start-actions.md] -->|names timeout| C[Background suite run]
    B[ravintio-validate-and-accept SKILL.md] -->|names timeout| C
```

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U-001, U-002 |
| Prose rewrite (the baseline rule and the clean-clone rule) | `test-0000557-req-001-safe-suite-wait.sh`, `test-0000559-req-001-baseline-first.sh`, `test-0000321-req-004-pickup-text.sh`, `test-0000352-req-003-005-skill-rules.sh` | U-001, U-002 |
| Reference file edit | `test-0000151-req-011-orchestrator-references-split.sh` | U-001 |
| Skill-text budget | `test-0000151-req-011-orchestrator-references-split.sh` measures the orchestrator only. No cap test measures `ravintio-validate-and-accept`. | U-002 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, `test-0000042-req-010-pack-wording-allowlist.sh` | U-001, U-002 |
| Backlog entry id | none found for 0000601 | U-003 |
| Fixture-pinned line | none found | U-001, U-002 |
| Regression copies | none found in `ravintio-zero/tests/regression/` | U-001, U-002 |

## Branch-point reads

Base `origin/initiative/0000613-full-backlog` at 0f43fabc, read after `git fetch origin`.

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/skills/ravintio-orchestrator/references/orchestrator-p0-start-actions.md` | bba6bd0f | U-001 |
| `ravintio-zero/skills/ravintio-orchestrator/references/orchestrator-p0-start-actions.md` | bba6bd0f | U-001 |
| `src/ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md` | bba6bd0f | U-002 |
| `ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md` | bba6bd0f | U-002 |
| `docs/architecture-overview.md` | 69600f83 | U-003 |
| `docs/decisions-index.md` | 52f29901 | U-003 |
| `ravintio-zero/tests/test-0000626-req-001-baseline-timeout.sh` and its `src/` copy | new | U-001 |
| `ravintio-zero/tests/test-0000626-req-002-clean-clone-timeout.sh` and its `src/` copy | new | U-002 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-001 | none | `orchestrator-p0-start-actions.md` in both trees, `test-0000626-req-001` in both trees | 1 | none | none |
| U-002 | none | `ravintio-validate-and-accept/SKILL.md` in both trees, `test-0000626-req-002` in both trees | 1 | none | none |
| U-003 | U-001, U-002 | `docs/architecture-overview.md`, `docs/decisions-index.md`, `docs/adr/0355-background-suite-runs-name-a-long-timeout.md`, `plan/changelog/` | 2 | The docs describe the finished units | none |

U-003 is the living docs unit. It has no executable check, so it logs `RED:` and `GREEN:` lines with class `docs`. Each line names the prose check.

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | The host accepts a background `timeout` of 7200000. | The text names a limit that the host rejects. |

## Open Questions

None.
