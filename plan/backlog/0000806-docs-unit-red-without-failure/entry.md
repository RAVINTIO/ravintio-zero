---
title: "Backlog Entry: 0000806 - A docs unit logs RED only after a check fails"
summary: "Step 13 logged RED and GREEN for a docs unit 19 seconds apart, with a note that no check failed."
status: "open"
priority: "low"
theme: "pipeline"
---
# Backlog Entry: 0000806 - A docs unit logs RED only after a check fails

**Source feature:** 0000746-build-log-check-fixes

**Source phase:** P2

**Deferral source:** coordinator finding on 2026-12-05, initiative 0000733

---

## Problem

Step 13 of initiative 0000733 logged `RED: living-docs` at 08:45:33 and `GREEN: living-docs` at 08:45:52 on 2026-12-05. A note followed: "living-docs has no executable check, so its RED and GREEN lines state no failing test run."

The initiative chart has a decision that a docs unit logs real `RED:` and `GREEN:` lines. A `RED:` line with no failing check does not meet it.

## Wanted outcome

- A docs unit runs a real check that fails before its `RED:` line. A `grep` for the new text or a prose check will do.
- If no check can fail, the unit logs `Skipped: RED` with the reason, not `RED:`.
- The build log check flags a `RED:` line followed by a no-failure note.

## Tests

- A suite checks that the implement skill names the docs RED rule.
- A suite feeds the build log check a docs unit with a no-failure note and checks that it flags it.

## Why Deferred

The coordinator found it while step 13 ran. One occurrence so far.
