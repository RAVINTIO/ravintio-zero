---
title: "Retrospective: 2026-12-05 - plan rules for batches, guard bypasses, and pins"
summary: "A blameless review of step 9, which added three plan rules."
status: "open"
---
# Retrospective: 2026-12-05 - plan rules for batches, guard bypasses, and pins

**Mode:** run
**Subject:** 0000742-plan-batch-guard-pin-rules
**Date:** 2026-12-05

## Summary

The step added three plan rules, and every check passed on pull request 317. The baseline run was the longest wait.

## What helped

- A new reference file added the three rules with one skill line, under the 1720 line total cap (`plan/_archive/0000742-plan-batch-guard-pin-rules-2026-12-05/execution-plan.md`).
- A run of the suites that name each touched file found a doc shape failure before P3 (build log, `Rework: REQ-002`).
- Following each rule against the real checks showed what they enforce (verification report, execution evidence).

## What slowed the work

- P3 waited about 30 minutes after P2 for the baseline run to end (build log, P2 `End` and P3 `Start`).
- The Test impact scan listed no suite for the living docs unit (`plan/postmortems/2026-12-05-living-doc-edit-broke-its-shape-suite.md`).
- `gate-write` blocked a Write of the PR body to the step scratch folder (build log, `Hook block:` line).
- The longest CI run took 423 seconds against a threshold of 420 (build report, `## Workflow governance`).
- Step 0000747 merged during the closing CI run, and the pull request conflicted on two shared files (`plan/postmortems/2026-12-05-archived-step-pr-conflicts-on-shared-files.md`).

## Keep

- Run the suites that name each touched file in a clean clone before P2 closes (build log, `Tests run:` lines).

## Change

- Stop the baseline run from holding P3 (build log, P2 `End` and P3 `Start`).
- Give a step a scratch path that the Write tool accepts (build log, `Hook block:` line).
- Add a scan cause for living doc edits (postmortem above).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Stop the baseline run from holding P3 | a later step | `ravintio-zero/skills/ravintio-orchestrator/references/orchestrator-p0-start-actions.md` | P3 starts soon after P2 in a build log | `plan/backlog/0000668-baseline-suite-in-step-sessions/entry.md`, filed before this retrospective |
| Accept the step scratch path in `gate-write`, or name another route | a later step | `ravintio-zero/hooks/enforcement/gate-write.mjs` | a hook suite for a scratch write | `plan/backlog/0000669-gate-write-blocks-scratch-path-in-command/entry.md`, filed before this retrospective |
| Add a `Living doc edit` scan cause | a later step | `ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | a suite that pins the cause | `plan/backlog/0000784-plan-scan-cause-for-living-doc-edits/entry.md` |
