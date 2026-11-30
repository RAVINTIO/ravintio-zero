---
title: "ADR 0370: Retrospective in every step and a ready read-back"
summary: "Ship writes a record in each initiative step, delivery lists gaps, and the ready helper reads its file back."
status: "accepted"
component: "ravintio-zero"
version: "0.1.0"
feature: "0000657-retrospective-in-every-step"
---
# ADR-0370 - Retrospective in every step and a ready read-back

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000657-retrospective-in-every-step
**Component:** ravintio-zero
**File:** `docs/adr/0370-retrospective-check-and-ready-read-back.md`.
**Date:** 2026-11-30

## Context

Ship accepted `Retrospective: none`, so a consumer step shipped with no record. The initiative retrospective then lacked that step. A step session also replied `Ready:` with no `ready` file. That stopped the driver for about five hours.

## Decision

Ship in an initiative step writes a record, and stops with `Blocked:` if the skill writes none. Outside an initiative, `none` needs a reason. A new script, `initiative-retro-check.mjs`, lists each step with no record, and I-E Delivery reports the gaps without blocking. `initiative-ready.mjs --pr` reads the file back and prints `Ready:` only if it holds the PR number. Ship and I-D Advance state that `ready` is the last action.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| A hook that rejects a `Ready:` reply with no file | Catches every cause | Needs the reply writing hook, which is not built | Deferred to a backlog entry |
| Block delivery on a gap | No gap ships | A late record can never fix an old step | A report shows the gap and costs less |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | The ship skill, the roadmap standards, `initiative-ready.mjs`, and the new check script change in both trees. |

## Consequences

**Positive:**
- Each initiative step has a record, so the initiative retrospective sees every step.
- A step cannot reply `Ready:` unless the file holds the PR number.

**Negative:**
- A short step spends time on a record.
- The helper fails a step on a read-back error that a retry might clear.

**Risks:**
- Pins on the old ship rule text fail until U3 updates them.

## Related ADRs

- ADR-0304 - extends
- ADR-0264 - extends

## Supersedes

- None.

## Superseded By

- None.
