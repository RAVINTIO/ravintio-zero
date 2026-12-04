---
title: "ADR 0365: Baseline command key in product.yml"
summary: "product.yml holds an optional baselineCommand key, and one script prints it for P0, P2, and P3."
status: "accepted"
component: "ravintio-zero"
version: "0.1.0"
feature: "0000634-fast-baseline-command"
---
# ADR-0365 - Baseline command key in product.yml

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000634-fast-baseline-command
**Component:** ravintio-zero
**File:** `docs/adr/0365-baseline-command-key.md`.
**Date:** 2026-11-29

## Context

P0 runs the pack suite for the baseline. A consumer with 425 suites spent about 2 hours on it, and CI did not run it. Entry 0000603 asks for a named command.

## Decision

`product.yml` takes an optional `baselineCommand` string. `baseline-command.mjs` prints it, or prints the pack suite command when the key is absent. A blank value exits 1, and P0 then runs the pack suite. P0, P2, and P3 run the printed command.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| A repo instruction file | No new key | Free text, so no script can read it | A script needs a fixed key |
| An environment variable | No file edit | The value is not tracked, so a resumed session loses it | Cross-session continuity |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | New script, edited phase text, edited template |

## Consequences

**Positive:**
- A consumer repo runs its CI list as the baseline.
- A resumed session reads the same value from a tracked file.

**Negative:**
- A named command can skip checks that the pack suite ran.

**Risks:**
- A wording edit can break a suite that pins the baseline text.

## Related ADRs

- ADR-0356 - extends

## Supersedes

- None

## Superseded By

- None
