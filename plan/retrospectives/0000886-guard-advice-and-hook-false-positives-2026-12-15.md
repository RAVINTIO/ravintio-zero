---
title: "Retrospective: 2026-12-15 - Guard advice and hook false positives"
summary: "A blameless review of step 10 of initiative 0000876, and the change it files."
status: "open"
---
# Retrospective: 2026-12-15 - Guard advice and hook false positives

> Path: `plan/retrospectives/0000886-guard-advice-and-hook-false-positives-2026-12-15.md`. Written by `ravintio-retrospective`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Mode:** run
**Subject:** 0000886-guard-advice-and-hook-false-positives
**Date:** 2026-12-15

## Summary

The step shipped four backlog entries with no guard widened. The P3 security review found one bypass in the new quote scanner, and P3 closed it before the push.

## What helped

- The chart row stated the rule for each fork, so no entry needed a question (`plan/current-initiative/initiative.md`, row for step 10).
- The P3 security review probed the scanner with an input the tests lacked, and found the bypass (`plan/_archive/0000886-guard-advice-and-hook-false-positives-2026-12-15/security-report.md`).
- A tracked postmortem of an earlier step named the trace pin, so the step recorded the new hash at once (`plan/postmortems/2026-12-15-ci-failed-on-how-zero-works-trace-again.md`).

## What slowed the work

- The two long suite runs left little to do, and the strict banner fired on each task notification. The agent deferred the ack write to keep the saved run reusable (`build-log.md`, P2 block).
- The prose check rejected build-log and plan lines over 25 words. Each rejection cost a rewrite before the commit (the pre-commit prose check output in the step log).
- `architecture-overview.md` sat 2 words under its limit, so a three-sentence edit needed trims elsewhere in the doc (`docs/manifest/architecture-overview.md.yml`, `words: 14000`).

## Keep

- Apply the chart row's "widen nothing" answer to every fork. It kept both guards as strict as before (`docs/adr/0409-forced-add-guard-skips-inert-quotes-in-gh-calls.md`).

## Change

- The plan rule for guard bypass lists names no quote form, so a quote scanner shipped without an ANSI-C case (`plan/postmortems/2026-12-15-quote-skip-hid-a-substitution.md`).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Name quote forms in the plan rule for guard bypass lists | pack maintainer | `src/ravintio-zero/skills/ravintio-plan/references/plan-rules.md` | A suite reads the new rule text | 0000921, naming the source retrospective `plan/retrospectives/0000886-guard-advice-and-hook-false-positives-2026-12-15.md` |
