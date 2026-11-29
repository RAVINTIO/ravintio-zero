# Changelog (0000617-build-log-marker-order, 29 Nov 2026)

**Feature:** Build log check rejects out-of-order markers
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `build-log-check.mjs` has three new checks. Each finding names the unit or phase and the line number.
- Check 11 fails a log where three or more units share one `RED:` or `GREEN:` time.
- Check 12 fails a `RED:` line timed before the `In progress:` line of its unit.
- Check 13 fails a `Complete: P{n}` line timed more than one minute before the first commit of that phase's artefacts.
- Four suites cover the checks, and one runs the check on an archived clean log. ADR 0355 records the decision.
- `docs/architecture-overview.md` describes the new checks.

## Why

In initiative 0000544, logs passed the check with batched, backdated, and early markers. The markers did not show that each unit failed before it passed.

## Deviations

- Backlog entry 0000609 asked for an archive line on `Complete: P4`. Ship runs the check before the archive, so that rule would fail every step. Check 13 uses the changelog as the P4 artefact. ADR 0355 records this.
- A phase with no artefact commit has no finding, because a docs-only step has no P2 code commit.
- P1 added requirement REQ-004 for the fourth acceptance criterion.
- The agent ran all units inline, because U-001 to U-003 edit one script.

## Validation results

- 4 new suites and 11 suites that name the check pass.
- The check adds no finding to the archived 0000583 log.
- The full suite runs in CI. The local run did not finish in 29 minutes.

## Skipped phases

None.
