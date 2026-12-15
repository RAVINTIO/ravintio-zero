---
title: "Execution Plan - 0000897-ship-template-and-test-writer-text"
summary: "Units, test impact, and order for the six text fixes."
status: "active"
version: "0.1.0"
---
# Execution Plan - 0000897-ship-template-and-test-writer-text

**Feature:** 0000897-ship-template-and-test-writer-text
**Version:** 0.226.0

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-ci-marker-order.md](requirements/req-001-ci-marker-order.md) | ci marker order |
| [req-002-archive-staged-changes.md](requirements/req-002-archive-staged-changes.md) | archive staged changes |
| [req-003-manifest-component-path.md](requirements/req-003-manifest-component-path.md) | manifest component path |
| [req-004-numeric-bounds.md](requirements/req-004-numeric-bounds.md) | numeric bounds |
| [req-005-input-validation-cases.md](requirements/req-005-input-validation-cases.md) | input validation cases |
| [req-006-iteration-log-path.md](requirements/req-006-iteration-log-path.md) | iteration log path |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Maintainability | Skill text stays under the cap | at most 1720 lines | existing cap suites |

## Test impact

Free lines under the cap: 145 of 1720

| Cause | Test | Unit |
|-------|------|------|
| Skill-text budget and size cap | `test-0000877-req-001-003-skill-references.sh`, ship skill at most 135 lines | u1 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | u1 |
| Reference file edit | `test-0000172-req-003-phase-timing.sh`, `test-0000318-req-003-pr-number-before-squash.sh` | u1 |
| Rule edit | `test-0000472-req-002-ci-duration-standards.sh` | u1 |
| Ship Step 4 | `test-0000025-req-002-ship-agent-p7-git-add.sh`, `test-0000519-req-001-ship-removal-command.sh`, `test-0000842-req-008-009-ship-guards.sh` | u1 |
| Template edit | `test-0000637-req-001-empty-input-prompt.sh`, `test-0000742-req-001-003-plan-rules.sh`, `test-0000170-req-002-gherkin-criteria.sh` | u2 |
| Template edit | `test-0000387-req-001-light-track.sh`, `test-0000384-req-002-003-templates.sh`, `test-0000743-req-001-002-p2-checks.sh` | u3 |
| Iteration log rule | `test-0000007-agent-optimisation.sh`, `test-0000842-req-010-docs-unit-red.sh` | u3 |
| Living doc edit | `test-0000646-req-001-how-zero-works.sh`, `test-0000753-req-001-trace-process-reference.sh` | u4 |
| New test file | `test-0000164-req-008`, `test-0000314-req-003-suite-keeps-step-logs.sh` | u1, u2, u3 |
| Backlog entry id | none found | none |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/skills/ravintio-ship/SKILL.md` | 5c7f9186 | u1 |
| `src/ravintio-zero/skills/ravintio-ship/references/ship-steps.md` | 20c7541d | u1 |
| `src/ravintio-zero/templates/requirement.template.md` | 66c417d2 | u2 |
| `src/ravintio-zero/skills/ravintio-test-writer/SKILL.md` | dc4bab3d | u2 |
| `src/ravintio-zero/templates/design.template.md` | 5950fbf4 | u3 |
| `src/ravintio-zero/skills/ravintio-orchestrator/references/orchestrator-light-discovery.md` | c269f565 | u3 |
| `src/ravintio-zero/skills/ravintio-implement/references/implement-docs.md` | bd0b0ec4 | u3 |
| `src/ravintio-zero/templates/iteration-log-guide.md` | c269f565 | u3 |
| `docs/how-zero-works.md` | 5c7f9186 | u4 |
| `ravintio-zero/tests/fixtures/how-zero-works-trace.tsv` | 5c7f9186 | u4 |

## Concurrency plan

Each unit edits `src/ravintio-zero/` and syncs the installed copy.

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| u1-ship-text | none | ship skill files and a suite | 1 | One agent builds small text units inline | none |
| u2-test-writer-text | none | test writer, requirement template, and a suite | 2 | One agent builds small text units inline | none |
| u3-discovery-and-log | none | design template, light discovery, iteration log files, and a suite | 3 | One agent builds small text units inline | none |
| u4-living-docs | u1-ship-text, u2-test-writer-text, u3-discovery-and-log | docs/how-zero-works.md and the trace file | 4 | It reads the final text of the other units | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | No script reads the iteration log by name | That reader misses the log |

## Open Questions

None.
