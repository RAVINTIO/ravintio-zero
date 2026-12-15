---
title: "Retrospective: 2026-12-15 - Plan scan causes for anchors and living docs"
summary: "A blameless review of step 11 of initiative 0000876, and the changes it files."
status: "open"
---
# Retrospective: 2026-12-15 - Plan scan causes for anchors and living docs

> Path: `plan/retrospectives/0000887-plan-scan-causes-for-anchors-and-living-docs-2026-12-15.md`. Written by `ravintio-retrospective`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Mode:** run
**Subject:** 0000887-plan-scan-causes-for-anchors-and-living-docs
**Date:** 2026-12-15

## Summary

The step extended five scan causes in one reference file and built six backlog entries. CI failed once on a trace pin, and the step fixed it before the closing push.

## What helped

- The sub-label form kept the scan at 25 lines with no cap change (`docs/adr/0405-scan-causes-fold-into-existing-bullets.md`).
- One suite pinned all six changes, and 22 affected suites passed before the full run (`plan/_archive/0000887-plan-scan-causes-for-anchors-and-living-docs-2026-12-15/verification-report.md`).
- `docs-check.mjs ship` caught the stale `how-zero-works.md` before the archive (build log, P4 block).

## What slowed the work

- Each full suite run took about 40 minutes, and P2 and P3 each waited for one (build log, `Suite output:` lines).
- The ship docs check forced a doc edit after the last local full run, and CI found the trace pin that the edit broke (`plan/postmortems/2026-12-15-ci-failed-on-how-zero-works-trace-again.md`).
- `gate-write` blocked a baseline redirect into the worktree before a design existed, so the launch needed a second call (build log, P0 notes).
- The strict-mode banner asked for an ack write after the P2 suite run. P3 then could not reuse that output (build log, P3 block).

## Keep

- Fold a new scan cause into an existing bullet as a sub-label when the scan sits at its cap (ADR-0405).

## Change

- The scan should read the manifest `update_when` triggers. A plan then lists the suites that read a doc that ship forces an edit on (postmortem above).
- Run the suites that read a doc again after the ship docs check edits it (postmortem above).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Scan lists the suites that read a doc forced by a manifest trigger | pack maintainer | `ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | A suite reads the new cause anchor | 0000908, already open. The postmortem named it. |
| Rerun the reader suites after the ship docs check edits a doc | pack maintainer | `ravintio-zero/skills/ravintio-ship/references/ship-steps.md` | A suite reads the new ship rule | 0000785, already open. The postmortem named it. |
