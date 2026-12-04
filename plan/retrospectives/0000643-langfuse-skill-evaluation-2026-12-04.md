---
title: "Retrospective: 2026-12-04 - Langfuse skill evaluation"
summary: "A blameless review of step 30, which added Langfuse reporting to the evaluation runner and moved to Langfuse v4 after a live run."
status: "open"
---
# Retrospective: 2026-12-04 - Langfuse skill evaluation

> Path: `plan/retrospectives/0000643-langfuse-skill-evaluation-2026-12-04.md`. Written by `ravintio-retrospective`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Mode:** run
**Subject:** 0000643-langfuse-skill-evaluation
**Date:** 2026-12-04

## Summary

The step shipped the Langfuse reporter, the comparison command, a guard fix, and an install guide. It needed a second pass through P1 to P3 after the first live run.

## What helped

- The live run found that Langfuse v4 rejects the version 3 trace events, which the stub tests passed (`build-log.md`, first `Resolved:` line under P3).
- The security review compared old and new guard results and found newly allowed forms (`plan/postmortems/2026-12-04-restore-allowed-new-writes.md`).
- Reading the output of each brief explained a score change that the metrics alone did not (`verification-report.md`, "The live run scores").

## What slowed the work

- The chart approved a superseded major version, so the step planned and built twice (`plan/postmortems/2026-12-04-old-client-and-silent-upload-failure.md`).
- The runner scored brief runs that built nothing, through two paid live runs (`plan/postmortems/2026-12-04-eval-scored-runs-that-built-nothing.md`).
- The merge of the initiative branch found a colliding ADR number and colliding backlog ids (commit "0000643: Renumber colliding ids").
- The CI run on the PR took 422 seconds against a threshold of 420 (run 47269673564).

## Keep

- A live run before ship for any step that talks to a real server (`build-log.md`, `Human stop:` lines).

## Change

- A live-run stop names an output of the work under test, and P3 reads it before the stop passes (`plan/postmortems/2026-12-04-eval-scored-runs-that-built-nothing.md`).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Name the output to inspect in each live-run stop | pack maintainer | `ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md` | A suite that checks the skill holds the rule | `plan/backlog/0000723-live-stop-names-the-output-to-inspect/entry.md` |
| Score only a run folder that the brief run wrote | pack maintainer | `ravintio-zero/scripts/eval-run.mjs` | A test with an inherited run folder | `plan/backlog/0000722-eval-runner-scores-an-empty-run/entry.md` |
| Check each pin against the target server | pack maintainer | `ravintio-zero/skills/ravintio-plan/SKILL.md` | A suite that checks the plan skill holds the rule | `plan/backlog/0000721-plan-checks-pins-against-the-target-server/entry.md` |
| Bring CI under the duration threshold | pack maintainer | `.github/workflows/` | The workflow metrics of a later run | `plan/backlog/0000672-ci-duration-threshold-breach/entry.md` |
