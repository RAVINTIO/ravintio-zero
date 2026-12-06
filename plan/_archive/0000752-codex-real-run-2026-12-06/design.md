# Design - 0000752-codex-real-run

## Feature
- Problem: Entry 0000699 asks for a real Codex run. The human passed the step on trial evidence, so the four criteria need a plain record of what holds.
- Adoption mode: standard-iterative
- Feature ID: 0000752-codex-real-run
- Version: 0.208.0 planned (minor)
- Discovery: see `plan/current/discovery.md`

## Product Layer
- User stories:
  - US-001: As a pack maintainer, I read which Codex criteria hold and which stay open, so that no one treats an unverified hook as verified
- Acceptance criteria confirmed: 3
- Constraints: no model call, no trust record, no code change
- Integrations: none

## Architecture Layer
- Latency target: not applicable
- Availability target: not applicable
- Scalability target: not applicable
- Security: no credential in the record. The agent deleted the sign-in copy at `/tmp/ravintio-codex-e2e`.
- Data privacy: no regulated data
- Observability: the build log
- Cost boundary: no model call

## Engineering Layer
- Stack: Markdown records only. No frontend, database, or cloud. Build target: local.
- Lint and format: `node ravintio-zero/scripts/prose-check.mjs check`
- Components: `ravintio-zero`, the pipeline pack
- Data ownership: none
- Deployment: not applicable
- API versioning: not applicable

## Component Paths
- plan/
- docs/

## Scope
- In: the verification record, one sentence in `docs/architecture-overview.md`, the pull-in of entry 0000699, and the build log
- Out: a real run, a model call, a trust record, and any change to setup, hooks, skills, or the e2e script
- Deferred: the real run and the fixes of entries 0000845 and 0000846. Until they land, no record shows a hook refusal.

## Assumptions
- The trial evidence in the build log is accurate - impact if wrong: the record overstates what the trial showed.

## Risks
- A reader treats the trial as proof of a hook refusal. Likelihood medium, impact medium: the record states that no refusal is on file.

## Dependencies
- Upstream: none
- Downstream: entries 0000845 and 0000846
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - verification-record | ravintio-implement | A docs unit with no executable check |

## Repo Instructions
The files in `ravintio-overrides/instructions/` apply:
- `custom-001-local-git-only.md`: push and raise PRs, never merge into `main`
- `custom-002-prefer-subagent-decomposition.md`: split independent units across subagents
- `custom-004-ship-push-and-raise-pr.md`: ship pushes and raises the PR
- `custom-006-standing-setup-refresh-approval.md`: standing approval for one setup command

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 06 Dec 2026 @ 01:07 p.m. GMT
