---
title: "Postmortem: 2026-12-04 - Process reference steps without a source"
summary: "A first draft of docs/how-zero-works.md passed its suite with steps that the sources did not support."
status: "open"
---
# Postmortem: 2026-12-04 - Process reference steps without a source

> Path: `plan/postmortems/2026-12-04-process-reference-steps-without-source.md`. Written by `ravintio-postmortem`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Trigger:** P2 self-correction
**Feature:** 0000646-how-zero-works
**Date:** 2026-12-04

## Summary

The first draft of `docs/how-zero-works.md` passed its suite and `docs-check.mjs`. A review then found 8 steps that the skills and standards did not support.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-04T07:01:10Z | The first draft landed with a green suite | Commit 967dbda4 |
| 2026-12-04T07:04:39Z | The reworked draft landed after the fact review | Commit c9fc5c75 |

First missed chance to catch it: the first draft. The P2 suite could have compared each step with a source.

## 5 whys

1. The first draft held steps that the sources did not support.
2. The suite passed the draft.
3. The suite checks shape, wording, phase names, and triggers.
4. No acceptance criterion asks a step to match its source.
5. The pack has no check that links a statement in a reference doc to a rule.

**Gap:** No check links a statement in a reference doc to the rule that supports it.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Rewrite the unsupported steps against the sources | done | step 32 | `docs/how-zero-works.md` | The feature suite and the fact review | c9fc5c75 |
| preventive | Map each step to a rule anchor and fail a broken link | filed | pack maintainer | `ravintio-zero/tests/` | A suite that fails a step with no anchor | 0000728 |
| detective | none, because the same map finds the failure in the suite run | none | none | none | none | none |
