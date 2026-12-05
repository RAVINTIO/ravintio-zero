---
title: "Feature Brief - The status script warns about uncommitted entries"
summary: "The status script reports untracked backlog entries, and a delivery helper renumbers the ones that clash."
status: "approved"
version: "0.1.0"
---
# Feature Brief - The status script warns about uncommitted entries

**Feature ID:** 0000739-status-warns-uncommitted-entries

Source: backlog entry 0000732, pulled in by initiative 0000733 step 6.

## Business goal

During initiative 0000613, sessions outside the driver left 16 backlog entries uncommitted. Each id clashed with a merged entry, and nothing reported it. The coordinator renumbered them by hand.

## User stories

- US-001: As a coordinator, I see each untracked backlog entry in the status view, so that I can act while the run goes on.
- US-002: As a coordinator, I renumber clashing entries with one command at delivery, so that I make no manual edits.

## Acceptance criteria

- [ ] The status script prints one warning line for each untracked folder under `plan/backlog/` in the main working tree.
- [ ] If the folder's id is at or below the initiative branch's `.next-id`, the line says so.
- [ ] If the initiative branch already holds the id, the line names the entry that holds it.
- [ ] A helper renumbers the clashing entries from the base counter.
- [ ] The helper rewrites cross-references between the untracked entries.
- [ ] A fixture with 3 clashing entries and one cross-reference gets 3 fresh ids.
