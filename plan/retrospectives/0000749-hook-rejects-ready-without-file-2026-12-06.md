---
title: "Retrospective: 2026-12-06 - Ready reply check"
summary: "A review of the run that made the reply hook reject a Ready reply with no ready file."
status: "closed"
---
# Retrospective: 2026-12-06 - Ready reply check

**Mode:** run
**Subject:** 0000749-hook-rejects-ready-without-file
**Date:** 2026-12-06

## Summary

The run added a blocking Ready check to the reply hook, with 18 criteria verified by running the hook. It ran for about an hour up to the CI wait, and three rework loops widened the claim patterns.

## What helped

- The baseline run in a clean clone overlapped P0 to P3. P3 then had a verdict on the base commit (`Baseline recorded` line in the build log).
- The read-only review pass found a bypass of the new guard that the green pass missed (`Improve: REQ-001: cycle 1` line and the third `Rework:` line).
- The block message of `block-forced-add` named literal paths, so the step recovered at once (`Hook block` line in the build log).

## What slowed the work

- Three rework loops on REQ-004 each added claim forms that passed. The plan bypass list held no text forms (`plan/postmortems/2026-12-06-ready-claim-text-forms.md`).
- The base merge brought a clashing ADR number and three clashing backlog ids. The renumber script left one line half renumbered (`Merged the initiative tip` line in the build log).
- Two commands used a variable in `git add` and the hook refused them (`Other events` in the build report).

## Keep

- Run the baseline in a clean clone at P0 (`Baseline started` line in the build log).
- Write each acceptance criterion as a hand trigger of the hook through the launcher (`plan/_archive/0000749-hook-rejects-ready-without-file-2026-12-06/verification-report.md`).

## Change

- Give the plan skill a rule that lists the text forms of a guard that matches free text (`plan/postmortems/2026-12-06-ready-claim-text-forms.md`).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| List text forms for a guard that matches free text | pack maintainer | `src/ravintio-zero/skills/ravintio-plan/references/plan-rules.md` | A suite that reads the rule | 0000805, which names this retrospective |
