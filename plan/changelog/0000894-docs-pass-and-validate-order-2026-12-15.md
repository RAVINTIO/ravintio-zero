# Changelog (0000894-docs-pass-and-validate-order, 15 Dec 2026)

**Feature:** Docs pass and validate order
**Version:** set by the merge queue at merge
**PR:** pending, updated at Step 9

## What changed

- The implement skill runs the docs edit pass before the P2 full suite. The new rule `implement-docs-pass-before-suite` sits in `implement-docs.md`.
- The docs edit pass in both skills also runs `docs-check.mjs check` and each suite that names an edited doc.
- The validate skill runs the docs edit pass and the security review with its fixes before a full run or a reuse check. The new rule `p3-edits-before-suite` says so.
- The fast batch starts the P3 full suite after the security review.
- Both skills pass the suite command as `sh -c '{command}'` in single quotes.
- `suite-reuse.mjs` reads the final summary block only. It refuses a summary with a changed path, a changed skill, or an undiscovered file. It also refuses a verdict that contradicts the exit code and an output with no totals line of its own.
- `suite-reuse.mjs` runs git with replace refs and `core.fsmonitor` off.
- ADR-0406 records the order. Two new suites pin the rules and the script.
- This step builds backlog entries 0000793, 0000814, 0000785, 0000773, and 0000776.

## Why

A late docs edit or security fix made the P2 full suite stale. A step then paid for a second run of 30 to 50 minutes. The new order lets P3 reuse the P2 run.

## Deviations

- The strict-mode ack write made the P2 run stale for reuse, so P3 ran its own suite.
- The P0 baseline rule still quotes its command in double quotes. The entry names the implement and validate skills only.
- `sync-installed.mjs` restored one installed suite that differed from its source copy.

## Validation results

- The full clean-clone suite passed with 657 suites and the 19 regression suites. The base commit passed with 655.
- Security review: overall risk low, no critical or high finding. The step fixed the first low finding.
- `docs-check.mjs check`, `prose-check.mjs check`, `pack-facts.mjs --check`, and `sync-installed.mjs --check` pass.

## Skipped phases

None
