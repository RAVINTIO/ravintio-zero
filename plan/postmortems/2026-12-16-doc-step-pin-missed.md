---
title: "Postmortem: 2026-12-16 - Doc step pin missed by the plan"
summary: "A living doc edit broke a trace fixture that the plan did not name."
status: "closed"
---
# Postmortem: 2026-12-16 - Doc step pin missed by the plan

**Trigger:** P2 self-correction
**Feature:** 0000901-suite-fixes
**Date:** 2026-12-16

## Summary

An edit to step 6 of `docs/how-zero-works.md` broke its trace pin. The step re-recorded the pin and needed one more commit.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-16T02:56:18Z | The living docs unit logged green | `plan/_archive/0000901-suite-fixes-2026-12-16/build-log.md` |
| 2026-12-16T02:57:00Z | The trace suite failure led to a new pin | commit `9bd0c505`, `how-zero-works-trace.tsv` |

First missed chance to catch it: the P1 Test impact scan of the living doc edit.

## 5 whys

1. The doc edit failed `test-0000753-req-001-trace-process-reference.sh`.
2. The plan did not list the trace fixture.
3. The Living doc edit cause asks for the fixture only for each edited rule anchor.
4. The step edited a doc step and no rule anchor.
5. The cause does not cover an edit to a traced doc step.

**Gap:** the Living doc edit cause omits edits to a traced doc step.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Record the trace again for step 6 | done | step 25 | `ravintio-zero/tests/fixtures/how-zero-works-trace.tsv` | the trace suite | 9bd0c505 |
| preventive | Make the Living doc edit cause cover traced doc steps | filed | maintainer | `ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | a scan cause suite | 0000930 |
| detective | none, because the trace suite already detects the fault | none | none | none | none | none |
