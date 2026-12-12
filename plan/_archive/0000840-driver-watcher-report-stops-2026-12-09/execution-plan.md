---
title: "Execution Plan - Driver and watcher report every stop and suite"
summary: "Units, test impact, and concurrency for the step 21 changes."
status: "active"
version: "0.1.0"
---
# Execution Plan - Driver and watcher report every stop and suite

> Every requirement traces to a user story or acceptance criterion.

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000840-driver-watcher-report-stops
**Version:** 0.210.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-status-stopped-step.md](requirements/req-001-status-stopped-step.md) | Status prints a stopped step |
| [req-002-status-recorded-stop.md](requirements/req-002-status-recorded-stop.md) | Status lists the recorded stop |
| [req-003-heartbeat-last-event.md](requirements/req-003-heartbeat-last-event.md) | Heartbeat quotes the last event |
| [req-004-heartbeat-running-suite.md](requirements/req-004-heartbeat-running-suite.md) | Heartbeat flags a running suite |
| [req-005-stop-before-build-log.md](requirements/req-005-stop-before-build-log.md) | A stop before the build log reaches the driver and watcher |
| [req-006-wait-exits-on-conflict.md](requirements/req-006-wait-exits-on-conflict.md) | The wait exits 2 on a conflicting PR |
| [req-007-stop-record-hardening.md](requirements/req-007-stop-record-hardening.md) | Findings S-001, S-003, S-005, and S-006 |
| [req-008-resume-and-binding.md](requirements/req-008-resume-and-binding.md) | Findings S-002 and S-004 |
| [req-009-suite-slots.md](requirements/req-009-suite-slots.md) | A step waits for a suite slot |
| [req-010-resolver-both-sides.md](requirements/req-010-resolver-both-sides.md) | The resolver keeps both sides of a doc section |
| [req-011-resolver-component-yml.md](requirements/req-011-resolver-component-yml.md) | The resolver handles version and list fields |
| [req-012-resolver-exact-paths.md](requirements/req-012-resolver-exact-paths.md) | The resolver matches exact paths |
| [req-013-resolver-list-empty.md](requirements/req-013-resolver-list-empty.md) | The shared doc list holds only approved files |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Performance | Each new suite runs fast | under 20 seconds | suite timing |

## API Summary

None. The feature adds no endpoint.

## Data Model Summary

| Entity | Owner Component | Key Fields | Relationships |
|--------|----------------|------------|--------------|
| Stop record | ravintio-zero | featureId, line, resolved, logTime | One record for each step |
| Suite slot | ravintio-zero | process id | One lock file for each running suite |

## Component Interactions

```mermaid
flowchart LR
    A[initiative-run.mjs] -->|writes| B[stop record]
    C[initiative-status.mjs] -->|reads| B
    D[initiative-watch.mjs] -->|reads| B
    E[clean-clone-test.mjs] -->|takes| F[suite slot]
```

## Units

| Unit | Requirements | Work |
|------|--------------|------|
| status | REQ-001, REQ-002 | `initiative-status.mjs` and its suites |
| watcher | REQ-003, REQ-004, the watcher half of REQ-005 | `initiative-watch.mjs`, the stale rule in the initiative skill, and suites |
| driver | REQ-005 driver half, REQ-007, REQ-008 | `initiative-run.mjs`, `step-stops.mjs`, the P0 reference, and suites |
| wait | REQ-006 | `pipeline-wait.mjs`, the ship skill, and suites |
| resolver | REQ-010 to REQ-013 | `shared-doc-resolver.mjs`, `shared-files.mjs`, and suites |
| slots | REQ-009 | `clean-clone-test.mjs`, `initiative-chart.mjs`, and suites |
| standards-text | REQ-001 to REQ-009 | `roadmap-standards.md` and the initiative template |
| living-docs | all | `docs/` and the manifests |

