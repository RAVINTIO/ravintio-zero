---
title: "Execution Plan - P0 start order and baseline timing"
summary: "Four units that fix the P0 start order, check run files and suite lines, and read a CI baseline."
status: "active"
version: "0.1.0"
---
# Execution Plan - P0 start order and baseline timing

> Every requirement traces to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000895-p0-start-order-and-baseline-timing
**Version:** 0.224.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-run-file-write-order.md](requirements/req-001-run-file-write-order.md) | Sentinel and run files each get their own Write call |
| [req-002-run-file-check.md](requirements/req-002-run-file-check.md) | Check 15 ties `Run mode:` and `Run speed:` lines to run files |
| [req-003-suite-run-log-lines.md](requirements/req-003-suite-run-log-lines.md) | `Suite run:` line rule, ship comparison, and check 16 |
| [req-004-ci-baseline.md](requirements/req-004-ci-baseline.md) | CI log input for `baseline-failures.mjs` and the CI route text |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Compatibility | Every existing suite for the edited files passes | 0 new failures against the baseline | `baseline-failures.mjs check` |
| NFR-002 | Size | Skill text stays within the line cap | 1720 lines or fewer for `skills/*/SKILL.md` | `cat ravintio-zero/skills/*/SKILL.md | wc -l` |

## API Summary

No API.

## Data Model Summary

No data model.

## Component Interactions

```mermaid
flowchart LR
    A[P0 start actions] -->|writes run files| B[build log]
    B -->|read by| C[build-log-check.mjs]
    D[CI log] -->|read by| E[baseline-failures.mjs]
```

## Test impact

Free lines under the cap: 151 of 1720. The plan adds no `SKILL.md` line.

<!-- rule: piv-template-test-impact-table -->
| Cause | Test | Unit |
|-------|------|------|
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | u3 |
| Reference file edit (orchestrator) | `test-0000151-req-011-orchestrator-references-split.sh`, skill cap 9000 bytes and boot cap 4000 bytes | u3 |
| Rule edit `p0-start-sentinel` | `test-0000631-req-001-sentinel-own-call.sh`, `test-0000632-req-001-design-first-root-paths.sh` | u3 |
| Rule edit `p0-start-baseline` | `test-0000557-req-001-safe-suite-wait.sh`, `test-0000626-req-001-baseline-timeout.sh`, `test-0000633-req-001-monitor-expiry-rearm.sh`, `test-0000634-req-002-phase-text.sh` | u3 |
| Rule edit `piv-p3-test-step` | `test-0000634-req-002-phase-text.sh` | u3 |
| Script edit `build-log-check.mjs` | `test-0000248-req-002-build-log-wall-clock-check.sh`, `test-0000358-req-002-003-build-log-checks.sh`, `test-0000617-req-004-clean-log-passes.sh`, `test-0000746-req-001-check-13-range.sh` | u1 |
| Script edit `baseline-failures.mjs` | `test-0000385-req-002-baseline-failures.sh`, `test-0000390-req-002-baseline-ratchet.sh` | u2 |
| New test file | `test-0000164-req-008-no-process-substitution-loops.sh`, `test-0000314-req-003-suite-keeps-step-logs.sh`, source copy under `src/ravintio-zero/tests/` | u1, u2, u3 |
| Anchor edit | no new anchor, so no byte cap suite changes | u3 |
| Backlog entry id | `test-0000005-pack-governance.sh` and `test-0000010-pack-quality-improvements.sh` match some entry ids. Run both after the pull-in. | u3 |
| Regression copies | none found for the listed names | none |
| Living doc `docs/how-zero-works.md` | `docs-check.mjs ship`, `how-zero-works-trace.tsv`, limits of 800 words and 30 list items | u4 |

## Branch-point reads

Read from `origin/initiative/0000876-full-open-backlog` on 2026-12-15.

| File | Commit read | Unit |
|------|-------------|------|
| `ravintio-zero/scripts/build-log-check.mjs` | 121914c1 | u1 |
| `ravintio-zero/scripts/baseline-failures.mjs` | bd2e8778 | u2 |
| `ravintio-zero/skills/ravintio-orchestrator/references/orchestrator-p0-start-actions.md` | 9618ce10 | u3 |
| `ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md` | 826146d4 | u3 |
| `ravintio-zero/skills/ravintio-ship/references/ship-steps.md` | 0d90ea72 | u3 |
| `docs/how-zero-works.md` | 3e660418 | u4 |
| `ravintio-zero/tests/test-0000895-req-002-003-build-log-checks.sh` | new | u1 |
| `ravintio-zero/tests/test-0000895-req-004-ci-baseline.sh` | new | u2 |
| `ravintio-zero/tests/test-0000895-req-001-p0-text.sh` | new | u3 |

## Concurrency plan

Each unit edits files that a later unit reads or shares, and the agent runs them inline, so each unit gets its own batch.

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| u1 | none | `scripts/build-log-check.mjs`, `tests/test-0000895-req-002-003-build-log-checks.sh`, in both trees | 1 | Inline units each need their own RED time | none |
| u2 | u1 | `scripts/baseline-failures.mjs`, `tests/test-0000895-req-004-ci-baseline.sh`, in both trees | 2 | Inline units each need their own RED time | none |
| u3 | u2 | `orchestrator-p0-start-actions.md`, `ravintio-validate-and-accept/SKILL.md`, `ship-steps.md`, `tests/test-0000895-req-001-p0-text.sh`, in both trees | 3 | The text names the checks that u1 and u2 build | none |
| u4 | u3 | `docs/how-zero-works.md`, `tests/fixtures/how-zero-works-trace.tsv` | 4 | The doc reflects the final text | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Ship runs `build-log-check.mjs` before the archive removes the run files | Check 15 reports a false gap |
| A-002 | A CI log line starts with an ISO-8601 timestamp and one space | The CI route fails and the step runs the suite locally |

## Open Questions

None.
