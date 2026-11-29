# Design - 0000625-clean-clone-suite-gaps

## Feature
- Problem: Three suites fail in a clean clone and pass in the working tree. `test-0000037-req-004-remove-old-folder.sh` expects `core.hooksPath`, and a fresh clone sets none. `test-0000318-req-004-merge-guard-pinned.sh` diffs `merge-guard.mjs` against a historic branch ref. `test-0000450-req-004-report-format.sh` builds the repo root with `$ZERO_DIR/../..`. That path leaves the repo. The P3 clean-clone run reports each as `new:`. The agent then proves each one inherited by hand.
- Adoption mode: standard-iterative (signal: `plan/_archive/` beside `src/`)
- Feature ID: 0000625-clean-clone-suite-gaps
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)
- Track: full, with the initiative self-confirmation of I-C Run
- Version: last known 0.162.0, bump minor, planned 0.163.0. The merge queue sets the released version.
- Source: backlog entry 0000585, pulled in by the step row

## Product Layer
- User stories:
  - US-001: As a maintainer, I want three suites to pass or skip in a clean clone, so that P3 shows no `new:` failure.
- Acceptance criteria confirmed: 3
  - AC-001: In a clone with no `core.hooksPath`, `test-0000037-req-004-remove-old-folder.sh` exits 0. It skips check (b) and names the reason. When `core.hooksPath` has a value, the suite still asserts it.
  - AC-002: In a clone that holds a stale `origin/initiative/0000312-guards-history-and-test-noise` ref, `test-0000318-req-004-merge-guard-pinned.sh` exits 0. AC-1 and AC-2 still pin what the hook allows and blocks.
  - AC-003: `test-0000450-req-004-report-format.sh` finds the repo root from its own path. In a clean clone it reads `docs/decisions-index.md` and `docs/architecture-overview.md`, and exits 0.
- Constraints: A pack edit lands in `src/ravintio-zero/` and `ravintio-zero/` together. A new test goes in both test trees. Every sentence follows `ravintio-zero/standards/writing-standards.md`. No suite writes a file into the repo.
- Integrations: none

## Architecture Layer
- Latency target: not applicable, test change
- Availability target: not applicable, test change
- Scalability target: not applicable, test change
- Security: no auth, no authorisation change. The edit widens no guard and leaves `merge-guard.mjs` untouched. Data classification: none, the change holds no data.
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Bash regression tests, Node 20 scripts, GitHub Actions CI. Build target: none.
- Components: `ravintio-zero`, the pack that holds the three suites
- Data ownership: `ravintio-zero` owns the suites and the tests. No other component writes them.
- Deployment: pack files in the repo, no runtime
- API versioning: not applicable
- Entry choice: the entry allows a baseline entry only if a fix is out of reach. Each fix is within reach, so the step adds nothing to the baseline.

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In: fix the three suites in both test trees. Each suite sets up what it needs or skips with a named reason. One regression test per fix, in both test trees, that runs the suite in a throwaway clone. A `docs/` change log note if the docs record the suites.
- Out: a change to `merge-guard.mjs`, a change to `baseline-failures.mjs`, and a change to any other suite.
- Deferred: nothing deferred.

## Assumptions
- A test can build a throwaway clone with `git clone` under `$RAVINTIO_STEP_TMP` or `mktemp`. Impact if wrong: the regression tests skip with a named reason and the step reports the gap.
- Both test trees stay identical. Impact if wrong: a mirror test fails and the step syncs the trees.

## Risks
- A suite that skips hides a real regression. Likelihood medium, impact low. Each skip names its reason, and the other checks in the suite still run.
- Another suite pins the text of these three suites. Likelihood low, impact low. The step runs the suites that name them and logs a `Rework:` line for any pin.
- Step 14 and step 28 change files near these suites. Likelihood low, impact low. The lane runs steps in order.

## Dependencies
- Upstream: none
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - hooks-path-skip | ravintio-implement | Test edit with one regression test |
| REQ-002 - merge-guard-pin | ravintio-implement | Test edit with one regression test |
| REQ-003 - repo-root | ravintio-implement | Test edit with one regression test |

## Repo Instructions
- `custom-001-local-git-only.md`: the git permissions. Work on a `feat/` branch, push as commits land, and leave merges into `main` to the human.
- `custom-002-prefer-subagent-decomposition.md`: split long tasks into parallel subagents when the units are independent. State the reason when a task cannot split.
- `custom-004-ship-push-and-raise-pr.md`: ship pushes the branch and raises the PR, and never merges.
- `custom-006-standing-setup-refresh-approval.md`: the standing approval for one exact setup refresh command.

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 29 Nov 2026 @ 08:23 PM GMT
