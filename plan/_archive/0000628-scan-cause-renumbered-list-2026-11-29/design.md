# Design - 0000628-scan-cause-renumbered-list

## Feature
- Problem: A run that renumbers a list breaks suites that pin the old numbers. The plan's Test impact scan has no cause for it. Step 15 of initiative 0000559 renumbered the Discovery Start Actions, and P2 found two unlisted suites, `test-0000151-req-011` and `test-0000321-req-004-pickup-text`.
- Adoption mode: standard-iterative (signal: `plan/_archive/` beside `src/`)
- Feature ID: 0000628-scan-cause-renumbered-list
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)
- Track: light, with the initiative self-confirmation of I-C Run
- Version: last known 0.162.0, bump minor, planned 0.163.0. The merge queue sets the released version.
- Source: backlog entry 0000594, pulled in by the step row.

## Product Layer
- User stories:
  - US-001: As a pack maintainer, I want the plan to grep for pinned list numbers, so that P2 finds no late surprise.
- Acceptance criteria confirmed: 2
  - AC-001: `test-impact-causes.md` holds a `Renumbered list` cause that tells the plan to grep the tests for `step {n}`, `^{n}\.`, and fixtures that hold the list.
  - AC-002: The scan keeps its 22-line cap, and a regression test in each test tree checks the cause.
- Constraints: A pack edit lands in `src/ravintio-zero/` and `ravintio-zero/` together. A new test goes in both test trees. Every sentence follows `ravintio-zero/standards/writing-standards.md`.
- Integrations: none

## Architecture Layer
- Latency target: not applicable, text change
- Availability target: not applicable, text change
- Scalability target: not applicable, text change
- Security: no auth, no authorisation change. Data classification: none.
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Markdown skill text, Bash regression tests, Node 20 scripts, GitHub Actions CI. Build target: none.
- Components: `ravintio-zero`, the pack that holds the plan skill and its tests
- Data ownership: `ravintio-zero` owns the skill files and the tests. No other component writes them.
- Deployment: pack files in the repo, no runtime
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In: add a `piv-cause-renumbered-list` cause to `ravintio-plan/references/test-impact-causes.md`. Merge the pointer sentence of `ravintio-plan/SKILL.md` into the scan paragraph, so the scan stays at 22 lines. One regression test in each test tree.
- Out: a change to the cap suites, a change to `sync-installed.mjs`, and a change to the implement skill.
- Deferred: nothing deferred.

## Assumptions
- The plan reads `test-impact-causes.md` on every run. Impact if wrong: the cause goes unread and the miss repeats.
- Both pack trees stay identical. Impact if wrong: a mirror test fails and the step syncs the trees.

## Risks
- A suite pins the SKILL.md pointer line. Likelihood low, impact low. The step updates the pin and logs a `Rework:` line.
- The new sentence breaks the prose check. Likelihood low, impact low. The step runs the prose check on both files.

## Dependencies
- Upstream: step 14, merged
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - renumbered-list-cause | ravintio-implement | Text edit with one regression test |

## Repo Instructions
Four files in `ravintio-overrides/instructions/` apply: local git only, prefer subagent decomposition, ship pushes and raises the PR, and standing setup refresh approval.

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 29 Nov 2026 @ 8:24 p.m. local

## Deviations
| Item | Design | Built | Reason |
|------|--------|-------|--------|
| Check 10 of `build-log-check.mjs` | Not in scope | Check 10 reads the first-parent line without merges, so a base commit that arrives through a merge never counts as the first artifact commit | The check blocked this step at 2026-11-29T21:13Z. Queue item `step-15-check-10-base-merge` chose the fix. The P2 start stays as logged. |
