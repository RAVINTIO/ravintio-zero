---
title: "ADR 0374: Local skill evaluation suite"
summary: "A local runner drives three fixed briefs through the pipeline and scores each from workflow metrics, never in CI."
status: "accepted"
component: "ravintio-zero"
version: "0.1.0"
feature: "0000642-skill-evaluation-suite"
---
# ADR-0374 - Local skill evaluation suite

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000642-skill-evaluation-suite
**Component:** ravintio-zero
**File:** `docs/adr/0374-local-skill-evaluation-suite.md`.
**Date:** 2026-11-30

## Context

A skill edit has no before-and-after score. Backlog entry 0000174 asks for a runner over fixed briefs. A run needs paid `claude -p` calls, which count as a new service. The chart of initiative 0000613 decided that the runner runs locally on request. It never runs in CI, and it uses the maintainer's Claude account.

## Decision

`ravintio-zero/scripts/eval-run.mjs` clones the repo once for each fixed brief and runs the `claude` command in the clone. It scores the run from `workflow-metrics.mjs`. The score is 100 minus 20 for each breach, with a floor of 0. A failed run scores 0.

The runner exits 2 when the environment sets `CI` or `GITHUB_ACTIONS`. It also exits 2 when the maintainer omits `--yes`. No workflow job runs it.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Run the suite in CI | Runs on every change | Spends model calls on a shared account | The chart decision bars it |
| Score by test pass count of the built feature | Measures output quality | Needs a test harness per brief | Metrics already exist and cost nothing |
| Run in the live repo | No clone | A run could change the repo | A clone keeps the repo clean |

## Consequences

- Positive: a skill change shows a score before and after, and CI spends no model calls.
- Negative: each run costs paid calls and takes as long as the model takes.
- Negative: the score tracks workflow breaches and not the quality of the built feature.
