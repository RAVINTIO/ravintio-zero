# Design - 0000888-plan-scan-causes-for-doc-readers-and-pins

## Feature
- Problem: CI finds suites that the plan's Test impact scan never lists. They read a doc's limits, a fixed line window, a doc by heading, or the runner's discovery rule.
- Adoption mode: standard-iterative (signal: archive beside source)
- Feature ID: 0000888-plan-scan-causes-for-doc-readers-and-pins
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)

## Product Layer
- User stories:
  - US-001: As a plan author, I list each suite that reads an edited doc, so that a doc edit breaks no suite (0000864, 0000828)
  - US-002: As a plan author, I list each suite that reads a fixed line range, so that a longer header breaks none (0000676, 0000856)
  - US-003: As a plan author, I list the edits for each answer to a human stop, so that approval causes no rework (0000856)
  - US-004: As a P3 runner, I run a long full suite detached, so that a task time limit does not stop it (0000856)
  - US-005: As a plan author, I compare each new test file with the runner's discovery rule, so that the runner does not flag it (0000700)
- Acceptance criteria confirmed: 6 (see `feature-brief.md`)
- Constraints: every existing `assert_rule` pin on the plan and P3 skills keeps passing. The scan holds 25 non-blank lines or fewer. The plan `SKILL.md` holds 213 lines or fewer. Both trees hold the same files.
- Integrations: none

## Architecture Layer
- Latency target: not applicable, a text change
- Availability target: not applicable
- Scalability target: not applicable
- Security: no auth change. Data classification: none.
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Markdown and Bash suites. CI is GitHub Actions. Build target: local.
- Lint and format: none
- Components: `ravintio-zero` pack, which holds the plan skill, its references, and the P3 skill
- Data ownership: the pack component owns its files. No dataset.
- Deployment: none. The installed copy under `ravintio-zero/` mirrors `src/ravintio-zero/`.
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/

## Scope
- In: extend `test-impact-causes.md` within the 25-line scan budget. Add the human stop rule to `plan-rules.md` and name its trigger in the Pack Index row. Edit P3 test step 4 in place. Add one suite that pins the new text, in both trees.
- Out: a scanning script, a change to the scan cap, any guard, and `run-tests.sh`.
- Deferred: nothing deferred.

Placement of each change:
- 0000864 and 0000828: extend `piv-cause-fixture-pinned` (the living doc edit sentence) with the doc name grep, the manifest `limits`, and the trace file anchor grep.
- 0000676, 0000856, and 0000828: extend `piv-cause-fixture-pinned` or `piv-cause-reference-edit` with a line-window clause that greps `sed -n` and `head -` on each edited file, including a script header. P1 picks the bullet that keeps the scan at 25 lines.
- 0000700: extend `piv-cause-new-test-file` with the runner discovery rule.
- 0000856 human stop: new anchored rule `plan-human-stop-edits` in `plan-rules.md`, section `Living docs and Test impact`, with the trigger added to the Pack Index row text without a new line.
- 0000856 detached run: edit `piv-p3-test-step` in place.

## Assumptions
- Each cause fits by extending an existing bullet - impact if wrong: the scan passes 25 lines and `test-0000887` fails. P1 then moves a cause or merges two.
- The P3 test step takes one more sentence with no new line - impact if wrong: the skill line cap rises.

## Risks
- An edited sentence breaks a pinned `assert_rule` term. Likelihood low, impact low. The pinning suites catch it in P2.
- A long sentence fails the pack wording tests. Likelihood medium, impact low. Keep sentences under 25 words.

## Dependencies
- Upstream: none
- Downstream: plans of later steps read the new causes
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - doc and line-window causes (0000864, 0000828, 0000676) | ravintio-implement | A text edit with a pinning suite |
| REQ-002 - human stop edits and detached P3 run (0000856) | ravintio-implement | Same files, same suite |
| REQ-003 - runner discovery check (0000700) | ravintio-implement | Same file, same suite |

## Repo Instructions
- Git permissions: fetch, pull, push, and `gh pr create` need no asking. Work on a `feat/` branch. Never commit to `main` or merge into `main`.
- Commit granularly and continuously.
- Prefer subagent decomposition for long tasks.
- Ship pushes and raises the PR and never merges into `main`.
- Standing approval for the setup refresh: only the exact command `ravintio-zero/setup.sh claude-code --strict-orchestrator`.

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 15 Dec 2026 @ 03:01 PM local
