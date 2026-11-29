# Design - 0000621-working-step-sandbox

## Feature
- Problem: Step sessions write anywhere the user can, and the sandbox that limited them blocked SSH push and `mktemp`. The step brings the sandbox back behind `RAVINTIO_STEP_SANDBOX=1` and proves it with a live probe.
- Adoption mode: standard-iterative (signal: `plan/_archive/` beside `src/`, assumed without asking)
- Feature ID: 0000621-working-step-sandbox
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)
- Version: 0.156.0 (step bump `minor` on 0.155.0, planned. The merge queue sets the released version)

## Product Layer
- User stories:
  - US-001: As a maintainer, I set `RAVINTIO_STEP_SANDBOX=1`, so that the driver runs each step session in the sandbox with the access a step needs.
  - US-002: As a maintainer, I leave the setting unset, so that the driver passes no `--settings` and steps behave as they do today.
  - US-003: As a maintainer, I run a probe script, so that I see push, `mktemp`, and blocked-write results for the installed Claude Code version.
  - US-004: As a maintainer, I see a sandboxed step stop with `Blocked:` and the path, so that no step runs on with an empty path.
- Acceptance criteria confirmed: 5 (see `feature-brief.md`)
- Constraints: the probe pushes only `probe/{feature-id}` and deletes it in the same run. No credential enters a file or log.
- Integrations: `claude -p --settings`, git over SSH to `github.com`

## Architecture Layer
- Latency target: one probe run takes 5 minutes or less
- Availability target: deferred - recorded in scope
- Scalability target: deferred - recorded in scope
- Security: no auth change. The sandbox limits writes to the worktree, its git folder, the control folder, and `.t`. Network access reaches `github.com` only. Data classification: no data.
- Data privacy: no regulated data. The probe prints no key, token, or socket path content.
- Observability: standard defaults. The probe prints one result line per check.
- Cost boundary: not constrained. The probe makes one short model call.

## Engineering Layer
- Stack: JavaScript (Node ES modules) and bash / no frontend / no database / no ORM / no IaC / local compute / GitHub Actions CI / Build target: local
- Components:
  - ravintio-zero: driver `initiative-run.mjs` (settings builder, prompt line), new `step-sandbox-probe.mjs`, tests, ADR-0352 revision, roadmap standards
- Data ownership: none
- Deployment: none. The pack installs by `setup.sh`.
- API versioning: not applicable

## Component Paths
<!-- List every folder the plan writes. gate-write blocks writes outside this list. -->
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In: `RAVINTIO_STEP_SANDBOX=1` settings with network host, SSH agent socket, and write folders. Default off. Probe script. A `Blocked:` prompt line for a sandboxed step. Driver tests with a stub `claude`. ADR-0352 revision, roadmap standards, driver header.
- Out: sandbox on by default. A nightly probe job. Hook changes.
- Deferred: a default-on sandbox. It stays blocked until the probe passes on each supported Claude Code version.

## Assumptions
- Claude Code `2.1.332` supports sandbox keys for network hosts and Unix sockets. Impact if wrong: the probe fails. The sandbox then ships off by default, and ADR-0352 records the result (Decisions row, step 8).
- The Bash tool still replaces `TMPDIR` in a sandboxed session - impact if wrong: none, because `RAVINTIO_STEP_TMP` carries the folder.

## Risks
- The probe fails on the installed version. Likelihood medium, impact low. The sandbox ships behind the off-by-default flag and the result goes into ADR-0352.
- The probe push fails for lack of a remote or key in a step session. Likelihood medium, impact low. The probe reports a failed push line and the step records it.
- A sandbox setting blocks a tool that the step needs. Likelihood medium, impact medium. The setting stays off by default.

## Dependencies
- Upstream: step 1 (0000614) merged. It gives `RAVINTIO_STEP_TMP`.
- Downstream: step 9 (0000622) edits the same driver and waits for this step.
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| Opt-in settings and prompt line (US-001, US-002, US-004) | ravintio-implement | Driver code with stub-claude tests |
| Probe script (US-003) | ravintio-implement | Script plus a live run |
| ADR-0352 revision and standards text | ravintio-plan | Documentation of the decision |

## Repo Instructions
- `custom-001-local-git-only.md`, `custom-002-prefer-subagent-decomposition.md`, `custom-004-ship-push-and-raise-pr.md`, and `custom-006-standing-setup-refresh-approval.md` in `ravintio-overrides/instructions/` apply. Phase skills read them.

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 29 Nov 2026 @ 10:49 AM GMT
