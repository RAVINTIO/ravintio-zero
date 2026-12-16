---
title: "Retrospective: 2026-12-16 - Eval clone isolation"
summary: "A blameless review of the step 27 run."
status: "open"
---
# Retrospective: 2026-12-16 - Eval clone isolation

**Mode:** run
**Subject:** 0000903-eval-clone-isolation
**Date:** 2026-12-16

## Summary

The eval runner now installs the pack in each clone and contains each brief. Two defects passed the unit suite, and the run fixed both.

## What helped

- A run of the runner on this repo with `true` in place of `claude` found a defect at no model cost (build log, `Rework: REQ-001`).
- The security review read the signal handling and found a second defect (build log, `Rework: REQ-002`).

## What slowed the work

- The stub setup script did not copy a side effect of the real one (postmortem `plan/postmortems/2026-12-16-stub-and-signal-gaps-in-the-eval-runner.md`).
- Each of the three full runs took 13 to 37 minutes (build log, `Suite run:` and `Suite output:` lines).
- The longest CI run took 521 seconds, over the 420-second threshold (build log, `CI duration:`).

## Keep

- Run the changed script on the real repo before the full suite (build log, `Rework: REQ-001`).

## Change

- The plan should name a run of each real script that a suite stubs, and each signal for a detached child.

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Run real scripts that a suite stubs | maintainer | `ravintio-zero/skills/ravintio-plan/references/plan-rules.md` | plan review | 0000936 |
| List signals for a detached child | maintainer | `ravintio-zero/skills/ravintio-plan/references/plan-rules.md` | plan review | 0000937 |
