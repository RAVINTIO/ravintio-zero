# Design - 0000741-new-plan-scan-causes

## Feature
- Problem: The plan's Test impact scan misses three kinds of suite breakage. A maintainer then finds the failure in CI or P2.
- Adoption mode: standard-iterative (signal: `plan/_archive/` beside `src/`)
- Feature ID: 0000741-new-plan-scan-causes
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)
- Track: light, with the initiative self-confirmation of I-C Run
- Version: last known 0.189.0, bump minor, planned 0.190.0. The merge queue sets the released version.
- Source: backlog entries 0000665, 0000684, and 0000698, pulled in by the step row.

## Product Layer
- User stories:
  - US-001: As a pack maintainer, I want the scan to list suites that diff the driver's child environment, so that CI finds no late failure.
  - US-002: As a pack maintainer, I want the scan to list suites that pin edited rules by id, so CI passes.
  - US-003: As a pack maintainer, I want the scan to name what a new pack folder needs, so that P2 needs no second full run.
- Acceptance criteria confirmed: 4
  - AC-001: `test-impact-causes.md` holds a `Driver environment` cause that names `test-0000151-req-013-roadmap-telemetry-labels.sh`.
  - AC-002: It holds a `Rule edit` cause that tells the plan to grep for `assert_rule {id}` and list each match under `## Test impact`.
  - AC-003: It holds a `New pack folder` cause that names four things:
    - `test-0000019-req-005-self-description-check.sh`
    - `test-0000042-req-009-pack-identifiers.sh`
    - the README row
    - `README.md` in `## Component Paths`
  - AC-004: The scan holds 25 non-blank lines or fewer. Each cap suite allows 25. A new suite in each test tree pins the three causes.
- Constraints: A pack edit lands in `src/ravintio-zero/` and `ravintio-zero/` together. A new test goes in both test trees. Every sentence follows `ravintio-zero/standards/writing-standards.md`.
- Integrations: none

## Architecture Layer
- Latency target: not applicable, text change
- Availability target: not applicable, text change
- Scalability target: the scan holds 25 non-blank lines or fewer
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
- In: three causes in `ravintio-plan/references/test-impact-causes.md`. A cap of 25 lines in place of 22 in the suites that cap the scan. One regression suite in each test tree.
- Out: a shared helper for the scan cap (entry 0000666), a hook change, and a change to `ravintio-plan/SKILL.md`.
- Deferred: nothing deferred.

## Assumptions
- The plan reads `test-impact-causes.md` on every run. Impact if wrong: the causes go unread and the misses repeat.
- Raising the scan cap is acceptable, as 0000620 raised it to 22. Impact if wrong: the causes must merge into existing lines.

## Risks
- A suite that the grep missed caps the scan at 22. Likelihood low, impact low. CI fails and the step updates the pin.
- A new sentence breaks the prose check. Likelihood low, impact low. The step runs the prose check on the file.

## Dependencies
- Upstream: none
- Downstream: step 9 also edits the plan skill, in the same lane
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - driver-environment-cause | ravintio-implement | Text edit with a regression suite |
| REQ-002 - rule-edit-cause | ravintio-implement | Text edit in the same file |
| REQ-003 - new-pack-folder-cause | ravintio-implement | Text edit in the same file |

## Repo Instructions
Four files in `ravintio-overrides/instructions/` apply: local git permissions, prefer subagent decomposition, ship pushes and raises the PR, and standing setup refresh approval.

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 5 Dec 2026 @ 2:50 a.m. local
