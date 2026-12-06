---
title: "Design - 0000743-implement-preflight-and-linters"
summary: "Confirmed design for the P2 pre-flight and lint rules."
---
# Design - 0000743-implement-preflight-and-linters

## Feature

- Problem: P2 checks neither new test files nor lint before it commits
- Adoption mode: standard-iterative
- Feature ID: 0000743-implement-preflight-and-linters
- Version: 0.195.0 planned (minor over 0.194.0). The merge queue sets the released version.
- Discovery: see `plan/current/discovery.md`

## Product Layer

- User stories:
  - US-001: As the human on the loop, I see P2 check each new test file, so that CI does not fail on an undiscovered file
  - US-002: As the human on the loop, I see P2 lint each unit, so that no commit needs a lint fix
- Acceptance criteria confirmed: 6, in `plan/current/feature-brief.md`
- Constraints: no guard widens
- Integrations: none

## Architecture Layer

- Latency target: not applicable, text only
- Availability target: not applicable, text only
- Scalability target: the implement skill gains one section of three rules at most
- Security: no auth or data change. The lint commands come from the confirmed design, which the human approves.
- Data privacy: no regulated data
- Observability: each unit commit follows a `Lint:` line in the build log
- Cost boundary: not constrained

## Engineering Layer

- Stack: Markdown pack text and Bash test suites. Build target: local. CI: GitHub Actions.
- Lint and format: `node src/ravintio-zero/scripts/prose-check.mjs check`, `node src/ravintio-zero/scripts/pack-facts.mjs --check`, `node src/ravintio-zero/scripts/sync-installed.mjs --check`
- Components: `ravintio-zero`, the standards, skills, templates, and tests
- Data ownership: none
- Deployment: setup installs the skills
- API versioning: not applicable

Text changes:

- `ravintio-implement` gets a section on the checks before a unit commit.
- The test pre-flight runs after P2 adds a file under a `tests/` folder.
- The lint and format commands of the stack declaration run before each unit commit. P2 fixes each finding first.
- P2 logs `Lint: {unit}: {command}: clean ({time})`. If the stack declaration names no command, the line says so.
- The design template gets a `Lint and format` line under the Engineering Layer.

## Component Paths

- src/ravintio-zero/
- ravintio-zero/

## Scope

- In: the two rules, the template line, one suite, and the docs that the skill triggers
- Out: the test runner, `build-log-check.mjs`, and hooks
- Deferred: the optional plan skill change of entry 0000667, which blocks nothing

## Assumptions

- The pack test runner keeps `RAVINTIO_PREFLIGHT_ONLY`. If wrong, the named command runs the whole suite.

## Risks

- A repo declares no lint command, so P2 runs none. Likelihood medium, impact low. The `Lint:` line records it.
- A parallel step edits the implement skill or the design template. Likelihood low, impact low.

## Dependencies

- Upstream: none
- Downstream: step 13 waits for this step
- Approved dependencies: none

## Active Skills

None

## Skill Map

| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - test pre-flight after a new test file | ravintio-implement | A text rule with a suite |
| REQ-002 - lint and format before each unit commit | ravintio-implement | A text rule and a template line with a suite |

## Repo Instructions

- `custom-001-local-git-only.md`: the agent may fetch, pull, push, and run `gh pr create`. Merging into `main` is human-only. Commit after every artifact.
- `custom-002-prefer-subagent-decomposition.md`: split long, independent work into parallel subagents, or state why not.
- `custom-004-ship-push-and-raise-pr.md`: at ship, push and raise the PR. Never merge into `main`.
- `custom-006-standing-setup-refresh-approval.md`: `ravintio-zero/setup.sh claude-code --strict-orchestrator` needs no question.

## Confirmation

Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 05 Dec 2026 @ 04:22 AM GMT
