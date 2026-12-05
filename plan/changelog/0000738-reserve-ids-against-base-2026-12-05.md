# Changelog (0000738-reserve-ids-against-base, 05 Dec 2026)

**Feature:** Steps reserve ids against the base counter
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- In an active initiative, `reserve-id.mjs` starts a block at the higher of the local counter and the counter on `origin/{initiative branch}`.
- The rule covers `plan/backlog/.next-id` and `docs/adr/.next-id`.
- If the script can't read `origin`, it warns and uses the local counter.
- A new suite, `test-0000738-req-001-002-reserve-above-base.sh`, in both pack trees.
- ADR-0382, one rule in `roadmap-standards.md`, and updates to `docs/architecture-overview.md`, `docs/how-zero-works.md`, and `component.yml`.

## Why

A step worktree held the counter value that its branch started with. Parallel steps then reserved ids that merged steps had spent. Backlog entries 0000677, 0000697, and 0000710 reported the fault.

## Deviations

The plan renamed REQ-002 after design confirmation, so the Skill Map in `design.md` changed to match.

## Validation results

Pending.

## Skipped phases

None.
