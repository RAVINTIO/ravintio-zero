---
title: "Retrospective: 2026-12-05 - new plan scan causes"
summary: "A blameless review of step 8, which added three plan scan causes."
status: "open"
---
# Retrospective: 2026-12-05 - new plan scan causes

> Path: `plan/retrospectives/0000741-new-plan-scan-causes-2026-12-05.md`. Written by `ravintio-retrospective`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Mode:** run
**Subject:** 0000741-new-plan-scan-causes
**Date:** 2026-12-05

## Summary

The step added three causes to the Test impact scan, and CI passed on its pull request. Sibling merges forced two more base merges after the first local archive.

## What helped

- The impact suites ran in minutes while the baseline ran in the background (build log, `Tests run:` lines).
- Running each new cause in a scratch clone showed that it finds the missed suites (verification report).

## What slowed the work

- P3 waited about 30 minutes after P2 for the baseline run to end (build log, P2 `End` and P3 `Start`).
- The ship docs check required `docs/how-zero-works.md`, which the plan did not list (build log, P4 `Deviation` line).
- A suite and a sentence limit of that doc took three tries to meet (commits on PR 314).
- Sibling merges put PR 314 in conflict three times on shared files (`plan/postmortems/2026-12-05-archived-step-pr-conflicts-on-shared-files.md`).
- The restored build log failed the early completion check, as entry 0000764 describes.

## Keep

- Verify a scan cause by following it against a real miss (verification report, execution evidence).

## Change

- Make the plan list each doc that a manifest `update_when` glob triggers (`docs/manifest/`).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| List triggered docs in the living docs unit | a later step | `ravintio-zero/skills/ravintio-plan/SKILL.md` | a suite that pins the rule | `plan/backlog/0000774-plan-lists-docs-that-triggers-require/entry.md`, from this retrospective |
