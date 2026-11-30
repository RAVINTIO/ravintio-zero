# Execution Plan - Commit P3 reports as each one lands

> Every requirement traces to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000635-commit-p3-reports
**Version:** 0.177.0
**Status:** active

## Active Skills

| Skill | Scope | Purpose |
|-------|-------|---------|
| None | none | none |

## Functional Requirements Directory

Functional requirements are split into individual files, one user story per file, at `plan/current/requirements/`.

| File | Requirement |
|------|------------|
| [req-001-untracked-report-finding.md](requirements/req-001-untracked-report-finding.md) | `resume-detect.mjs` reports an untracked P3 report with no P3 block |
| [req-002-commit-reports-as-they-land.md](requirements/req-002-commit-reports-as-they-land.md) | The validate skill commits each report and logs the P3 block |
| [req-003-resume-reference.md](requirements/req-003-resume-reference.md) | The resume reference and the architecture overview name the finding |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Performance | `resume-detect.mjs` run time | under 2 seconds | the new suite times one run |
| NFR-002 | Security | The script prints no repo text | 0 repo strings in output | the new suite compares output to the fixed line |

## API Summary

None. The feature adds no endpoint.

## Data Model Summary

None. The feature adds no stored data.

## Component Interactions

```mermaid
flowchart LR
    A[ravintio-validate-and-accept] -->|commits reports| B[plan/current]
    C[resume-detect.mjs] -->|reads| B
```

## Test impact

<!-- rule: piv-template-test-impact-table -->
| Cause | Test | Unit |
|-------|------|------|
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U-001, U-002, U-003 |
| Output order: a new line after `last phase` | `test-0000243-req-001-002-006-resume-detect.sh` (the `12 last phase` and order checks) | U-001 |
| Output order: a new line after `last phase` | `test-0000556-req-001-unfinished-step-finding.sh` | U-001 |
| Skill-text budget: validate `SKILL.md` line cap | `test-0000391-req-008-standard-text.sh` (200 lines) | U-002 |
| Skill-text budget: skill loop suites | `test-0000151-req-008-quiet-test-output.sh` (no new command, none found) | U-002 |
| Anchor edit: a new anchor in the validate skill | `test-0000245-req-003-004-repo-skills-and-size-cap.sh` | U-002 |
| Reference file edit: the resume reference | `test-0000151-req-011-orchestrator-references-split.sh` | U-003 |
| Reference file edit: the resume reference | `test-0000243-req-005-short-rule.sh`, `test-0000009-rail-tightening.sh`, `test-0000042-req-003-run-mode-resume.sh` | U-003 |
| Fixture-pinned line | none found | U-003 |
| New test file | `test-0000164-req-008` style test, and the source copy under `src/ravintio-zero/tests/` | U-001, U-002, U-003 |
| Backlog entry id 0000595 | none found | U-001 |

None of these tests has a file of the same name in `ravintio-zero/tests/regression/`.

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `ravintio-zero/scripts/resume-detect.mjs` | bd97ddac | U-001 |
| `src/ravintio-zero/scripts/resume-detect.mjs` | bd97ddac | U-001 |
| `ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md` | 7647056e | U-002 |
| `src/ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md` | 7647056e | U-002 |
| `ravintio-zero/skills/ravintio-orchestrator/references/orchestrator-resume-detection.md` | bd97ddac | U-003 |
| `src/ravintio-zero/skills/ravintio-orchestrator/references/orchestrator-resume-detection.md` | bd97ddac | U-003 |
| `docs/architecture-overview.md` | 6792624b | U-004 |
| `ravintio-zero/tests/test-0000635-req-001-p3-report-finding.sh` | new | U-001 |
| `ravintio-zero/tests/test-0000635-req-002-p3-commit-rule.sh` | new | U-002 |
| `ravintio-zero/tests/test-0000635-req-003-resume-reference.sh` | new | U-003 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-001 | none | `ravintio-zero/scripts/resume-detect.mjs`, `src/ravintio-zero/scripts/resume-detect.mjs`, `ravintio-zero/tests/test-0000635-req-001-p3-report-finding.sh`, `src/ravintio-zero/tests/test-0000635-req-001-p3-report-finding.sh` | 1 | none | none |
| U-002 | none | `ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md`, `src/ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md`, `ravintio-zero/tests/test-0000635-req-002-p3-commit-rule.sh`, `src/ravintio-zero/tests/test-0000635-req-002-p3-commit-rule.sh` | 1 | none | none |
| U-003 | none | `ravintio-zero/skills/ravintio-orchestrator/references/orchestrator-resume-detection.md`, `src/ravintio-zero/skills/ravintio-orchestrator/references/orchestrator-resume-detection.md`, `ravintio-zero/tests/test-0000635-req-003-resume-reference.sh`, `src/ravintio-zero/tests/test-0000635-req-003-resume-reference.sh` | 1 | none | none |
| U-004 | U-001, U-002, U-003 | `docs/architecture-overview.md` | 2 | The docs unit describes what the other units built | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | The three P3 reports are the only P3 files | The finding misses a report |
| A-002 | `git status --porcelain` shows an untracked report as `??` | A staged report goes unreported |

## Open Questions

None.
