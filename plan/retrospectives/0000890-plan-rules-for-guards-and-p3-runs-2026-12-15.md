---
title: "Retrospective: 2026-12-15 - Plan rules for guards and P3 runs"
summary: "A blameless review of a finished run or initiative, and the changes it files."
status: "open"
---
# Retrospective: 2026-12-15 - Plan rules for guards and P3 runs

> Path: `plan/retrospectives/{feature-id}-{date}.md` for a run, `plan/retrospectives/{id}-{slug}-initiative-{date}.md` for an initiative. Written by `ravintio-retrospective`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Mode:** run
**Subject:** 0000890-plan-rules-for-guards-and-p3-runs
**Date:** 2026-12-15

## Summary

The run added four plan rules and extended one scan cause. It also added one suite and updated two living docs. The suites passed on the first run, and CI passed on the first push.

## What helped

- The archive of step 13 gave a shape for every plan artifact, so P0 and P1 took two minutes each (`plan/_archive/0000889-plan-rules-for-inputs-and-permissions-2026-12-15/`).
- Pins on the Pack Index row caught no break. The edit kept every pinned term and added no line (`build-log.md`, Tests run line for P2).
- The baseline run ran during P1 and P2, so no phase waited for it (`build-log.md`, baseline lines).

## What slowed the work

- Both living docs sat at their word limits, so unit U2 needed three passes to cut text and keep the trace hash (`build-log.md`, U2 lines).
- The docs edit pass returned no change, so its subagent cost a dispatch with no finding (`build-log.md`, P3 docs edit pass line).

## Keep

- Put new plan rules in `plan-rules.md` and name their triggers in the Pack Index row. The plan `SKILL.md` kept 213 lines (`execution-plan.md`, NFR-001).

## Change

- Name the word limit of each triggered living doc in the plan, so a unit that adds text plans its trim (`build-log.md`, U2 lines).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Name the living doc word limit in the plan | pack maintainers | `ravintio-zero/skills/ravintio-plan/references/plan-rules.md` | `assert_rule` on `plan-living-docs-triggers` for the word `limits` | `plan/backlog/0000922-plan-names-the-word-limit-of-a-living-doc/entry.md` |
