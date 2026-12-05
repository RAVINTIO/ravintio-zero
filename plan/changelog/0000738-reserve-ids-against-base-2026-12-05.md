# Changelog (0000738-reserve-ids-against-base, 05 Dec 2026)

**Feature:** Steps reserve ids against the base counter
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- In an active initiative, `reserve-id.mjs` starts a block at the higher of the local counter and the counter on `origin/{initiative branch}`.
- The rule covers `plan/backlog/.next-id` and `docs/adr/.next-id`.
- If the script can't read `origin`, it warns and uses the local counter.
- A new suite, `test-0000738-req-001-002-reserve-above-base.sh`, in both pack trees
- ADR-0382
- One rule in `roadmap-standards.md`
- Updates to `docs/architecture-overview.md`, `docs/how-zero-works.md`, and `component.yml`
- Guards that stop tracked repo content from supplying git configuration to the read

## Why

A step worktree held the counter value that its branch started with. Parallel steps then reserved ids that merged steps had spent. Backlog entries 0000677, 0000697, and 0000710 reported the fault.

## Deviations

The plan renamed REQ-002 after design confirmation, so the Skill Map in `design.md` changed to match.

## Validation results

- The new suite passes 60 checks.
- The full local suite passed 607 suites and failed 1, which passes alone (backlog 0000754).
- The security review found one High fault, which let a hostile repo run a command. This change fixes it.
- Six acceptance criteria verified by running the script against GitHub

## Skipped phases

None.
