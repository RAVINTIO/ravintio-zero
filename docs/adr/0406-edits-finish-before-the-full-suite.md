---
title: "ADR 0406: Edits finish before the full suite"
summary: "The docs edit pass and the security review end before the full suite starts, so P3 can reuse the P2 run."
status: "accepted"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0406 - Edits finish before the full suite

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000894-docs-pass-and-validate-order
**Component:** ravintio-zero
**File:** `docs/adr/0406-edits-finish-before-the-full-suite.md`
**Date:** 2026-12-15

## Context

`suite-reuse.mjs` reuses a full run only if no file outside `plan/current/` changed after it. A P3 docs edit or a security fix changes a file. P3 then runs a second full suite of 30 to 50 minutes.

## Decision

P2 runs the docs edit pass, `docs-check.mjs check`, and the suites that read each edited doc before the full suite. P3 runs the same pass, then the security review and its fixes, before it checks reuse or starts a full run. The reuse check also reads only the final summary block and ignores local git settings.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Let reuse ignore doc edits | No reorder | A doc edit can break a suite that reads it | It widens the check |
| Run the P3 suite beside the review | Faster when the review is clean | A fix leaves the run stale | The final commit has no full run |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | Two skills, one reference, and `suite-reuse.mjs` change |

## Consequences

**Positive:**
- P3 reuses the P2 run more often.
- A doc edit fails a doc suite before the full run.

**Negative:**
- A P3 run with a security fix starts its suite later.

**Risks:**
- A skill edit breaks a suite that pins its text.

## Related ADRs

- ADR-0400 - related-to
