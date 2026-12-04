---
title: "Retrospective: 2026-12-04 - Governed living docs"
summary: "A blameless review of step 31 of initiative 0000613 and the changes it files."
status: "open"
---
# Retrospective: 2026-12-04 - Governed living docs

**Mode:** run
**Subject:** 0000644-governed-living-docs
**Date:** 2026-12-04

## Summary

The step added doc manifests, a docs check, a write rule, ship checks, and consumer setup. Every doc in the repo passes. All CI checks passed on the first push.

## What helped

- The existing prose check had already kept most docs short, so only the decisions index needed a large edit (build log, P2 deviation line).
- A fresh-context review found 8 defects that the unit suites did not cover (build log, P2 `Improve:` lines).

## What slowed the work

- Suites run by hand reported false failures on the temp path limit. One search also stopped responding. See backlog entry 0000726.
- The full suite ran as the baseline and again at the end of P2. Each run took about 30 minutes (build log, P0 and P2 blocks).
- The plan assumed a split of the long docs. A trial run of the check before the plan shows the real size of such a rewrite.
- The `gate-write` hook refused 3 writes to the step temp folder by literal path. The build log P3 block records the first.

## Keep

- Keep the fresh-context code review before P2 closes (build log, P2 `Improve:` lines).

## Change

- Give the runner a way to run named suites (`plan/backlog/0000726-run-named-suites-like-the-runner/entry.md`).
- Share the sentence and passive rules between the two prose checks (`plan/backlog/0000727-check-docs-prose-in-the-writing-check/entry.md`).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Run named suites with the runner environment and a time limit | pipeline maintainers | `ravintio-zero/tests/run-tests.sh` | A suite that runs both ways with one result | `plan/backlog/0000726-run-named-suites-like-the-runner/entry.md` |
| Share one sentence and passive rule | pipeline maintainers | `ravintio-zero/hooks/enforcement/` | A fixture set that both checks read | `plan/backlog/0000727-check-docs-prose-in-the-writing-check/entry.md` |
