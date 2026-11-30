---
title: "ADR 0368: Activation waits for the first CI check"
summary: "initiative-activate.mjs polls until the activation PR shows a check and stops with Blocked if none appears."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
feature: "0000659-activate-waits-for-first-check"
---
# ADR-0368 - Activation waits for the first CI check

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000659-activate-waits-for-first-check
**Component:** ravintio-zero
**File:** `docs/adr/0368-activate-waits-for-first-check.md`.
**Date:** 2026-11-30

## Context

`initiative-activate.mjs` opens the activation PR and runs `gh pr checks --watch` at once. If GitHub lists no check yet, or CI fails to start, the watch can return before any check runs. The script then merges and prints `Complete`. A consumer repo met this on its activation PR, and a CI start failure went unseen.

## Decision

After the script opens or reuses the PR, it polls `gh pr checks {n} --json name --jq length` until the count is at least 1. `RAVINTIO_ACTIVATE_CHECK_POLL` sets the gap in seconds, default 5. `RAVINTIO_ACTIVATE_CHECK_WAIT` sets the limit in seconds, default 120. A failed poll counts as no check. If the limit passes with no check, the script prints `I-B Activate: Blocked:` with the PR number and the limit, exits 1, and merges nothing. A rerun resumes at the PR step. The same rule already governs I-D Advance (`rm-advance-poll`).

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Rely on `gh pr checks --watch` alone | No change | Returns early when no check exists | It is the defect |
| Read the PR `statusCheckRollup` | One call | A new field to parse and fake in tests | `--json name` matches the I-D Advance poll |
| Fixed sleep before the watch | Small change | Fails on a slow start and wastes time on a fast one | A poll adapts to both |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | `initiative-activate.mjs` and the `coord-activate-command` rule change. |

## Consequences

**Positive:**
- A CI start failure on the activation PR stops the script before the merge.
- The coordinator reads the cause in one `Blocked:` line.

**Negative:**
- A CI start slower than 120 seconds blocks a valid activation until the coordinator raises the limit and reruns.

**Risks:**
- Two existing suites fake `gh` with no check. The step updates both fakes.

## Related ADRs

- ADR-0296 - extends

## Supersedes

- None.

## Superseded By

- None.
