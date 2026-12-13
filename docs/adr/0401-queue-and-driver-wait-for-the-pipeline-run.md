---
title: "ADR 0401: The queue and the driver wait for the pipeline run"
summary: "The merge queue and the driver call pipeline-wait.mjs after their check wait, so a partial check list never passes."
status: "accepted"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0401 - The queue and the driver wait for the pipeline run

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000880-closing-push-waits-for-the-pipeline-run
**Component:** ravintio-zero
**File:** `docs/adr/0401-queue-and-driver-wait-for-the-pipeline-run.md`
**Date:** 2026-12-13

## Context

ADR-0392 made a step wait for the pipeline run of its PR head. The merge queue and the driver still judge the listed checks only. After a version push, GitHub can list the early checks first. The pipeline run lists its jobs later. A partial list can then pass.

## Decision

`waitForChecks` in `merge-queue.mjs` and `greenArchivedPr` in `initiative-run.mjs` run `pipeline-wait.mjs` with the head branch and commit after their check wait. Only exit 0 passes. Tests replace the script path with `MQ_PIPELINE_WAIT_BIN` or `RAVINTIO_PIPELINE_WAIT_BIN`. The driver waits at most 60 seconds.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Read `gh run list` inside each script | No child process | Two copies of the judging code | A copy drifts from `pipeline-wait.mjs` |
| Wait in the step only | Nothing to change | The queue merges a head that the step never saw | The gap stays |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | Two scripts call the wait. Each queue suite sets a stub. |

## Consequences

**Positive:**
- A queue merge and a driver queue both need a finished pipeline run.
- One script judges runs.

**Negative:**
- The queue and the driver spawn one more process.
- Each queue suite needs a stub.

**Risks:**
- The driver waits up to 60 seconds for one PR.

## Related ADRs

- ADR-0392 - extends

## Supersedes

- None.
