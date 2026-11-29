# Design - 0000617-build-log-marker-order

## Feature
- Problem: `build-log-check.mjs` accepts logs with batched RED and GREEN markers, a RED before its unit start, or a Complete line before the phase work. Those markers do not show that each unit failed before it passed.
- Adoption mode: standard-iterative (signal: source beside archive, assumed)
- Feature ID: 0000617-build-log-marker-order
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)

## Product Layer
- User stories:
  - US-001: As the ship gate, I fail a log that batches three units at one time, so that batched markers do not pass.
  - US-002: As the ship gate, I fail a `RED:` line timed before its unit's `In progress:` line, so that a RED cannot predate its unit.
  - US-003: As the ship gate, I fail a `Complete: P{n}` line before the phase artefacts, so that a phase cannot close early.
  - US-004: As the ship gate, I pass a log with ordered markers, so that a clean step ships with no false finding.
- Acceptance criteria confirmed: 4 (P1 added US-004 for the fourth criterion)
- Constraints: Node only, no new dependency. The check reads the log and git history only. Each finding names the unit or phase and the line number. The check stays clean on the archived logs of clean steps.
- Integrations: `ravintio-ship` Step 3 runs the check before the archive.

## Architecture Layer
- Latency target: deferred - recorded in scope
- Availability target: deferred - recorded in scope
- Scalability target: deferred - recorded in scope
- Security: not applicable. The script reads a local file and runs `git` with an argument array and no shell.
- Data privacy: no regulated data
- Observability: each finding prints on its own line, as the existing checks do
- Cost boundary: not constrained

## Engineering Layer
- Stack: Node ES modules, bash tests, no database, local build target
- Components: `ravintio-zero` pack. `build-log-check.mjs` gains three checks (11, 12, and 13). Docs that list the checks gain three lines.
- Data ownership: the pack owns `build-log-check.mjs` and its tests. The build log belongs to the run.
- Deployment: pack files in `src/ravintio-zero/`, mirrored to `ravintio-zero/`
- API versioning: not applicable
- Method:
  - Check 11 groups the `RED:` and `GREEN:` lines outside code fences by their timestamp. A timestamp that three or more distinct units share on a RED and GREEN line is a finding that names each unit and line.
  - Check 12 finds the `In progress: {unit}` line of each unit. A `RED:` line for that unit timed before that line is a finding. A unit with no `In progress:` line has no finding.
  - Check 13 reads each `Complete: P{n}` line. The phase artefacts match check 10, with the changelog folder for P4. A `Complete:` time before the first artefact commit is a finding. A phase with no artefact commit has no finding, because a docs-only step has no P2 code commit. A log outside git skips the check. P1 confirms the P4 artefact against the archived logs.

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In: three checks in `build-log-check.mjs` and their fixture tests
- In: a test on archived clean logs
- In: the mirror to `ravintio-zero/` and the text that lists the checks
- Out: a change to the log format, a change to the ship order, checks on other markers.
- Deferred: none

## Assumptions
- Ship runs the check before the archive, so no archive line exists then - impact if wrong: a P4 archive rule would fail every step.
- Archived logs of clean steps carry real times in order - impact if wrong: the new checks fail an old log and P1 narrows the rule.

## Risks
- A check flags a log that is valid (likelihood medium, impact medium). A test runs the check on archived clean logs, and P1 narrows each rule until they pass.
- A suite pins text that the step edits (likelihood medium, impact low). P1 runs the test impact scan, and the chart rule applies a pin update.

## Dependencies
- Upstream: none
- Downstream: `ravintio-ship` Step 3
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| US-001 - batched markers | ravintio-implement | Node change with a bash test |
| US-002 - backdated RED | ravintio-implement | Node change with a bash test |
| US-003 - early Complete | ravintio-implement | Node change with a bash test |
| US-004 - clean log passes | ravintio-implement | Bash test on an archived log |

## Repo Instructions
Repo instructions come from `ravintio-overrides/instructions/`.
- custom-001: Git permissions. Work on a `feat/` branch, push as you commit. Never commit to or merge into `main`. The one exception is `gh pr merge --squash` for a feature PR into `initiative/*` after a clean P3 and green CI.
- custom-002: Prefer subagent decomposition for longer tasks. Split independent units, or state why a task cannot split.
- custom-004: In ship, push and raise the PR without asking. Never merge into `main`.
- custom-006: Run `ravintio-zero/setup.sh claude-code --strict-orchestrator` without asking when the setup refresh applies. Any other command needs approval.

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 29 Nov 2026 @ 09:05 AM GMT
