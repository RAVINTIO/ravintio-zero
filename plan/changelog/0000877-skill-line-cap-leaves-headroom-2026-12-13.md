# Changelog (0000877-skill-line-cap-leaves-headroom, 13 Dec 2026)

**Feature:** Skill line cap leaves headroom
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `ravintio-ship` holds its changelog, build assessment, PR, main-PR, and initiative rules in `references/ship-steps.md`.
- `ravintio-implement` holds its documentation and dispatch rules in `references/implement-docs.md` and `references/implement-dispatch.md`.
- Every rule anchor and rule text stays word for word. The skill files total 1564 lines, 156 under the 1720 cap.
- The plan skill gains the rule `plan-skill-free-lines`. A plan that edits a skill records `Free lines under the cap: {n} of 1720` under `## Test impact`.
- Two new suites hold the headroom at 1600 lines or fewer and check the plan rule.
- `docs/architecture-overview.md` and `docs/how-zero-works.md` describe the new layout.

## Why

All skill files held 1720 of 1720 lines, so the next added line failed the cap suites. Backlog entry 0000787 asked for headroom so parallel steps can add rules.

## Deviations

- The chart said to move rules into references that the skill already points to. Ship and implement had none, so each gained its own reference files.
- The implement skill holds a pointer line under each moved heading, with no Pack Index.
- The agent changed 14 suites and one trace hash to read the moved text, and logged each as a `Pin update:` line.

## Validation results

- Clean clone of `HEAD`: 640 feature suites and 19 regression cases passed.
- Security review: overall risk low, no critical or high finding.
- `docs-check.mjs check` and `ship --base` both exit 0.

## Skipped phases

None.
