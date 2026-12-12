---
title: "Feature Brief - Steps reserve ids against the base counter"
summary: "reserve-id.mjs reads the counter on the initiative branch, so parallel steps stop reusing spent ids."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Steps reserve ids against the base counter

**Feature ID:** 0000738-reserve-ids-against-base

Source: backlog entries 0000677, 0000697, and 0000710, pulled in by initiative 0000733 step 5.

## Business goal

A step worktree holds the counter value that its branch started with. Parallel steps then reserve ids that merged steps already spent. The step renumbers by hand and can lose a CI run.

## User stories

- US-001: As a step session, I reserve a backlog id above the base counter, so that it is free on the initiative branch.
- US-002: As a step session, I reserve an ADR number above the base counter, so that two ADRs don't share a number.

## Acceptance criteria

- [ ] In an active initiative, if the counter on `origin/{initiative branch}` is higher, the reservation starts there.
- [ ] If the local counter is higher, the reservation starts at the local value.
- [ ] `docs/adr/.next-id` follows the same two rules.
- [ ] If `origin` can't be read, the script uses the local counter, prints a warning, and exits 0.
- [ ] With no active initiative, the script behaves as it does today.
