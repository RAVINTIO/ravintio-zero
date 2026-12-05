---
title: "Execution Plan - Implement runs the pre-flight and linters"
summary: "Plan for the two P2 rules, the template line, and the suite."
status: "active"
version: "0.1.0"
---
# Execution Plan - Implement runs the pre-flight and linters

**Feature:** 0000743-implement-preflight-and-linters
**Version:** 0.195.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-test-preflight.md](requirements/req-001-test-preflight.md) | P2 runs the test pre-flight after a new test file |
| [req-002-lint-before-commit.md](requirements/req-002-lint-before-commit.md) | P2 lints before each unit commit |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Maintainability | The skill text stays within its cap. | 1720 lines or fewer | The size suites |
| NFR-002 | Security | No guard widens. | 0 changed files under `hooks/` | `git diff --stat` against the base |

## API Summary

None.

## Data Model Summary

None.

## Component Interactions

```mermaid
flowchart LR
    A[design.md stack] -->|commands| B[P2 unit]
    C[test runner] -->|pre-flight| B
    B -->|Lint line| D[build log]
    B --> E[unit commit]
```

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Skill-text budget, 1720 lines, now 1715 | `test-0000031-req-003-five-phases.sh`, `test-0000206-req-002-step-application.sh`, `test-0000314-req-002-driver-files-stay.sh`, `test-0000327-req-003-ship-skill-rules.sh`, `test-0000359-req-001-no-tree-git-under-subagents.sh`, `test-0000383-req-001-005-test-impact-causes.sh`, `test-0000384-skill-text.sh`, `test-0000391-req-008-standard-text.sh`, `test-0000474-req-001-004-shell-section-and-guards.sh`, `test-0000489-req-001-question-wording.sh`, `test-0000519-req-002-p2-docs-timing.sh`, `test-0000578-req-001-pass-signal-paths.sh` | p2-checks |
| New command in a skill | `test-0000151-req-008-quiet-test-output.sh` | p2-checks |
| Pins on the implement skill | `test-0000005-pack-governance.sh`, `test-0000006-build-assessment.sh`, `test-0000007-agent-optimisation.sh`, `test-0000010-pack-quality-improvements.sh`, `test-0000042-req-008-pack-prose.sh`, `test-0000043-req-012-progress-markers-and-resume.sh`, `test-0000151-req-007-dispatch-model-tiers.sh`, `test-0000151-req-014-chart-clarity-and-dependency-stop.sh`, `test-0000173-req-003-metric-markers.sh`, `test-0000201-req-002-concurrent-by-default.sh`, `test-0000202-req-001-improvement-loop.sh`, `test-0000583-req-004-scratch-under-tmpdir.sh`, `test-0000614-req-004-scratch-rule.sh`, `test-0000646-req-001-how-zero-works.sh` | p2-checks |
| Pins on the design template | `test-0000007-agent-optimisation.sh`, `test-0000009-rail-tightening.sh`, `test-0000017-req-006-structured-discovery-pass.sh`, `test-0000151-req-014-chart-clarity-and-dependency-stop.sh`, `test-0000384-req-002-003-templates.sh` | p2-checks |
| Regression copies | `regression/test-0000005-pack-governance.sh`, `regression/test-0000006-build-assessment.sh`, `regression/test-0000009-rail-tightening.sh`, `regression/test-0000017-req-006-structured-discovery-pass.sh` | p2-checks |
| Anchor edit | `test-0000579-req-001-anchor-conversion-guard.sh` | p2-checks |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | p2-checks |
| New test file, in both trees | `test-0000164-req-008-no-process-substitution-loops.sh`, `test-0000042-req-010-pack-wording-allowlist.sh` | p2-checks |
| Flow doc edit | `test-0000646-req-001-how-zero-works.sh` | living-docs |
| Backlog entry id | none found | p2-checks |
| Fixture-pinned line | none found | p2-checks |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/skills/ravintio-implement/SKILL.md` | 6ed8e21c | p2-checks |
| `src/ravintio-zero/templates/design.template.md` | c269f565 | p2-checks |
| `src/ravintio-zero/tests/test-0000743-req-001-002-p2-checks.sh` | new | p2-checks |
| `docs/how-zero-works.md` | 09b69a00 | living-docs |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| p2-checks | none | implement skill, design template, and the new suite in both trees | 1 | both rules share one skill file and one suite | none |
| living-docs | p2-checks | `docs/how-zero-works.md` | 2 | it describes the finished rules | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | The pack runner keeps `RAVINTIO_PREFLIGHT_ONLY`. | The named command runs the whole suite. |

## Open Questions

None.
