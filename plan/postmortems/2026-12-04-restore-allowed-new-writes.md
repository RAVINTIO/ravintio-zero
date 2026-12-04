---
title: "Postmortem: 2026-12-04 - Subshell restore allowed new writes"
summary: "A second security review found shell forms that the gate-write subshell restore allowed and the earlier hook blocked."
status: "open"
---
# Postmortem: 2026-12-04 - Subshell restore allowed new writes

> Path: `plan/postmortems/2026-12-04-restore-allowed-new-writes.md`. Written by `ravintio-postmortem`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Trigger:** P2 self-correction
**Feature:** 0000643-langfuse-skill-evaluation
**Date:** 2026-12-04

## Summary

The P3 security review found three groups of commands that the subshell restore newly allowed. It also found gaps in the server address check, the child environment, and the upload success check. The requirement said that the change widens nothing.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-11-30T09:20:44Z | The first guard rework landed with tests for the reported forms | Commit 3cbb2452 |
| 2026-12-04T03:57:19Z | P3 reopened with the full suite and a security review | `plan/current/build-log.md`, line `Rerun from` under P3 |
| 2026-12-04T04:04:00Z | The review reported new passes F-06 to F-08 | `plan/current/security-report.md`, findings table |

First missed chance to catch it: the first rework. It added tests for the reported forms and no test that compares the new result with the old one.

## 5 whys

1. The changed hook allowed commands that the earlier hook blocked.
2. The tokenizer reads some `)` characters as a subshell close when the shell does not.
3. The design replaced the earlier folder with a new one, so each tokenizer error could allow a write.
4. The requirement said "widen nothing", and no test or structure enforced that sentence.
5. The pack has no standard that a guard change keeps the earlier check beside the new one.

**Gap:** No standard asks a guard change to hold by construction that it only adds blocks.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Check each target in the folder with and without the restore, and fix the address, environment, and success checks | done | step 30 | `ravintio-zero/hooks/enforcement/gate-write.mjs` and `ravintio-zero/scripts/eval-langfuse/index.mjs` | The REQ-001 to REQ-007 suites of this feature | the commit that adds this record |
| preventive | Ask the plan for the bypass list of a guard change | filed | pack maintainer | `ravintio-zero/skills/ravintio-plan/SKILL.md` | A suite that checks the plan skill holds the rule | 0000701 |
| detective | none, because the P3 security review compares old and new results and found each form | none | none | none | none | none |
