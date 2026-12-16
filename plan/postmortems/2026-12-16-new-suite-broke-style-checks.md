---
title: "Postmortem: 2026-12-16 - New suite broke style checks"
summary: "A new suite passed its unit run and then broke two repo-wide checks."
status: "closed"
---
# Postmortem: 2026-12-16 - New suite broke style checks

**Trigger:** P2 self-correction
**Feature:** 0000901-suite-fixes
**Date:** 2026-12-16

## Summary

A new suite broke the brand guard and the `grep -q` style suite. The run needed two reworks and a second commit.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-16T02:54:15Z | Unit U-1 logged green | `plan/_archive/0000901-suite-fixes-2026-12-16/build-log.md` |
| 2026-12-16T02:54:30Z | The brand guard rejected the push | `Rework: REQ-001` line in the build log |
| 2026-12-16T03:33:41Z | The full run failed the style suite | build log `Rework: REQ-003`, commit `792b0e8e` |

First missed chance to catch it: the P1 Test impact scan, which could have listed both checks for the new file.

## 5 whys

1. A new suite broke two repo-wide checks after its unit logged green.
2. The unit ran the edited suites and the new suite only.
3. The Test impact table listed no row for either check.
4. The New test file cause names other style tests only.
5. The scan cause does not list every check that reads all test files.

**Gap:** the New test file cause in `test-impact-causes.md` omits two repo-wide checks.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Read the retired name from the rename suite and drop the `grep -q` pipe | done | step 25 | `ravintio-zero/tests/test-0000901-req-001-005-suite-fixes.sh` | the style suite and brand guard | 792b0e8e |
| preventive | Name both checks in the New test file cause | filed | maintainer | `ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | a scan cause suite | 0000930 |
| detective | none, because the two checks already detect both faults | none | none | none | none | none |
