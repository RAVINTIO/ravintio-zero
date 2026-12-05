# Changelog (0000742-plan-batch-guard-pin-rules, 5 Dec 2026)

**Feature:** Plan rules for batches, guard bypasses, and pins
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- The plan skill has a new reference, `references/plan-rules.md`. The Pack Index of the skill has a row for it.
- If two or more units share a batch and run inline, the plan lists them as one unit.
- A requirement that changes a guard or a hook lists each bypass form, with one acceptance criterion for each. A bypass form is an input that could get past the changed check.
- The requirement template has a conditional `## Bypass forms` section.
- Each new or changed dependency gets a `Pin:` line in the build log.
- The plan compares the pin with the server that the project installs.
- If a pin is below the latest release, its `Pin:` line states the reason.
- The new suite `test-0000742-req-001-003-plan-rules.sh` checks the following:
  - the text of the new rules
  - the Pack Index row
  - matching copies of the changed pack files in `src/ravintio-zero/` and `ravintio-zero/`
- The step pulls in backlog entries 0000681, 0000701, and 0000721.

## Why

Earlier runs needed rework that a plan rule can prevent:

- In run 0000625, check 11 of `build-log-check.mjs` blocked P4 after the agent built three units in one inline batch.
- In run 0000643, the P3 security review found two bypass forms in a `gate-write` change.
- In the same run, a step pinned a client for a version 3 server, but the Compose file ran version 4.

## Deviations

- The first edit of `docs/how-zero-works.md` failed its shape suite in P2. The step joined two sentences, and filed backlog entry 0000781.

## Validation results

- The baseline of the base commit passed 593 feature suites and 19 regression suites.
- The new suite and the suites that name a touched file passed in a clean clone.
- The step left the full run on `HEAD` to CI.
- No run observed the comparison with an installed server or the reason for a lower pin. Both stay `unverified (docs only)`.

## Skipped phases

None.
