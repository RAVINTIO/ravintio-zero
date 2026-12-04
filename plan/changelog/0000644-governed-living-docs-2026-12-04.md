# Changelog (0000644-governed-living-docs, 04 Dec 2026)

**Feature:** Governed living docs with doc manifests
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- Each file in `docs/` has a manifest in `docs/manifest/`. One `decision record` manifest governs `docs/adr/`.
- `scripts/docs-check.mjs check` fails on each of these:
  - an unlisted heading
  - a passed limit
  - a history marker
  - a change word
  - a long sentence
  - passive voice
- `gate-write` refuses a write to a doc that has no manifest, and names the manifest.
- `docs-check.mjs ship` fails a triggered doc that the branch leaves alone. It also fails a rewritten, deleted, or renamed ADR.
- Pre-commit and CI run the check. Setup writes starter manifests, which only warn.
- The implement, ship, and plan skills carry the rules. No template asks for a `Last updated:` line.
- Every doc in this repo passes. The decisions index lists each ADR with its title and status only.
- The version policy now covers every dependency that a step chooses, and the plan skill checks the registry.
- ADR-0378 to ADR-0380 record the decisions. Backlog entry 0000724 records an evaluation runner fault.

## Why

Nothing limited what a doc held, so docs filled with change records and long prose. Backlog entry 0000645 asked for the rules. Two queue items added the backlog entry and the version rule.

## Deviations

- The existing docs needed no split, because each passes within one file.
- The check skips code spans and the rows of an ADR index, which quote literal values and record titles.
- The check does not hold an approved-word list.
- The units ran inline without the test-writer and implementer subagents. One fresh-context review covered the code.

## Validation results

- The full suite passed in a clean clone: 587 feature suites and 19 regression suites, with no failure.
- The static checks and `docs-check.mjs ship` exit 0.
- Execution checks in a scratch consumer repo passed for setup, the write rule, the check, and ship.
- The code review found 2 high and 3 medium issues, and the step fixed each. No critical or high finding stays open.
- No live agent run followed the new skill text.

## Skipped phases

None.
