---
title: "Retrospective: 2026-12-05 - late reply test marker"
summary: "A review of the step that ordered the late reply test case without a sleep."
status: "open"
---
# Retrospective: 2026-12-05 - late reply test marker

**Mode:** run
**Subject:** 0000745-late-reply-test-marker
**Date:** 2026-12-05

## Summary

The late reply case now orders its write after the first hook read. The step had no rework loop, and most of its time went to full suite runs.

## What helped

- A preload in the hook process removed timing from the case. The suite passed 20 runs in a row under load (`plan/_archive/0000745-late-reply-test-marker-2026-12-05/verification-report.md`).
- A temporary removal of the reply showed that the assertions still fail without it (build log, `Verify:` lines).

## What slowed the work

- The baseline run took about 50 minutes while other steps ran their suites (build log, `Baseline started:` and `Baseline recorded:`).
- A P3 docs edit made the P2 full run stale, so P3 ran the full suite again (build log, `Docs edit pass:` and `Complete: P3`).
- `gate-write` rejected a helper script under the step temp folder (build log, `Hook block:`). Entry 0000669 covers the same folder rule.

## Keep

- Prove a test fix with a load loop and a removal check (`verification-report.md`).

## Change

- Run the docs edit pass before the P2 full suite.
- For entry 0000669, change the guidance and keep `gate-write` as it is. The other option in that entry lets the guard pass more writes.

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Run the docs edit pass before the P2 full suite | pack maintainer | the implement and validate skills | a skill text suite | 0000793 |
| Fix the scratch file guidance without a hook change | pack maintainer | the implement skill | review at pickup | 0000669, filed earlier |
