---
title: "Retrospective: 2026-11-30 - Ship writes a retrospective in every step"
summary: "A blameless review of step 35 of initiative 0000613 and the change it files."
status: "open"
---
# Retrospective: 2026-11-30 - Ship writes a retrospective in every step

**Mode:** run
**Subject:** 0000657-retrospective-in-every-step
**Date:** 2026-11-30

## Summary

The step made ship write a retrospective in each initiative step. It added a delivery check for steps with none. The ready helper now reads its file back. CI passed after the first push that carried a clean backlog index. The step took about 105 minutes, and the clean-clone suite took about 31 of them.

## What helped

- One subagent wrote the nine P1 artifacts and the ADR in about 2 minutes, and `consistency-check.mjs` passed on its first run (`build-log.md`, P1 block).
- The test impact scan named the pinned suites, so no suite failed after the text edits (`execution-plan.md`, Test impact table).
- The preload in `test-0000657-req-003-ready-read-back.sh` forced a read-back failure with no change to the helper's interface.

## What slowed the work

- Two base merges brought ADR and backlog id collisions. The step renumbered by hand twice, with two extra pushes (commits `0000657: Renumber filed entries` and `0000657: Renumber ADR to 0370`).
- The first RED markers share one timestamp, so `build-log-check.mjs` reported batched markers. The log then merged two units into one (`build-log.md`, P2 block, Note line).
- The in-tree full run failed `test-0000031-req-001-rename.sh`, which passed in a clean clone and again in the worktree (`build-log.md`, P2 block).

## Keep

- Keep the one-subagent P1 batch with a shape model from the last archive. It produced a clean set at once (`build-log.md`, P1 block).

## Change

- Name `id-collisions.mjs` in the I-D Advance merge text, so a step fixes ids with the tool and not by hand (`rm-advance-mergeable`, `roadmap-standards.md`).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Run `id-collisions.mjs` after each base merge in a step | pipeline maintainers | `ravintio-zero/standards/roadmap-standards.md` and `ravintio-zero/skills/ravintio-ship/SKILL.md` | a suite pins the rule text | `plan/backlog/0000693-advance-merge-runs-id-collisions/entry.md`, from `plan/retrospectives/0000657-retrospective-in-every-step-2026-11-30.md` |
