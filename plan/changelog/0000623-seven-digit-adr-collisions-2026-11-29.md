# Changelog (0000623-seven-digit-adr-collisions, 29 Nov 2026)

**Feature:** ID collisions accept seven-digit ADR ids
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `id-collisions.mjs` matches ADR numbers of four to seven digits.
- The module gives a renamed ADR the width of its old number. It writes the counter at the wider of the two widths.
- A padded title such as `ADR 0000003:` keeps its padding.
- One suite covers seven-digit, padded, no-counter, six-digit, and mixed-width worlds.

## Why

The consumer `claude-code-launcher` names ADRs with seven digits. Two parallel steps there added the same numbers, and the module found no collision. The coordinator renumbered the files by hand. Backlog entry 0000600 filed the gap.

## Deviations

- The agent wrote no ADR. The change widens one pattern and holds no ADR criterion.
- The agent ran U-001 and U-002 inline and dispatched no subagent, because each unit is one small change.

## Validation results

- The new suite and the id-collisions and queue branch suites pass in both trees.

## Skipped phases

None.
