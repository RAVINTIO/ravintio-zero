---
title: "Retrospective: 2026-11-29 - Ship literal git add paths"
summary: "A blameless review of step 23, which told ship Step 4 to write each git add path as a literal."
status: "open"
---
# Retrospective: 2026-11-29 - Ship literal git add paths

> Path: `plan/retrospectives/0000636-ship-literal-add-paths-2026-11-29.md`. Written by `ravintio-retrospective`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Mode:** run
**Subject:** 0000636-ship-literal-add-paths
**Date:** 2026-11-29

## Summary

The step added one sub-bullet and one suite, with no rework and no stop. The P0 baseline suite set the pace, and CI passed after one merge of the initiative branch.

## What helped

- The step 20 archive gave a model for each artifact (`plan/_archive/0000633-monitor-expiry-rearm-2026-11-29/`).
- A Monitor re-armed on the same end marker held the baseline wait with no lost turn (`build-log.md`, P2 `Baseline recorded:` line).
- `shared-files.mjs` cleared the conflict on the living doc and the backlog index (`build-log.md`, P4 merge note).

## What slowed the work

- The baseline suite took about 29 minutes, and the P2 close waited on it (`build-log.md`, P2 wall clock 29).
- The live `block-forced-add` hook blocked two Bash calls that only named `git add`. One held a probe script, and one held a PR title with a variable body path. Neither ran `git add` (the step session output. The build log records neither block).
- The PR read `CONFLICTING` right after `gh pr create`, because other steps merged during the run.

## Keep

- Writing the `git add` paths of the closing commits as literals, which the new sub-bullet now says (`ravintio-zero/skills/ravintio-ship/SKILL.md`, rule `shp-archive-git-add`).
- Regenerating the backlog index in the merge instead of editing it by hand (`build-log.md`, P4 merge note).

## Change

- Make the forced-add guard ignore quoted text in a command that is not `git` (`plan/backlog/0000682-forced-add-guard-reads-quoted-text/entry.md`).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| The guard ignores quoted text outside a `git` command | pack maintainer | `ravintio-zero/hooks/enforcement/block-forced-add.mjs` | A test of a `gh pr create` call with `git add` in the title and a variable body path | `plan/backlog/0000682-forced-add-guard-reads-quoted-text/entry.md`, from this retrospective |
