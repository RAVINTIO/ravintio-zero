---
title: "Retrospective: 2026-12-06 - Driver live stops and resumes"
summary: "A blameless review of step 4 of initiative 0000733 and the changes it files."
status: "closed"
---
# Retrospective: 2026-12-06 - Driver live stops and resumes

**Mode:** run
**Subject:** 0000737-driver-live-stops-and-resumes
**Date:** 2026-12-06

## Summary

The driver now keeps a stop live and spares a resume after a `Resolved:` line. The run took two stops and had to renumber its ADR and six backlog entries.

## What helped

- Review found both faults in the requirements before P3 (`build-log.md` in the archive, `Rework:` lines for REQ-001 and REQ-002).
- The suites of the merged files passed in a clean clone, and CI passed on the same commit (`build-log.md` in the archive, `Tests run:` lines).

## What slowed the work

- P3 waited almost three hours on a refused scratch script (`plan/postmortems/2026-12-05-p3-hand-run-script-refused.md`).
- P4 waited about 16 hours on a conflict in two shared lists (`plan/postmortems/2026-12-06-step-pr-conflicts-on-shared-lists.md`).
- The renumber needed hand fixes (backlog entries 0000763 and 0000800).

## Keep

- Run the suites of the merged files in a clean clone before the closing push (commit 4d0d0514).

## Change

- Add a script that names the suites a base merge affects (backlog entry 0000801).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Name the suites that a base merge affects | backlog | `ravintio-zero/scripts/` | a new suite | 0000801, which names this retrospective |
