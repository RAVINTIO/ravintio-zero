---
title: "Backlog Entry: 0000732 - The status script warns about uncommitted backlog entries"
summary: "Sixteen backlog entries sat uncommitted in the main working tree during initiative 0000613, and each id clashed with a merged entry."
status: "open"
priority: "medium"
theme: "initiative-tooling"
---
# Backlog Entry: 0000732 - The status script warns about uncommitted backlog entries

**Source feature:** none (initiative retrospective)

**Source phase:** I-E Delivery

**Deferral source:** retrospective `plan/retrospectives/0000613-full-backlog-initiative-2026-12-04.md`

**Date filed:** 2026-12-04

---

## Problem

During initiative 0000613, sessions outside the driver filed 16 backlog entries into the main working tree and left them uncommitted. They reserved ids from the local `plan/backlog/.next-id`, which lagged the initiative branch. Meanwhile, the steps reserved the same ids on their own branches.

By 2026-12-04, every one of the 16 ids clashed with a merged entry. Coordinator PR #303 renumbered them to 0000702 to 0000717 by hand. A first attempt failed, because macOS `sed` has no `\b`.

Nothing reported the uncommitted entries while the run went on. `initiative-status.mjs` reads the driver and the steps only.

## Wanted outcome

- `initiative-status.mjs` prints one warning line for each untracked folder under `plan/backlog/` in the main working tree.
- The line also says when that folder's id is at or below the initiative branch's `.next-id`.
- A delivery helper renumbers such entries from the base counter and rewrites their cross-references.

## Tests

- A fixture with one untracked entry folder prints the warning.
- A fixture whose untracked id is already used on the branch names the clash.
- The renumber helper maps 3 entries, with one cross-reference, to fresh ids.

## Why Deferred

The initiative retrospective found it at I-E Delivery, after every step had merged.
