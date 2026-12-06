---
title: "Build Report - 0000751-ci-runs-langfuse-client-tests"
summary: "Assessment of the run from its build log."
status: "active"
version: "0.1.0"
---
# Build Report - 0000751-ci-runs-langfuse-client-tests

**Run speed:** standard

## Phases

| Phase | Agents | Tier | Wall clock (minutes) |
|-------|--------|------|----------------------|
| P0 Discovery | 0 | primary | 2 |
| P1 Plan | 0 | primary | 1 |
| P2 Implement | 0 | primary | 117 |
| P3 Validate and Accept | 1 | sonnet | 2 |
| P4 Ship | 0 | primary | 1 when the log closed, before the CI wait and the base merge |

## Parallelism

P2 ran three inline units in order, because each unit depends on the one before it. The baseline run overlapped P0 to P2. The docs edit subagent ran alone in P3.

## Self-corrections

One. REQ-001 needed one rework. The new job named `eval-run`, and `test-0000642-req-001-002-runner.sh` bans that text in any workflow. The full suite found it, and the fix cost a second full run. The plan could have avoided it. The postmortem records the gap.

## Suggestions

- P1: the Test impact scan for a workflow edit should grep the tests for each name the edit adds. Backlog entry 0000811 files this.
- P2: the step waited about 40 minutes for the baseline run to end before it started the first full run. A start of the full run during the baseline window would save that time.

## Other events

- The PR conflicted with the initiative branch after steps 4, 16, and 17 merged. The step merged the initiative branch, renumbered ADR 0389 to 0392 and backlog entry 0000802 to 0000812, and rebuilt the backlog index.
- The strict-mode hook asked for an ack file after the first background task event. The step wrote `plan/.orchestrator-ack`.
- The longest CI run took 417 seconds, 3 seconds below the 420 second threshold.

## Postmortems

- `plan/postmortems/2026-12-06-workflow-edit-missed-a-text-ban.md`

## Inherited failures

Inherited failures: none

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 1 (REQ-001) | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 417 (run 47610005079) | 420 | ok |

Breaches: 0. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | inline | 2 | 0 |
| docs | inline | 1 | 0 |
| unclassified | unclassified | 0 | 1 |

Retrospective: plan/retrospectives/0000751-ci-runs-langfuse-client-tests-2026-12-06.md
