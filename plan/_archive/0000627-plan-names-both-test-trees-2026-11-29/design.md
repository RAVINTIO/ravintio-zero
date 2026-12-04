# Design - 0000627-plan-names-both-test-trees

## Feature
- Problem: The plan's Test impact scan has a `New test file` cause but no instruction to list the `src/ravintio-zero/tests/` copy. A step that writes a test to `ravintio-zero/tests/` only fails CI on `sync-installed.mjs --check`. The error reads `extra: tests/...`. The local suite misses it during an initiative.
- Adoption mode: standard-iterative (signal: `plan/_archive/` beside `src/`)
- Feature ID: 0000627-plan-names-both-test-trees
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)
- Track: light, with the initiative self-confirmation of I-C Run
- Version: last known 0.158.0, bump minor, planned 0.159.0. The merge queue sets the released version.
- Source: backlog entries 0000590 and 0000596, pulled in by the step row. Both ask for the same plan change.

## Product Layer
- User stories:
  - US-001: As a pack maintainer, I want the plan to list the `src/ravintio-zero/tests/` copy of each new test, so that CI passes the sync check.
- Acceptance criteria confirmed: 2
  - AC-001: The `piv-cause-new-test-file` cause in `test-impact-causes.md` tells the plan to list `src/ravintio-zero/tests/` as a second write target for each new test file.
  - AC-002: A regression test in each test tree checks that the cause names that path.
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
- In: extend the `piv-cause-new-test-file` cause in `ravintio-plan/references/test-impact-causes.md` with the source-tree copy. One regression test in each test tree. A `docs/` note if the docs record plan rules.
- Out: a change to `sync-installed.mjs`, a change to the implement skill, and a change to the CI workflow.
- Deferred: nothing deferred.

## Assumptions
- The plan reads `test-impact-causes.md` on every run. Impact if wrong: the cause goes unread and the miss repeats.
- Both pack trees stay identical. Impact if wrong: a mirror test fails and the step syncs the trees.

## Risks
- A suite pins the old cause text or a byte cap. Likelihood low, impact low. The step updates the pin and logs a `Rework:` line per the chart.
- The new sentence breaks the prose check. Likelihood low, impact low. The step runs the prose check on both files.

## Dependencies
- Upstream: none
- Downstream: step 15 edits the same file and runs after this step
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - new-test-source-copy | ravintio-implement | Text edit with one regression test |

## Repo Instructions
Four files in `ravintio-overrides/instructions/` apply: local git only, prefer subagent decomposition, ship pushes and raises the PR, and standing setup refresh approval.

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 29 Nov 2026 @ 12:51 p.m. GMT
