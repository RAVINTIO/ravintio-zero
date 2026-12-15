# Changelog (0000890-plan-rules-for-guards-and-p3-runs, 15 Dec 2026)

**Feature:** Plan rules for guards and P3 runs
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `plan-rules.md` holds four new rules in both trees.
- `plan-p3-run-method` asks the plan to name the P3 run method for a criterion that needs a driving script. The script becomes a suite case under the Component Paths.
- `plan-guard-text-forms` asks a guard on free text to list Markdown marks, spacing, letter case, and a changed prefix as bypass forms.
- `plan-guard-input-source` asks the plan where a guard reads each input. Each working tree read gets a bypass row and a criterion.
- `plan-ui-message-read` asks the plan to read the code that draws a named UI message and to list that file in the branch-point reads table.
- `piv-cause-workflow-job` also asks for each file name, script name, and variable name that a workflow edit adds. The scan greps the tests for each one.
- The Pack Index row for `plan-rules.md` in the plan `SKILL.md` names the new triggers. The file keeps 213 lines.
- A new suite pins the five texts. `docs/architecture-overview.md` and `docs/how-zero-works.md` describe them.
- This step builds backlog entries 0000796, 0000805, 0000809, 0000816, and 0000821.

## Why

Five runs found gaps that the plan phase should have caught. Each gap cost a rework loop or a stop. The new rules put each check into the plan.

## Deviations

- The step wrote no ADR. The rules follow the existing rule file pattern.
- The step shortened step 6 in `docs/how-zero-works.md` and removed one pre-announcing sentence from `docs/architecture-overview.md` to stay under their word limits.
- The architecture overview names the guard rules only. The P3 run and UI message rules sit in the plan reference.

## Validation results

- The baseline run on the base commit passed 664 feature suites and 19 regression suites.
- 24 affected suites passed locally. The full run on this branch goes to CI, as the chart decision row allows.
- Security review: overall risk low, no critical or high finding.
- `docs-check.mjs check`, `prose-check.mjs check`, `pack-facts.mjs --check`, and `sync-installed.mjs --check` pass.

## Skipped phases

None
