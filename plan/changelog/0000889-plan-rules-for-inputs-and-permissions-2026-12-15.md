# Changelog (0000889-plan-rules-for-inputs-and-permissions, 15 Dec 2026)

**Feature:** Plan rules for inputs and permissions
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `plan-rules.md` holds six new rules in both trees. Three headings group them.
- `plan-state-reset` asks a requirement that adds state to a long-running script to name what resets it.
- `plan-input-sample` asks a unit that parses another program's file to hold a sample from a real run.
- `plan-permission-exclusions` asks the plan to read the text that a permission points to. Each action it must exclude gets a criterion.
- `plan-contained-process-cases` asks a unit that contains a process to list what that process leaves behind and what the parent hands it.
- `plan-living-docs-triggers` asks the plan to match unit files to the `update_when` globs and list each triggered doc in the living docs unit.
- `plan-test-impact-unit` asks the plan to turn each Test impact row that needs an edit into a unit or a checklist line.
- The Pack Index row for `plan-rules.md` in the plan `SKILL.md` names the new triggers. The file keeps 213 lines.
- A new suite pins the six rules. `docs/architecture-overview.md` and `docs/how-zero-works.md` describe them.
- This step builds backlog entries 0000755, 0000765, 0000770, 0000782, 0000774, and 0000786.

## Why

Reviews and CI found six kinds of plan gap after the code landed. Each gap cost a rework loop. The new rules put each check into the plan.

## Deviations

- The step wrote no ADR. The six rules follow the existing rule file pattern.
- The rules went into `plan-rules.md`, because the plan scan keeps its 25-line cap.
- The step trimmed the cause list in `docs/architecture-overview.md` to stay under its word limit.

## Validation results

- The full clean-clone suite passed with 655 suites and the 19 regression suites. The base commit passed with 654.
- 17 affected suites passed.
- Security review: overall risk low, no critical or high finding.
- `docs-check.mjs check`, `prose-check.mjs check`, `pack-facts.mjs --check`, and `sync-installed.mjs --check` pass.

## Skipped phases

None
