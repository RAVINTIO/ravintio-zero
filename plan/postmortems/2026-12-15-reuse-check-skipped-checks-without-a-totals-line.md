---
title: "Postmortem: 2026-12-15 - Reuse check skipped checks without a totals line"
summary: "A blameless record of why a gap in the new suite-reuse summary check reached the P3 security review."
status: "closed"
---
# Postmortem: 2026-12-15 - Reuse check skipped checks without a totals line

> Path: `plan/postmortems/2026-12-15-reuse-check-skipped-checks-without-a-totals-line.md`. Written by `ravintio-postmortem`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Trigger:** P2 self-correction
**Feature:** 0000894-docs-pass-and-validate-order
**Date:** 2026-12-15

## Summary

The new `finalSummary` function in `suite-reuse.mjs` returned only the exit line when no line began with the totals text. The new summary checks then passed with nothing to check. The P3 security review found it before ship, so no run reused a bad output.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-15T07:05:00Z | The step built `finalSummary` and its tests for REQ-004. | commit `0000894: Harden the suite reuse check` |
| 2026-12-15T07:45:00Z | The security review reported finding S-001. A bare carriage return passed the whole-text totals check but not the per-line search. | `plan/current/security-report.md`, S-001 |
| 2026-12-15T07:46:24Z | The step added a failing test, then refused an output with no totals line of its own. | commit `0000894: Refuse an output with no totals line of its own` |

First missed chance to catch it: the P2 tests for REQ-004. They used outputs that always held a line-start totals text, so the missing-start case had no test.

## 5 whys

1. The check passed an output with no summary block to check.
2. `finalSummary` kept a start index of -1 when no line matched, and `slice(-1)` returned the exit line.
3. The whole-text totals test and the per-line search used different line splits, so they disagreed on a carriage return.
4. The plan listed acceptance criteria for the summary content, and none for a missing or hidden totals line.
5. The plan rules have no prompt to test the absent-input case of a new parser. The P3 security review caught it instead.

**Gap:** The plan skill asks for a sample of host output (`plan-input-sample`). It does not ask for a test of an absent marker.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Refuse an output with no totals line of its own, with a carriage return test | done | step 18 | `src/ravintio-zero/scripts/suite-reuse.mjs` | `test-0000894-req-004-005-suite-reuse-gaps.sh` | fd432ebc |
| preventive | none, because one case does not justify a new plan rule. The next occurrence files it | none | none | none | none | none |
| detective | none, because the P3 security review already caught this case | none | none | none | none | none |
