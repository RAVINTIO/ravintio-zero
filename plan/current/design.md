# Design - 0000624-setup-ignores-initiative-ack

## Feature
- Problem: A consumer repo has nothing that ignores `plan/.initiative-ack`. The pack `.gitignore` lacks the line, and setup skips that file when the consumer has its own root `.gitignore`. A broad `git add plan` commits the human's ack.
- Adoption mode: standard-iterative (signal: `plan/_archive/` beside `src/`)
- Feature ID: 0000624-setup-ignores-initiative-ack
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)
- Track: full, with the initiative self-confirmation of I-C Run
- Version: last known 0.158.0, bump minor, planned 0.159.0. The merge queue sets the released version.
- Source: backlog entry 0000604, pulled in by the step row

## Product Layer
- User stories:
  - US-001: As a consumer maintainer, I want setup to git-ignore `plan/.initiative-ack`, so that no step commits my ack.
- Acceptance criteria confirmed: 3
  - AC-001: `ravintio-zero/.gitignore` holds `plan/.initiative-ack`.
  - AC-002: Setup appends each missing required line to an existing root `.gitignore`, and appends nothing on a second run.
  - AC-003: A test in both test trees runs setup against a repo with its own `.gitignore` and checks `git check-ignore plan/.initiative-ack`.
- Constraints: A pack edit lands in `src/ravintio-zero/` and `ravintio-zero/` together. A new test goes in both test trees. `setup.sh` and `setup.ps1` keep the same behaviour. Every sentence follows `ravintio-zero/standards/writing-standards.md`.
- Integrations: none

## Architecture Layer
- Latency target: not applicable, setup runs once
- Availability target: not applicable, setup runs once
- Scalability target: not applicable, setup runs once
- Security: no auth, no authorisation change. The edit adds ignore lines and widens no guard. Data classification: none, the change holds no data.
- Data privacy: no regulated data
- Observability: setup prints one line for each ignore file action, as it does now
- Cost boundary: not constrained

## Engineering Layer
- Stack: Bash and PowerShell setup scripts, Bash regression tests, Node 20 scripts, GitHub Actions CI. Build target: none.
- Components: `ravintio-zero`, the pack that holds setup, the pack `.gitignore`, and the tests
- Data ownership: `ravintio-zero` owns those files. No other component writes them. The appended lines land in the consumer's `.gitignore`, which setup already writes when it copies the pack file.
- Deployment: pack files in the repo, no runtime
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In: the `plan/.initiative-ack` line in the pack `.gitignore`. Append-missing logic for a required list in `setup.sh` and `setup.ps1`. One regression test in each test tree.
- Out: ignoring any other file, and any change to a consumer's existing rules.
- Deferred: nothing deferred.

## Assumptions
- The required list holds `plan/.initiative-ack` and `plan/.prefix-misses.log`. Impact if wrong: a consumer still tracks a local file, and a later step extends the list.
- The setup step can run in a temp repo from a test. Impact if wrong: the test calls the function through a small harness, and the step logs it.

## Risks
- A test pins the `already exists at root, skipped` line. Likelihood medium, impact low. The step updates the pin and logs a `Rework:` line per the chart.
- `setup.sh` and `setup.ps1` drift. Likelihood low, impact medium. The step edits both and the test checks the same required list in each.

## Dependencies
- Upstream: none
- Downstream: none
- Approved dependencies: none. Step 11 has no rows in the chart's Dependencies table beyond `none`.

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - ignore-initiative-ack | ravintio-implement | Setup change with one regression test |

## Repo Instructions
- custom-001-local-git-only
- custom-002-prefer-subagent-decomposition
- custom-004-ship-push-and-raise-pr
- custom-006-standing-setup-refresh-approval

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 29 Nov 2026 @ 12:51 PM CET
