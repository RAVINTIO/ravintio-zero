---
title: "Retrospective: 2026-12-05 - Eval runner scores only its own run"
summary: "A blameless review of initiative 0000733 step 1, and the changes it files."
status: "open"
---
# Retrospective: 2026-12-05 - Eval runner scores only its own run

**Mode:** run
**Subject:** 0000734-eval-scores-own-run
**Date:** 2026-12-05

## Summary

The step shipped the runner isolation and scoring fix in PR #313. Most of the wall clock went to waiting for full suite runs.

## What helped

- The chart rows for the permission choice and the inherited plan removed every design question (build log `Decision applied` lines).
- A fresh-context security review found 2 high gaps before the PR (build log self-correct cycle 1).

## What slowed the work

- P2 took 68 minutes, mostly on two full suite runs that overlapped (build log P2 block).
- The P3 full suite ran on a commit that the security fixes then replaced (build log P3 block).
- A full run in the step worktree failed on a clone under `.t/` (backlog entry 0000760).
- Step 2 merged first and took one ADR number and three backlog ids (commit subject `0000734: Renumber colliding ids`).

## Keep

- The security review by a fresh-context subagent (commit `0000734: close security review gaps in the eval runner`).

## Change

- Run the security review and its fixes before the P3 full suite (build log P3 block).
- List the abuse cases of a contained process at plan time (`plan/postmortems/2026-12-05-eval-runner-isolation-gaps.md`).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Security review before the full suite | validate skill | `ravintio-zero/skills/ravintio-validate-and-accept/` | a P3 build log with one full run on the final commit | backlog entry 0000769 |
| Abuse cases at plan time | plan skill | `ravintio-zero/skills/ravintio-plan/` | the plan consistency check | backlog entry 0000765 |
