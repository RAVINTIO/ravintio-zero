---
title: "ADR 0407: Chart checks are standards rules"
summary: "Four chart checks join the roadmap standards as anchored rules. No script or hook changes, and the queue stop for list conflicts stays."
status: "accepted"
component: "ravintio-zero"
version: "0.1.0"
feature: "0000898-chart-checks"
---
# ADR-0407 - Chart checks are standards rules

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000898-chart-checks
**Component:** ravintio-zero
**File:** `docs/adr/0407-chart-checks-are-standards-rules.md`
**Date:** 2026-12-15T08:58:00Z

## Context

Four steps in other repos stopped or conflicted because Chart took an answer with no check. A pre-approved path held the wrong content. A new key clashed with an existing binding. A listed Go package imported a module that `go.sum` lacks. Two steps in different lanes forced the same doc edit.

Chart is a coaching procedure that the agent follows from `roadmap-standards.md`. Entry 0000792 also offers a queue that resolves a list conflict. The chart row for step 22 keeps the queue stop.

## Decision

Add each check as an anchored rule in the section of the standards that owns the topic.

- `rm-decisions-path-check` in Chart-time decisions.
- `rm-chart-binding-check` in I-A Chart.
- `rm-dependency-module-check` in Chart-time dependency approval.
- `rm-lanes-doc-globs` in Chart-time lanes.

The checks add chart text only. They change no script, hook, or `SKILL.md`.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| A script that runs each check | Runs the same way each time | Needs a new script, tests, and a hook change | Chart is a coaching procedure with the human present |
| A queue that resolves a list conflict | Clears a conflict after it happens | Widens a guard that the queue stop enforces | The chart row keeps the queue stop |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | `roadmap-standards.md` gains four rules. `docs/how-zero-works.md` gains one line. |

## Consequences

**Positive:**
- Chart finds each problem while the human is present.
- No script, hook, or skill line changes.

**Negative:**
- A check depends on the agent that charts, so a skipped step goes unseen.
- The standards file grows by four rules.

**Risks:**
- A new anchor splits an existing rule. The pinning suites catch it in P2.

## Related ADRs

- ADR-0405 - related-to: it also takes the option that widens no check.

## Supersedes

- none

## Superseded By

- none
