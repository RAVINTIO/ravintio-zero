---
title: "Retrospective: 2026-11-29 - Queue resolves living doc conflicts"
summary: "A blameless review of feature 0000616, and the change it files."
status: "open"
---
# Retrospective: 2026-11-29 - Queue resolves living doc conflicts

**Mode:** run
**Feature:** 0000616-queue-resolves-living-docs

## What helped

- The P0 read of `shared-files.mjs` showed the resolver already covered two docs and ADR renumbering. The step shrank to an allowlist change. Evidence: `plan/current/discovery.md`, finding list.
- The new resolver cleared the step's own merge conflict at ship. The conflict was one `Last updated:` line. Evidence: merge commit `0000616: Merge the initiative branch`.

## What slowed the run

- The build log check failed on a missing `Complete: P{n}` line and a wall clock that differed by more than one minute. The template shows neither rule. Evidence: `build-log-check` output at ship.
- The backlog pull-in deleted no entry folder at P0. The gap showed only at ship, so the folder and index went out in a late commit. Evidence: commit `0000616: Pull in backlog entry 0000598`.
- The full suite takes about 30 minutes. The step ran the impact suites and left the full run to CI, as the chart row allows.

## What to try next

- Show the phase close rules in the build log template (filed below).
- Keep the P0 pull-in check in the orchestrator text. It already says pull-in deletes the folder, so the gap was in the run and not in the text.

## Keep

- Read the existing module before sizing a backlog entry.

## Change

| Change | Owner | Where | Verified by |
|--------|-------|-------|-------------|
| Name the `Complete:` line and the wall clock rule in the build log template | Pack maintainers | `ravintio-zero/templates/build-log.template.md` | A test that reads the template |

## Filed items

- `plan/backlog/0000673-build-log-template-phase-close-rules/entry.md`
