---
title: "Retrospective: 2026-12-15 - Plan rules for inputs and permissions"
summary: "A blameless review of a finished run or initiative, and the changes it files."
status: "open"
---
# Retrospective: 2026-12-15 - Plan rules for inputs and permissions

> Path: `plan/retrospectives/{feature-id}-{date}.md` for a run, `plan/retrospectives/{id}-{slug}-initiative-{date}.md` for an initiative. Written by `ravintio-retrospective`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Mode:** run
**Subject:** 0000889-plan-rules-for-inputs-and-permissions
**Date:** 2026-12-15

## Summary

The run added six plan rules to one reference file and described them in two living docs. The suites passed on the first full run, and CI passed on the first push.

## What helped

- The archive of step 11 gave a shape for every plan artifact, so P0 and P1 took one minute each (`plan/_archive/0000887-plan-scan-causes-for-anchors-and-living-docs-2026-12-15/`).
- The pinning suites for `plan-rules.md` caught no break, because the new rules kept the three pinned Pack Index terms (`build-log.md`, Tests run line for P2).
- The pre-commit prose check stopped long sentences before they reached the branch (`build-log.md`, P0 and P1 commits).

## What slowed the work

- The two rules about the suite end marker disagree. The P2 output failed the reuse check and P3 ran the suite again, about 33 minutes (`build-log.md`, P3 line "Suite reuse refused the P2 output").
- `docs/architecture-overview.md` sat 11 words under its limit, so the new bullets forced a trim of existing text (`build-report.md`, Self-corrections).
- The baseline run and the P2 run shared the machine, so both took about 35 minutes (`build-log.md`, P2 wall clock 38).

## Keep

- Put new plan rules in `plan-rules.md` and name their triggers in the Pack Index row. The plan `SKILL.md` kept 213 lines (`execution-plan.md`, NFR-001).

## Change

- Align rule `p0-start-baseline` and rule `implement-full-suite-once` on one wait method for the suite run (`build-log.md`, P3 line "Suite reuse refused the P2 output").
- Name the word limit of each living doc in the plan, so a unit that adds text plans a trim (`build-report.md`, Self-corrections).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Align the two suite end marker rules | pack maintainers | `ravintio-zero/skills/ravintio-orchestrator/references/orchestrator-p0-start-actions.md` and `ravintio-zero/skills/ravintio-implement/SKILL.md` | A test that reads both rules and finds one wait method | `plan/backlog/0000915-baseline-and-implement-end-marker-rules-agree/entry.md` |
| Name the living doc word limit in the plan | pack maintainers | `ravintio-zero/skills/ravintio-plan/references/plan-rules.md` | `assert_rule` on the new rule | none. Covered by `plan-living-docs-triggers`, which asks for the triggered docs. A later entry can add the limit. |
