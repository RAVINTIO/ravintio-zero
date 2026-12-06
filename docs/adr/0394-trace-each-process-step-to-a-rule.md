---
title: "ADR 394: Trace each process step to a rule"
summary: "A tab-separated trace maps each doc step to one rule anchor, and a suite checks both hashes."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0394 - Trace each process step to a rule

**Feature:** 0000753-trace-process-reference
**Component:** ravintio-zero
**File:** `docs/adr/0394-trace-each-process-step-to-a-rule.md`
**Date:** 2026-12-06

## Context

`docs/how-zero-works.md` lists 59 steps. A first draft passed its suite with 8 steps that the sources did not support. No check compares a step with a rule.

## Decision

A tab-separated file, `ravintio-zero/tests/fixtures/how-zero-works-trace.tsv`, holds one row for each step. A row names the list, the step number, one rule anchor, a hash of the step sentence, and a hash of the rule text. The helper `ravintio-zero/tests/helpers/process-trace.mjs` checks the rows and records new hashes. A suite runs the check. A step with no rule gets an anchor on the rule it describes, or leaves the doc.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Anchors inside the doc | One file to read | The doc then holds comments, and its suite bans non-step lines | It breaks the doc shape |
| Check anchors only | No hashes to record | A reworded rule passes while the step goes stale | The entry asks to fail on a rule change |
| A new pack script | Reusable in installs | The doc exists only in this repo | The helper sits with the tests |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | One fixture, one helper, one suite, and added anchors |

## Consequences

**Positive:**
- An unsupported step fails a suite.

**Negative:**
- A rule edit that a step names needs a review and a `record` run.

**Risks:**
- A maintainer runs `record` with no review.

## Related ADRs

None.
