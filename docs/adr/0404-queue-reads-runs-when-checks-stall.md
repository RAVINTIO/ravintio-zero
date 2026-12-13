---
title: "ADR 0404: The queue reads runs when checks stall"
summary: "When no check appears or a check stays pending, the queue reads the workflow runs of the head commit and acts once."
status: "accepted"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0404 - The queue reads runs when checks stall

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000881-queue-check-reads-and-recovery
**Component:** ravintio-zero
**File:** `docs/adr/0404-queue-reads-runs-when-checks-stall.md`
**Date:** 2026-12-13

## Context

GitHub held the CI runs of a version commit in `queued` for 4.5 hours. No check appeared, and the queue stopped after 600 seconds. An empty commit started new runs at once. In a second case a check stayed `pending` after its run completed.

## Decision

The queue lists the runs of the head commit with `gh run list --commit`. If every run reads `queued`, it pushes one empty commit and waits again, once. If a listed check stays `pending` past `MQ_PENDING_MS` and every run is `completed` with `success`, it counts the checks as passed. The pipeline wait still runs.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| `gh run rerun` | No new commit | GitHub refused it for held runs | It fails in the case that matters |
| Stop and ask the human | No code | The initiative halts | It keeps the stop the entry reports |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | `merge-queue.mjs` gains two reads of run state |

## Consequences

**Positive:**
- The queue recovers from two stalls with no human.

**Negative:**
- The queue adds one commit to a step branch after a held run.

**Risks:**
- A conclusion read could pass early. The pipeline wait and the all-runs rule limit it.

## Related ADRs

- ADR-0311 - extends
- ADR-0401 - related-to

## Supersedes

- None

## Superseded By

- None
