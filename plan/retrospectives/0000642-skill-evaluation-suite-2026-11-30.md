---
title: "Retrospective: 2026-11-30 - Skill evaluation suite"
summary: "A blameless review of step 29 of initiative 0000613 and the change it files."
status: "open"
---
# Retrospective: 2026-11-30 - Skill evaluation suite

**Mode:** run
**Subject:** 0000642-skill-evaluation-suite
**Date:** 2026-11-30

## Summary

The step added `eval-run.mjs`, three fixed briefs, and a standard. The full suite passed in a clean clone after one fix. The step took about 2 hours, and two full suite runs took most of that time.

## What helped

- The runner takes a `--claude` option, so each test used a stub and made no paid call (`plan/_archive/0000642-skill-evaluation-suite-2026-11-30/verification-report.md`).
- `id-collisions.mjs` renumbered the ADR to 0374 at the base merge with no manual edit (commit `0000642: Renumber the ADR after the merge`).

## What slowed the work

- The README folder table has a row for each top-level pack folder. The plan missed it, so the first full run failed two suites and a second full run followed (`build-log.md`, P2 block).
- `gate-write` cannot list `README.md` in `## Component Paths`, so the agent moved the briefs instead (`build-log.md`, the `Requirement change:` line).
- A heredoc that held the text `git add` stopped at `block-forced-add`, so the agent wrote the test file with the Write tool.

## Keep

- Keep the stub seam for any script that calls a paid service. It made the tests free and fast (`ravintio-zero/tests/test-0000642-req-001-002-runner.sh`).

## Change

- Add a plan scan cause for a new top-level pack folder (`plan/backlog/0000698-plan-scan-new-top-level-folder/entry.md`).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| The plan scan lists the self-description check and the README row when a run adds a top-level pack folder | pipeline maintainers | `.claude/skills/ravintio-plan/references/test-impact-causes.md` | A suite that finds the new cause text | `plan/backlog/0000698-plan-scan-new-top-level-folder/entry.md`, from `plan/retrospectives/0000642-skill-evaluation-suite-2026-11-30.md` |
