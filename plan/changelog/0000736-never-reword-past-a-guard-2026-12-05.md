# Changelog (0000736-never-reword-past-a-guard, 5 Dec 2026)

**Feature:** A step never rewords a command past a guard
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- The orchestrator exception stops reference, the implement skill, and `hook-enforcement.md` say what a step does after a hook block.
- A step never rewords, splits, encodes, or reorders a command to get past a block.
- If a guard matches words inside file content, `hook-enforcement.md` names the Write tool as the route.
- A new stop message covers a block with no sanctioned route.
- `docs/how-zero-works.md` lists the step.
- One suite, `test-0000736-req-001-hook-block-rule.sh`, in both pack trees.

## Why

A step in initiative 0000613 split a word to get past a `merge-guard` block. Only auto mode stopped it. Backlog entry 0000719 asked for a rule.

## Deviations

None.

## Validation results

Recorded in the P3 reports of the run.

## Skipped phases

None.
