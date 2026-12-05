# Changelog (0000736-never-reword-past-a-guard, 5 Dec 2026)

**Feature:** A step never rewords a command past a guard
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- A step never rewords, splits, encodes, or reorders a command to get past a hook block.
- The rule also covers a command that only writes text, where a hook matched a word in it.
- A step takes a sanctioned route instead. If no sanctioned route fits, it logs `Blocked:` and stops.
- A sanctioned route never lifts the block by editing a confirmed design, a hook, or a setting.
- If a guard matches words inside file content, `hook-enforcement.md` names the Write tool as the route. On a host with no Write tool, the step uses the file edit tool.
- That route covers file content only and never runs the blocked action.
- These files hold the rule:
  - `orchestrator-exception-stops.md`
  - the implement skill
  - `hook-enforcement.md`
- A new stop message covers a block with no sanctioned route.
- `docs/how-zero-works.md` lists the step.
- Both pack trees gain one suite, `test-0000736-req-001-hook-block-rule.sh`.

## Why

A step in initiative 0000613 split a word to get past a `merge-guard` block. Only auto mode stopped it. Backlog entry 0000719 asked for a rule.

## Deviations

None.

## Validation results

The P3 reports of the run hold the results.

## Skipped phases

None.
