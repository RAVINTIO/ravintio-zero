# Design - 0000746-build-log-check-fixes

## Feature
- Problem: `build-log-check.mjs` counts merged base commits in check 13, runs check 7 too late, and lets a time 60 seconds after its commit pass.
- Adoption mode: standard-iterative (signal: archive and `src/` present, assumed)
- Feature ID: 0000746-build-log-check-fixes
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)
- Track: light
- Version: last known 0.198.0, bump minor. The merge queue sets the release version.

## Product Layer
- User stories:
  - US-001: As a step agent, I merge the base branch, so that its commits never trip check 13
  - US-002: As a step agent, I check one unit at its `Done:` line, so that a missing `RED:` stops P2 at once
  - US-003: As a maintainer, I read a finding for a time later than its commit, so that no invented time ships
- Acceptance criteria confirmed: 7
- Constraints: the commit time check allows 5 seconds of clock skew (chart row). Checks 3, 10, and 13 keep their one-minute margins.
- Integrations: none

## Architecture Layer
- Latency target: the check finishes in under 1 second on a 1000-line log, outside git calls
- Availability target: deferred - recorded in scope
- Scalability target: deferred - recorded in scope
- Security: no auth. The script reads the log path it receives, runs `git` with an argument array, and prints the unit name as text.
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Node.js scripts, bash tests, GitHub Actions CI, Build target local
- Lint and format: `node ravintio-zero/scripts/prose-check.mjs check`, `node ravintio-zero/scripts/pack-facts.mjs --check`, `node ravintio-zero/scripts/sync-installed.mjs --check`
- Components: `ravintio-zero`, the pack that holds the check script and the implement skill
- Data ownership: `ravintio-zero` owns `plan/current/build-log.md`
- Deployment: none
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- plan/
- docs/

## Scope
- In:
  - Check 13 reads its commit range with `--first-parent --no-merges`, as check 10 does.
  - `build-log-check.mjs --unit {unit} [buildLogPath]` runs check 7 only and reports the findings for that unit. A unit with no `Done:` line is a finding.
  - The implement skill runs the unit check after each `Done:` line and before the next unit.
  - Check 6 allows 5 seconds instead of 60. Its finding names the line, the logged time, and the commit time.
- Out: the margins of checks 3, 10, and 13. A rewrite of archived build logs.
- Deferred: nothing deferred.

## Assumptions
- Every phase reads the clock before it writes a time - impact if wrong: a true time fails check 6.
- No test fixture depends on the 60-second margin of check 6 - impact if wrong: a suite fails and needs a pin update.

## Risks
- The 5-second margin fails a log written on a machine whose commit clock differs. Likelihood low, impact medium. The finding names both times.
- Pack trees drift. Likelihood low, impact medium. The mirror diff runs in the suite.

## Dependencies
- Upstream: step 10 (merged), which changed the implement skill.
- Downstream: step 20, which traces the process reference.
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - check-13-range | ravintio-implement | One script change with a git fixture |
| REQ-002 - unit-check | ravintio-implement | A script mode and one skill rule |
| REQ-003 - commit-time-margin | ravintio-implement | One script change with a git fixture |

## Repo Instructions
- `custom-001-local-git-only.md`: fetch, pull, push, and `gh pr create` need no approval. Never commit to `main` or merge into it. Squash only the step's own PR into `initiative/*`. Report a failed remote command. Commit after every artefact.
- `custom-002-prefer-subagent-decomposition.md`: split long work into parallel subagents, or state why a task cannot split.
- `custom-004-ship-push-and-raise-pr.md`: ship pushes the branch and runs `gh pr create`. Never merge into `main`. If a push fails, report the error and stop.
- `custom-006-standing-setup-refresh-approval.md`: the setup refresh runs without asking only as `ravintio-zero/setup.sh claude-code --strict-orchestrator`.

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 05 Dec 2026 @ 08:31 AM UTC
