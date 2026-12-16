# Design - 0000904-codex-setup-in-a-fresh-project

## Feature
- Problem: a new user meets two setup gaps, the doctor reports false differences, and no real run proves the Codex hooks.
- Adoption mode: standard-iterative
- Feature ID: 0000904-codex-setup-in-a-fresh-project
- Discovery: see `plan/current/discovery.md`

## Product Layer
- User stories:
  - US-001: As a new user, I run setup in a fresh project, so that my first commit passes the hooks.
  - US-002: As a user, I run the doctor, so that it reports only real differences.
  - US-003: As a Codex user, I trust the project hooks, so that Codex refuses a merge into `main`.
- Acceptance criteria confirmed: 4
- Constraints: no guard or hook becomes weaker. Version 0.231.0 plus a minor bump, applied at merge.
- Integrations: the Codex CLI

## Architecture Layer
- Latency target: deferred, recorded in scope
- Availability target: deferred, recorded in scope
- Scalability target: deferred, recorded in scope
- Security: the e2e script copies the Codex sign-in to a temp home with mode 600 and never prints it
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: two Codex model calls unless the human approves more

## Engineering Layer
- Stack: bash, PowerShell, and Node scripts
- Lint and format: none
- Components: `ravintio-zero`, the pack
- Data ownership: `ravintio-zero` owns setup, the doctor, and the e2e script
- Deployment: not applicable
- API versioning: not applicable

### Changes
1. Uncommitted pack: if git tracks no file under `ravintio-zero/`, setup prints one fix line and no file list. A tracked pack with edits keeps the list.
2. Setup text: every Markdown file that setup writes passes `prose-check.mjs`. An existing file stays as it is.
3. Doctor: it removes the `ravintio-overrides:instructions` block from both copies of a `SKILL.md` before it compares them.
4. E2e script: `--merge-only` runs one model call. `--stale-hooks` changes a wired hook after trust and expects Codex to skip it.
5. P3 stops for the human. The human creates the trust record and approves the model calls.

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- ravintio-zero/component.yml
- docs/

## Scope
- In: backlog entries 0000845, 0000868, and 0000846
- Out: the run cost cut of backlog entry 0000844
- Deferred: latency, availability, and scalability targets. They block nothing.

## Assumptions
- A config change in `.codex/hooks.json` makes the trust record stale. If it does not, the stale case fails and P3 reports it.

## Risks
- The real run can fail or reach a usage limit. Likelihood medium, impact medium.
- The stale case needs a third model call. Likelihood high, impact low.

## Dependencies
- Upstream: none
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - uncommitted pack message | ravintio-implement | Script change with a suite |
| REQ-002 - setup text passes prose check | ravintio-implement | Script change with a suite |
| REQ-003 - doctor ignores instruction block | ravintio-implement | Script change with a suite |
| REQ-004 - e2e script options | ravintio-implement | Script change with a suite |

## Repo Instructions
- Local git only, and prefer subagent decomposition.
- Ship pushes the branch and raises the PR.
- Setup refresh has standing approval. See `ravintio-overrides/instructions/`.

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 16 Dec 2026 @ 08:26 AM UTC
