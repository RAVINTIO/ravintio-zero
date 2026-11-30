---
title: "Retrospective: 2026-11-29 - Setup refuses a link at a boot file path"
summary: "A blameless review of a finished run or initiative, and the changes it files."
status: "open"
---
# Retrospective: 2026-11-29 - Setup refuses a link at a boot file path

> Written by `ravintio-retrospective`. Blameless: a cause names a gap in a process, check, standard, or tool.

**Mode:** run
**Subject:** 0000638-refuse-boot-file-link
**Date:** 2026-11-29

## Summary

The step added a link refusal for the boot file to both setup scripts, with one suite per shell. It ran P0 to P4 in 31 minutes, with no self-correction and no blocked stop.

## What helped

- The 0000551 suites gave a ready pattern for a workspace, a planted link, and the fixed-line assertions (`src/ravintio-zero/tests/test-0000551-req-001-002-setup-sh.sh`).
- `pwsh` was on the host, so the `.ps1` suite ran with a real RED and GREEN (build log, P2 block).
- The chart decision rows answered every fork, so the step never asked the human (build log, P0 block).

## What slowed the work

- The commit hook rejected prose in six commits. Each fix cost one call (commits `4c11d5e2`, `4a7035ac`, `ea5a5ae0`, `8c27a9d1`).
- The `gate-write` hook blocked a command that used a bare file name after `cd`, and one `git add` with a variable path. Each cost one call (build log, P1 and P3 blocks).

## Keep

- Run the new suite in both trees and the 0000551 suites as the impact set (build log, P2 block).

## Change

- Run the prose check on each new record before the first commit of that record (commit log above).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Name the pre-commit prose check in each phase skill | pack maintainers | `src/ravintio-zero/skills/` | A test pins the sentence in each skill | `plan/backlog/0000685-prose-check-before-commit/entry.md` |
