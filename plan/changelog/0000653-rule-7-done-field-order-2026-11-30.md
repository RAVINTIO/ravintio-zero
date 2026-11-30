# Changelog (0000653-rule-7-done-field-order, 30 Nov 2026)

**Feature:** Rule 7 reads Done fields in any order
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- Check 7 of `build-log-check.mjs` finds `inline` or `docs` in any of the first three `Done:` fields. It flags a value outside its own field.
- `build-log-mark.mjs Done` refuses a class outside the five classes. It also refuses an inline or docs unit with no earlier `RED:` and `GREEN:` line.
- Rule `dispatch-done-line` states the field order and the refusal. ADR-0365 records the decision.
- Three new suites cover the change. The suite `test-0000630-req-001-marker-inside-block.sh` now calls `Done` with tier `primary`.

## Why

A consumer log wrote `(inline, primary, none, ...)`. Rule 7 read the second field as the tier and skipped every unit. Backlog entry 0000648 filed the gap.

## Deviations

- The agent ran units U1 to U4 inline and dispatched no subagent, because each unit is one small change.

## Validation results

- The three new suites and the impact suites pass.

## Skipped phases

None.
