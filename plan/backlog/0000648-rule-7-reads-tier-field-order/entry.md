---
title: "Backlog Entry: 0000648 - Rule 7 misses a Done line with the fields out of order"
summary: "build-log-check.mjs rule 7 reads the second field of a Done line as the tier, so a Done line that lists the tier first skips the RED and GREEN check."
status: "open"
priority: "high"
theme: "pipeline"
---
# Backlog Entry: 0000648 - Rule 7 misses a Done line with the fields out of order

**Source feature:** none (human request)

**Source phase:** none (human request)

**Deferral source:** human request

**Date filed:** 2026-11-28

---

## Problem

The standard form of a unit's `Done:` line is `- Done: {unit} ({class}, {tier}, {effort}, {timestamp})`. Rule 7 of `ravintio-zero/scripts/build-log-check.mjs` checks for `RED:` and `GREEN:` lines only when `fields[1] === "inline"` or `fields[0] === "docs"`.

In the consumer `claude-code-launcher`, initiative 0000041 delivered on 2026-11-28. Steps 4 and 7 wrote every inline unit as `- Done: U-tui (inline, primary, none, ...)`. The second field held `primary`, so rule 7 skipped each unit. Neither step has a `RED:` or `GREEN:` line for any inline unit. The check passed both logs.

The delivery session found the gap and logged a `Deviation:` line in each archived build log:

- `plan/_archive/0000052-session-tui-2026-11-28/build-log.md`
- `plan/_archive/0000055-tui-animated-characters-2026-11-28/build-log.md`

No record shows a failing test before each unit in those steps.

A related gap comes from the consumer's backlog entry 0000059. In step 3 of the same initiative, unit `U-cli` logged `Done:` with no `RED:` and no `GREEN:` line. Rule 7 found that gap only at P3, after P2 closed. The fix then needed late RED lines and a new test.

## Suggested Action

- Rule 7 finds `inline` in any field of the `Done:` line, or it fails a `Done:` line whose fields break the standard order.
- `build-log-mark.mjs` writes the fields in the standard order, so an agent never types them by hand.
- Fold in consumer entry 0000059. Run the rule 7 check for one unit when its `Done:` line lands in P2. A unit with no RED line then stops before the next unit starts.

A test feeds rule 7 a log with `(inline, primary, none, ...)` and no RED line. The check fails.

## Why Deferred

Found in a consumer repo during an initiative run. The fix belongs to the pack, not the consumer.
