---
title: "Postmortem: 2026-11-30 - P3 human stop resolved by skipping the run"
summary: "The step waited 53 minutes at the P3 human stop. The human skipped the real Codex run, so four criteria stay unverified."
status: "closed"
---
# Postmortem: 2026-11-30 - P3 human stop resolved by skipping the run

> Path: `plan/postmortems/2026-11-30-p3-human-stop-resolved-by-skipping-the-run.md`. Written by `ravintio-postmortem`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Trigger:** human request
**Feature:** 0000640-codex-end-to-end-test
**Date:** 2026-11-30

## Summary

The chart put a human stop at P3 for the trust record and the model calls. The human chose to skip the run at 07:33. Four criteria stay not verified and the step shipped with them open.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-11-30T06:40:49Z | The step asked the human to make the trust record and approve up to 2 model calls. | build-log `Question:` line |
| 2026-11-30T07:33:00Z | The human chose to skip the run and accepted the step. | build-log `Resolved:` line, commit 7d19cc5b |
| 2026-11-30T08:07:34Z | The step recorded the acceptance and filed backlog entry 0000699. | `plan/current/acceptance-evidence.md`, commit c0423169 |

First missed chance to catch it: P0. The chart made the real run a P3 gate, and no earlier phase asked whether the human would run it.

## 5 whys

1. Four criteria stay unverified.
2. The criteria need a real Codex call and a trust record that only the human can make.
3. The chart made the real run a P3 gate.
4. The chart has no fallback for a human who defers the run.
5. The step shape has no accepted-as-open outcome for a gate that depends on a real service.

**Gap:** the step shape has no planned outcome for a deferred real-service run.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | File the real run as a backlog entry so the four criteria get verified later. | filed | the human | `plan/backlog/0000699-verify-codex-setup-with-a-real-run/entry.md` | the real run result | 0000699 |
| preventive | none, because the human decision was valid and the evidence file records it. | none | none | none | none | none |
| detective | none, because the acceptance evidence lists each open criterion. | none | none | none | none | none |
