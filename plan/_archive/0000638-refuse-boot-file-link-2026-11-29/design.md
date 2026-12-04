# Design - 0000638-refuse-boot-file-link

## Feature
- Problem: `setup.sh` and `setup.ps1` write `CLAUDE.md` and `AGENTS.md` through a link, so boot content reaches the link target.
- Adoption mode: standard-iterative (signal: `plan/_archive/` holds prior runs)
- Feature ID: 0000638-refuse-boot-file-link
- Discovery: see `plan/current/discovery.md`

## Product Layer
- User stories:
  - US-001: As a developer, I run setup on a repo with a link at a boot file path, so that setup writes nothing through it.
- Acceptance criteria confirmed: 3
- Constraints: edit `src/ravintio-zero/` and mirror each change to `ravintio-zero/`. Plan version 0.172.0 (minor).
- Integrations: none

## Architecture Layer
- Latency target: not applicable
- Availability target: not applicable
- Scalability target: not applicable
- Security: no auth. A link at a boot file path gets no write. The link target keeps its bytes. No data classification applies.
- Data privacy: no regulated data
- Observability: one fixed output line per refusal
- Cost boundary: not constrained

## Engineering Layer
- Stack: Bash and PowerShell setup scripts, shell test suites, GitHub Actions CI, build target local
- Components: `ravintio-zero`, the component pack that holds the setup scripts
- Data ownership: `ravintio-zero` owns the boot files that setup writes
- Deployment: none
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- plan/
- docs/

## Scope
- In: refuse a link at the boot file path in `setup.sh` and `setup.ps1`, for the regenerate write and the override append. Print a fixed line, skip the write, exit 0. One test per shell.
- Out: other setup outputs. The existing Codex writing block refusal line stays unchanged.
- Deferred: nothing deferred.

## Assumptions
- Both boot files sit at the repo root. A folder link check adds nothing. Impact if wrong: a nested boot file behind a linked folder still gets written.
- A plain boot file, a missing one, and an empty one keep today's install - impact if wrong: a test in the existing suites fails.

## Risks
- A new refusal line breaks a test that asserts on all output. Likelihood low, impact low. The suites run in P2 and P3.
- `setup.ps1` cannot run on this host. Likelihood medium, impact medium. The `.ps1` test skips when no link can be made, and CI runs it on Windows.

## Dependencies
- Upstream: none
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - refuse a link at the boot file path | ravintio-implement | One unit in two setup scripts, tested with the TDD loop |

## Repo Instructions
- custom-001 (local git only): git permissions. Push feat branches, raise PRs, never commit or merge to `main`, except `gh pr merge --squash` into `initiative/*`. Commit after every artifact.
- custom-002 (target: orchestrator): split long tasks into parallel subagents when units are independent.
- custom-004 (target: ship): push and raise the PR without asking, never merge into `main`.
- custom-006 (target: refresh-setup): standing approval for `ravintio-zero/setup.sh claude-code --strict-orchestrator` only.

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 29 Nov 2026 @ 11:02 PM local
