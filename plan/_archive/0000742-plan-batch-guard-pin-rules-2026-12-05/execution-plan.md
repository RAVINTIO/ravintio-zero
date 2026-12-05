---
title: "Execution Plan - Plan rules for batches, guard bypasses, and pins"
summary: "Units, test impact, and concurrency of step 9."
status: "active"
version: "0.1.0"
---
# Execution Plan - Plan rules for batches, guard bypasses, and pins

> Every requirement must be traceable to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000742-plan-batch-guard-pin-rules
**Version:** 0.195.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

Functional requirements are split into individual files, one user story per file, at `plan/current/requirements/`.

| File | Requirement |
|------|------------|
| [req-001-inline-batch-one-unit.md](requirements/req-001-inline-batch-one-unit.md) | Inline units that share a batch are one unit |
| [req-002-guard-bypass-list.md](requirements/req-002-guard-bypass-list.md) | A guard or hook requirement lists its bypass forms |
| [req-003-pin-server-check.md](requirements/req-003-pin-server-check.md) | A new pin records the latest release and the server it supports |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Size | The skill text stays within its cap | 1720 lines or fewer across all `SKILL.md` files | The cap suites count the lines |
| NFR-002 | Consistency | The two pack trees hold identical files | 0 differences | `sync-installed.mjs --check` |

## API Summary

None. The feature builds no API.

## Data Model Summary

None. The feature holds no data.

## Component Interactions

```mermaid
flowchart LR
    A[ravintio-plan skill] -->|reads| B[plan-rules.md]
    A -->|reads| C[requirement.template.md]
```

## Test impact

The total cap suites are `test-0000031-req-003-five-phases.sh`, `test-0000206-req-002-step-application.sh`, `test-0000314-req-002-driver-files-stay.sh`, `test-0000327-req-003-ship-skill-rules.sh`, `test-0000359-req-001-no-tree-git-under-subagents.sh`, `test-0000383-req-001-005-test-impact-causes.sh`, `test-0000384-skill-text.sh`, `test-0000391-req-008-standard-text.sh`, `test-0000474-req-001-004-shell-section-and-guards.sh`, `test-0000489-req-001-question-wording.sh`, `test-0000519-req-002-p2-docs-timing.sh`, `test-0000578-req-001-pass-signal-paths.sh`. The skill text grows from 1715 to 1716 lines.

| Cause | Test | Unit |
|-------|------|------|
| Skill-text budget and size cap | The twelve total cap suites above cap the skill text at 1720 lines. No pin changes. | U-1 |
| Skill-wide grep for the new file name | `test-0000171-req-006-pack-path-check.sh` | U-1 |
| Backlog entry ids 0000681, 0000701, and 0000721 | none found | U-1 |
| Reference file edit | none found, because the reference is new | U-1 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, `test-0000042-req-010-pack-wording-allowlist.sh`, `run-tests.sh`, `run-tests.ps1`, and the `src/ravintio-zero/tests/` copy | U-1 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U-1 |
| Pack content | `test-0000042-req-010-pack-wording-allowlist.sh`, `test-0000042-req-008-pack-prose.sh`, `test-0000160-req-004-brand-prose.sh`, and `test-0000390-req-001-prose-rules.sh` | U-1 |
| Anchor edit on the requirement template | `test-0000010-pack-quality-improvements.sh`, `test-0000170-req-002-gherkin-criteria.sh`, and `test-0000637-req-001-empty-input-prompt.sh` read the template. `wc -c` and setup render list: none found. | U-1 |
| Fixture-pinned line | none found | U-1 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/skills/ravintio-plan/SKILL.md` | 85db5455 | U-1 |
| `ravintio-zero/skills/ravintio-plan/SKILL.md` | 85db5455 | U-1 |
| `src/ravintio-zero/skills/ravintio-plan/references/plan-rules.md` | new | U-1 |
| `ravintio-zero/skills/ravintio-plan/references/plan-rules.md` | new | U-1 |
| `src/ravintio-zero/templates/requirement.template.md` | a5f36be9 | U-1 |
| `ravintio-zero/templates/requirement.template.md` | a5f36be9 | U-1 |
| `src/ravintio-zero/tests/test-0000742-req-001-003-plan-rules.sh` | new | U-1 |
| `ravintio-zero/tests/test-0000742-req-001-003-plan-rules.sh` | new | U-1 |
| `docs/architecture-overview.md` | 09b69a00 | U-2 |
| `docs/how-zero-works.md` | 09b69a00 | U-2 |

## Concurrency plan

U-1 covers REQ-001 to REQ-003. The three requirements share one reference file, one suite, and one inline batch.

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-1 | none | both copies of `plan-rules.md`, the plan `SKILL.md`, `requirement.template.md`, and the new suite | 1 | none | none |
| U-2 | none | `docs/architecture-overview.md`, `docs/how-zero-works.md` | 1 | none | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Both pack trees stay identical | A mirror test fails and the step syncs the trees |

## Open Questions

None.
