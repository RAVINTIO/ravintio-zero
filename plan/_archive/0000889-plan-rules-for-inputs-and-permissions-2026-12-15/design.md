# Design - 0000889-plan-rules-for-inputs-and-permissions

## Feature
- Problem: Reviews and CI find six kinds of plan gap after the code lands. The plan skill has no rule that closes them.
- Adoption mode: standard-iterative (signal: archive beside source)
- Feature ID: 0000889-plan-rules-for-inputs-and-permissions
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)

## Product Layer
- User stories:
  - US-001: As a plan author, I name what resets the state that a requirement adds to a long-running script. A later run then inherits none of it (0000755)
  - US-002: As a plan author, I read the text that a permission points to. Each action it must exclude then gets a criterion (0000765)
  - US-003: As a plan author, I list what a contained process leaves behind and what the parent hands it. P3 then finds no late abuse case (0000770)
  - US-004: As a plan author, I hold a real sample of another program's file. A parser test then reads real output (0000782)
  - US-005: As a plan author, I match each unit's files to the `update_when` globs. The living docs unit then lists every triggered doc (0000774)
  - US-006: As a plan author, I turn each Test impact row that needs an edit into a unit or a checklist line. No edit then lacks an owner (0000786)
- Acceptance criteria confirmed: 7 (see `feature-brief.md`)
- Constraints: every existing `assert_rule` pin on the plan skill keeps passing. The plan `SKILL.md` adds no line. Both trees hold the same files.
- Integrations: none

## Architecture Layer
- Latency target: not applicable, a text change
- Availability target: not applicable
- Scalability target: not applicable
- Security: no auth change. Data classification: none. Rules 0000765 and 0000770 push abuse cases into the plan, which strengthens review.
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Markdown and Bash suites. CI is GitHub Actions. Build target: local.
- Lint and format: none
- Components: `ravintio-zero` pack, which holds the plan skill and its `references/plan-rules.md`
- Data ownership: the pack component owns its files. No dataset.
- Deployment: none. The installed copy under `ravintio-zero/` mirrors `src/ravintio-zero/`.
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/

## Scope
- In: add six anchored rules to `plan-rules.md`, in both trees. Reword the Pack Index row in the plan `SKILL.md` so it names the new triggers. Add one suite that pins the six rules, in both trees.
- Out: a change to the plan scan section, any guard, or the P2 pre-flight rule.
- Deferred: nothing deferred.

Placement of each rule, all in `references/plan-rules.md`:
- 0000755: `plan-state-reset`, section `State and inputs`.
- 0000782: `plan-input-sample`, section `State and inputs`.
- 0000765: `plan-permission-exclusions`, section `Permissions and contained processes`.
- 0000770: `plan-contained-process-cases`, section `Permissions and contained processes`.
- 0000774: `plan-living-docs-triggers`, section `Living docs and Test impact`.
- 0000786: `plan-test-impact-unit`, section `Living docs and Test impact`.

Design choice for entry 0000786: the entry names only the plan skill. The scan section of `SKILL.md` holds its 25-line cap, so the rule goes in the reference file and the Pack Index row names its trigger.

Design choice for entry 0000770: entry 0000701 covers guard changes, and `plan-guard-bypass-list` already holds that rule. The new rule covers a unit that contains another process and leaves the guard rule unchanged.

## Assumptions
- The Pack Index row can name six more triggers with no new line - impact if wrong: `SKILL.md` grows past its pinned size.
- No other rule uses these ids - impact if wrong: `assert_rule` finds two anchors.

## Risks
- A new sentence drops a key term that an existing `assert_rule` suite pins. Likelihood low, impact low. The pinning suites catch it in P2.
- A long sentence fails the pack wording tests. Likelihood medium, impact low. Keep sentences under 25 words.

## Dependencies
- Upstream: none
- Downstream: plans of later steps read the new rules
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - state reset and input sample (0000755, 0000782) | ravintio-implement | A text edit with a pinning suite |
| REQ-002 - permission exclusions and contained process (0000765, 0000770) | ravintio-implement | Same file, same suite |
| REQ-003 - triggered docs and Test impact unit (0000774, 0000786) | ravintio-implement | Same file, same suite |

## Repo Instructions
- Git permissions: fetch, pull, push, and `gh pr create` need no asking. Work on a `feat/` branch. Never commit to `main` or merge into `main`.
- Commit granularly and continuously.
- Prefer subagent decomposition for long tasks.
- Ship pushes and raises the PR and never merges into `main`.
- Standing approval for the setup refresh: only the exact command `ravintio-zero/setup.sh claude-code --strict-orchestrator`.

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 15 Dec 2026 @ 05:15 AM local
