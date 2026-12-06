---
title: "Postmortem: 2026-12-06 - Ready claim text forms"
summary: "Three P2 passes each found reply text forms that passed the new Ready check."
status: "closed"
---
# Postmortem: 2026-12-06 - Ready claim text forms

**Trigger:** P2 self-correction
**Feature:** 0000749-hook-rejects-ready-without-file
**Date:** 2026-12-06

## Summary

The first green version of the Ready check passed claims that used marks, other spacing, or other letter case. The run fixed each form before the PR.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-06T02:24:40Z | The plan listed claim forms with separators and wrapping text only | commit e9ace1d8 |
| 2026-12-06T02:28:34Z | The suite for those forms failed as expected | `RED: U1` in the build log |
| 2026-12-06T02:34:36Z | The green pass found marks inside the status that passed | first `Rework: REQ-004` line, commit 896c0d56 |
| 2026-12-06T02:37:30Z | The refactor pass found spacing and case forms that passed | second `Rework: REQ-004` line, commit 7a42fb55 |
| 2026-12-06T02:39:22Z | The review pass found marks around `P4 Ship` that passed | third `Rework: REQ-004` line, commit 32ad3be0 |

First missed chance to catch it: the P1 bypass list, which could have named the text forms.

## 5 whys

1. The first Ready check passed claims written with marks, other spacing, or other case.
2. The patterns matched the exact words of the status.
3. The requirements held no criterion for a changed form of those words.
4. The P1 bypass list followed the plan rule, and the rule names command separators.
5. No plan rule names the bypass forms of a guard that matches free text.

**Gap:** the plan bypass rule covers command guards and not text guards.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Widen the claim patterns for marks, spacing, case, and the prefix | done | step 16 | `src/ravintio-zero/hooks/enforcement/check-reply-writing.mjs` | `test-0000749-req-001-ready-claim-check.sh` | 32ad3be0 |
| preventive | Add a bypass list rule for a guard that matches free text | filed | pack maintainer | `src/ravintio-zero/skills/ravintio-plan/references/plan-rules.md` | A suite that reads the rule | 0000805 |
| detective | none, because the green, refactor, and review passes found each form before the PR | none | step 16 | none | none | none |
