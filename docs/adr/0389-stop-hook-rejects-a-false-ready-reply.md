---
title: "ADR 0389: The reply writing Stop hook rejects a false Ready reply"
summary: "The advisory reply hook blocks a step session stop when a Ready claim has no confirmed ready file."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0389 - The reply writing Stop hook rejects a false Ready reply

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000749-hook-rejects-ready-without-file
**Component:** ravintio-zero
**File:** `docs/adr/0389-stop-hook-rejects-a-false-ready-reply.md`
**Date:** 2026-12-06T02:24:39Z

## Context

A step session can reply `I-D Advance: Ready:` with no ready file. `initiative-ready.mjs` reads the file back, but a session can skip the helper. `check-reply-writing.mjs` is an advisory Stop hook that setup already wires.

## Decision

The hook gains one blocking check. In a step session, a Ready claim runs `initiative-ready.mjs --check`. The reply passes only on exit 0 with the confirmation line. Otherwise the hook prints a `block` decision and exits 0. It blocks each such stop, also a repeat one. The writing rules stay advisory.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| A new Stop hook | One job for each hook | New wiring in both setup scripts and their suites | The backlog entry asks to extend the reply hook |
| A warning only | No loop risk | The session ends with a false claim | The entry asks for a rejection |
| One block for each turn | No repeat | A second false claim passes | It weakens the check |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | One Stop hook can now block a step session |

## Consequences

**Positive:**
- A step session corrects a false hand-off before it ends.

**Negative:**
- A session that quotes a full Ready line with no file must reword its reply.

**Risks:**
- The hook runs in advisory mode, so a broken hook file lets the reply pass.

## Related ADRs

- ADR-0285 - extends the reply writing check
- ADR-0304 - depends on the ready helper

## Supersedes

- None
