# Changelog (0000891-build-log-mark-script-and-template, 13 Dec 2026)

**Feature:** Build log mark script and template
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `build-log-mark.mjs` writes each marker line into the open phase block. A step types no build log line by hand.
- The script gains the kinds `in-progress`, `tests-run`, and `rework`.
- `Close P{n}` fills `End` and `Wall clock` and adds the `Complete: P{n}` line. It refuses a missing block, a closed block, or an unreadable `Start`.
- The build log template names the close rules.
- The implement skill states the marker form.
- ADR-0401 records the decision. The living docs describe the new behaviour.

## Why

Steps typed marker and close lines by hand, so times and wall clocks disagreed with `build-log-check.mjs`. Backlog entries 0000664, 0000671, 0000673, 0000712, 0000759, and 0000780 asked for one script to write them.

## Deviations

- Three code units share one suite, and the template and skill units share another. The plan named one suite for each unit.
- The agent updated one pinned suite, `test-0000630-req-001-marker-inside-block.sh`, to the new block placement.
- The P3 wall clock of 494 minutes spans a gap between sessions.

## Validation results

- Step suites: 11 and 6 passed. Related suites: 15 and 1 passed.
- The agent left the full suite to CI, as the chart decision says.
- Security review: overall risk low, no critical or high finding.
- `prose-check.mjs` exits 0 for each changed doc.

## Skipped phases

None.
