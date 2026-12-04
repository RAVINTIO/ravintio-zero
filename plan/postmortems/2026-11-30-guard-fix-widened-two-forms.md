---
title: "Postmortem: 2026-11-30 - Guard fix widened two forms"
summary: "A blameless record of why the gate-write subshell fix and the runner key handling reached P3 with gaps that the plan and tests did not list."
status: "open"
---
# Postmortem: 2026-11-30 - Guard fix widened two forms

> Path: `plan/postmortems/2026-11-30-guard-fix-widened-two-forms.md`. Written by `ravintio-postmortem`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Trigger:** P2 self-correction
**Feature:** 0000643-langfuse-skill-evaluation
**Date:** 2026-11-30

## Summary

The P3 security review found three Medium findings after P2 passed every test. The `gate-write` subshell fix passed a `case` form that the old hook blocked, and checked a redirect after `)` in the wrong folder. The runner passed the Langfuse keys to the child `claude` process. The rework cost one P3 cycle.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-11-30T08:18:10Z | The `gate-write` unit reached GREEN with tests for three subshell forms | `plan/current/build-log.md`, line `GREEN: U-005` |
| 2026-11-30T09:10:02Z | P2 closed with the full suite green | `plan/current/build-log.md`, line `Complete: P2` |
| 2026-11-30T09:15:03Z | The security review reported S-001, S-002, and S-004 as Medium | `plan/current/security-report.md`, findings table |
| 2026-11-30T09:16:10Z | The rework cycle started | `plan/current/build-log.md`, lines `Rework: REQ-005`, `Rework: REQ-002`, `Rework: REQ-001` |
| 2026-11-30T09:20:44Z | Both fixes landed with new tests | Commits 3cbb2452 and 7adcf878 |

First missed chance to catch it: the P1 plan. It listed no bypass forms for a requirement that changes a guard.

## 5 whys

1. The `gate-write` fix passed a command that the old hook blocked, because a `case` pattern `)` popped the saved folder.
2. No test covered a `case` pattern, because the acceptance criteria named only three subshell forms.
3. The requirement named only three forms, because the plan skill asks for no list of bypass forms for a guard change.
4. The runner passed the keys to the child process for the same reason: no criterion asked what the child process inherits.
5. The P2 tests check only the listed forms. Only the P3 security review looks for forms that the plan omitted.

**Gap:** The plan skill and the requirement template ask for no bypass list on a guard change. They also ask for no exposure list on a secret.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Fix S-001, S-002, and S-004 with tests for the `case` form, the redirect form, and the child environment | done | step 30 | `ravintio-zero/hooks/enforcement/gate-write.mjs` and `ravintio-zero/scripts/eval-run.mjs` | `test-0000643-req-005-gate-write-subshell.sh` and `test-0000643-req-004-no-key.sh` | 3cbb2452 and 7adcf878 |
| preventive | Ask the plan skill for a bypass list on a guard change and an exposure list on a secret | filed | pack maintainer | `ravintio-zero/skills/ravintio-plan/SKILL.md` | A suite that checks the plan skill holds the rule | 0000701 |
| detective | none, because the P3 security review already looks for these forms and found all three | none | none | none | none | none |
