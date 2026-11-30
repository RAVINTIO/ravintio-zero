# Changelog (0000657-retrospective-in-every-step, 30 Nov 2026)

**Feature:** Ship writes a retrospective in every step
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- Rule `rm-ship-retro` needs a retrospective record in each initiative step. If the skill writes none, ship stops with `Blocked:`. Outside an initiative, `Retrospective: none` needs a reason.
- New script `initiative-retro-check.mjs` lists each initiative step with no record. I-E Delivery runs it and a gap never blocks delivery.
- `initiative-ready.mjs --pr` reads the file back and prints `Ready:` only if it holds the PR number.
- Rules `rm-ship-initiative-ready` and `rm-advance-ready` name `ready` as the last action and a failed read-back as `Blocked:`.
- Four new suites cover the change. ADR-0369 records the decision.
- The agent pulled in backlog entries 0000651 and 0000686, and filed 0000687 and 0000688 for the parts outside the ship lane.

## Why

Step 6 of a consumer initiative shipped with `Retrospective: none`. A step of this initiative also replied `Ready:` with no `ready` file, which stopped the driver for about five hours.

## Deviations

- The agent dispatched one subagent for the P1 artifacts and ran every code unit inline.
- The log marks U2 and U3 as the unit U2-U3, because one test run showed both RED.

## Validation results

- The full suite passes in a clean clone: 552 feature suites and 19 regression suites. The baseline held no failure.

## Skipped phases

None.
