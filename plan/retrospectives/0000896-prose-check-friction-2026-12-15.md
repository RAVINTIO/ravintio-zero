---
title: "Retrospective: 2026-12-15 - Prose check friction"
summary: "A blameless review of step 20, which moved the prose check before the first commit and shared two rules between the checks."
status: "open"
---
# Retrospective: 2026-12-15 - Prose check friction

**Mode:** run
**Subject:** 0000896-prose-check-friction
**Date:** 2026-12-15

## Summary

The step shipped five backlog entries in four inline units. CI passed on the first push, including the full suite.

## What helped

- A measured run of the union passive pattern showed 161 rising baseline counts before any commit. The step then chose one profile for each check (`plan/_archive/0000896-prose-check-friction-2026-12-15/build-log.md`, u1).
- The prose check on each new record before its first commit caught long sentences in the brief and the design. The changelog skipped that run, and the commit hook rejected it once (commit `0000896: Changelog`).
- The suite list from `grep` over the edited file names found four suites that pin the plan skill at 213 lines (`build-log.md`, `Note:` line).

## What slowed the work

- The first `mktemp` call put its folder under the worktree `.t/`, where `gate-write` blocks a write before the design exists (build log, P0 `Baseline:` line).
- Four suites pin the plan skill at 213 lines, and the plan did not name them under `## Test impact` (`execution-plan.md`).
- A P0 end time stayed blank until `build-log-check.mjs` flagged it at P3.
- The strict-mode hook asked for the session id after the first ack held a timestamp.

## Keep

- Measure a stricter shared rule against the whole repo before the commit (`build-log.md`, u1).

## Change

- Name a baseline output folder that `gate-write` allows before the design exists (entry 0000923, filed by step 19).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Name a sanctioned baseline output folder | pack maintainers | `orchestrator-p0-start-actions.md`, rule `p0-start-baseline` | A suite case that pins the folder name | `plan/backlog/0000923-baseline-output-folder-before-design/entry.md`, filed before this retrospective |