Each unit mirrors its `src/ravintio-zero/` edits to `ravintio-zero/`. A unit dispatches to its own agent with its own `RED:` time. Step 20 showed that units sharing a `RED:` time block ship.

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Output order (status lines) | `test-0000450-req-001-status-script.sh`, `test-0000450-req-004-report-format.sh`, `test-0000379-req-006-watcher.sh`, `test-0000555-req-001-pause-records.sh`, `test-0000581-req-001-004-cleanup-script.sh`, `test-0000491-req-001-chain-ranking.sh`, `test-0000493-req-001-003-handoff.sh` | status |
| Output order (heartbeat) | `test-0000354-req-005-watcher-wait.sh`, `test-0000379-req-006-watcher.sh`, `test-0000450-req-002-watcher-events.sh`, `test-0000622-req-003-watcher-own-build-log.sh`, `test-0000735-req-001-watcher-events.sh` | watcher |
| Output order (wait exits) | `test-0000748-req-001-002-pipeline-wait.sh`, `test-0000748-req-003-005-006-text.sh`, `test-0000748-req-003-activate-wait.sh` | wait |
| Driver stop logic | `test-0000737-req-001-live-stop.sh`, `test-0000737-req-002-uncounted-resume.sh`, `test-0000507-req-001-hook-check.sh` | driver |
| Shared file resolver | `test-0000456-req-001-shared-files.sh`, `test-0000456-req-001-queue-resolves.sh`, `test-0000456-req-002-overlap-check.sh`, `test-0000481-req-001-regenerate.sh`, `test-0000545-req-002-queue-resolves-feature-id.sh`, `test-0000616-req-001-002-living-docs.sh`, `test-0000464-req-001-002-queue-branches.sh` | resolver |
| Clean-clone run | `test-0000385-req-003-clean-clone.sh`, `test-0000747-req-003-suite-reuse.sh` | slots |
| Chart field | `test-0000379-req-001-chart-columns.sh`, `test-0000487-req-002-check-decisions.sh`, `test-0000399-req-005-plan-only-check.sh` | slots |
| Reference file edit | `test-0000151-req-011-orchestrator-references-split.sh` | driver |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | every code unit |
| Anchor edit | `wc -c` cap suites, setup render, and ratchets: read from `test-0000245-req-003-004-repo-skills-and-size-cap.sh`, `test-0000243-req-005-short-rule.sh`, `test-0000042-req-008-pack-prose.sh` | driver, watcher, wait |
| New test file | `test-0000164-req-008`, and each copy under `src/ravintio-zero/tests/` | every code unit |
| Driver header edit | `test-0000511-req-001-003-stop-summary.sh` reads a fixed line window of `initiative-run.mjs` | driver |
| Rule edit | none found yet. Each unit greps `assert_rule {id}` for an anchor it edits and logs a `Pin update:` line. | every unit that edits a rule |
| Backlog entry id | none found for the ten entries | living-docs |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/scripts/initiative-status.mjs` | 34ce4878 | status |
| `src/ravintio-zero/scripts/initiative-watch.mjs` | 590f7142 | watcher |
| `src/ravintio-zero/skills/ravintio-initiative/SKILL.md` | 03920d17 | watcher |
| `src/ravintio-zero/scripts/initiative-run.mjs` | e200633a | driver |
| `src/ravintio-zero/scripts/step-stops.mjs` | 2c6ceb21 | driver |
| `src/ravintio-zero/skills/ravintio-orchestrator/references/orchestrator-p0-start-actions.md` | 8152b965 | driver |
| `src/ravintio-zero/scripts/pipeline-wait.mjs` | 03920d17 | wait |
| `src/ravintio-zero/skills/ravintio-ship/SKILL.md` | eff4012d | wait |
| `src/ravintio-zero/scripts/shared-files.mjs` | d008242d | resolver |
| `src/ravintio-zero/scripts/shared-doc-resolver.mjs` | new | resolver |
| `src/ravintio-zero/scripts/clean-clone-test.mjs` | 3de4c5c2 | slots |
| `src/ravintio-zero/scripts/initiative-chart.mjs` | 2737bb3d | slots |
| `src/ravintio-zero/standards/roadmap-standards.md` | eff4012d | standards-text |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| status | none | `initiative-status.mjs` and `test-0000840-req-001-*`, `test-0000840-req-002-*` in both trees | 1 | none | none |
| watcher | none | `initiative-watch.mjs`, `ravintio-initiative/SKILL.md`, `test-0000840-req-003-*`, `-004-*`, and the watcher suite of REQ-005 in both trees | 1 | none | none |
| driver | none | `initiative-run.mjs`, `step-stops.mjs`, `orchestrator-p0-start-actions.md`, `test-0000840-req-005-*` (driver half), `-007-*`, `-008-*` in both trees | 1 | none | none |
| wait | none | `pipeline-wait.mjs`, `ravintio-ship/SKILL.md`, `test-0000840-req-006-*` in both trees | 1 | none | none |
| resolver | none | `shared-doc-resolver.mjs`, `shared-files.mjs`, `test-0000840-req-010-*` to `-013-*` in both trees | 1 | none | none |
| slots | none | `clean-clone-test.mjs`, `initiative-chart.mjs`, `test-0000840-req-009-*` in both trees | 1 | none | none |
| standards-text | status, watcher, driver, wait, slots | `roadmap-standards.md`, `initiative.template.md` in both trees | 2 | One file holds the text of five units | none |
| living-docs | standards-text, resolver | `docs/`, `docs/manifest/`, `plan/current/` | 3 | It records the final state | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | The stop record format of step 4 stays as it is | The status reader needs a format change |
| A-002 | `ps` lists a step's clean-clone processes | The heartbeat misses a running suite |

## Open Questions

None.
