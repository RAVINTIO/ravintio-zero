# Design - 0000902-powershell-suites-and-ci-duration

## Feature
- Problem: a green CI run takes longer than the 420-second target, mainly because the shards are uneven.
- Adoption mode: standard-iterative
- Feature ID: 0000902-powershell-suites-and-ci-duration
- Discovery: see `plan/current/discovery.md`
- Version: minor, planned 0.230.0. The merge queue sets the released version.

## Product Layer
- User stories:
  - US-001: As a contributor, I get a CI result within 420 seconds, so that I wait less.
  - US-002: As a maintainer, I see a setup crash named, so that I can report it.
  - US-003: As a repository admin, I can require the Langfuse client job, so that a red run blocks a merge.
- Acceptance criteria confirmed: 5, see `plan/current/feature-brief.md`
- Constraints: the 420-second target stays. No required check name changes.
- Integrations: GitHub Actions

## Architecture Layer
- Latency target: CI run of 420 seconds or less
- Availability target: deferred, recorded in scope
- Scalability target: a new suite runs without an edit to the shard weights
- Security: no new permission, token, or action
- Data privacy: no regulated data
- Observability: each runner prints its shard number
- Cost boundary: no more than 6 shards for each runner family

## Engineering Layer
- Stack: Bash, Windows PowerShell 5.1, PowerShell 7, GitHub Actions
- Lint and format: `node ravintio-zero/scripts/prose-check.mjs check`
- Components: `ravintio-zero` (test runners, helpers, workflow)
- Data ownership: `ravintio-zero` owns the shard weights file
- Deployment: not applicable
- API versioning: not applicable

### Approach
1. Both runners read `tests/shard-weights.tsv`, with one suite name and its seconds on each line.
2. The runners sort suites by weight, heaviest first, with ties in run order. Each suite goes to the lightest shard.
3. A suite with no line gets the default weight. With no file, the split equals the current modulo split.
4. The weights come from the logs of at least three green CI runs.
5. The Windows and Bash shard counts stay at 4 unless the measured totals need more.
6. `Invoke-Setup` reports a crash exit code with the PowerShell version, in the console and in `Output`.
7. The `eval-langfuse-client` job gets an explicit `name` and a comment that marks it as a check to require.

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- .github/workflows/
- docs/

## Scope
- In: entries 0000758, 0000672, 0000679, and 0000817
- Out: a new duration threshold, the ruleset, `main-ruleset.md`, and `github-settings.mjs` (chart decision for 0000817)
- Deferred: faster individual suites. This blocks nothing.

## Assumptions
- Suite times stay stable between runs. If they drift, shards grow uneven until someone updates the weights.

## Risks
- Runner time varies, so one run can pass 420 seconds. Likelihood medium, impact low.
- A wrong split skips a suite. Likelihood low, impact high. A test asserts that the shards cover every suite once.

## Dependencies
- Upstream: step 1 (merged)
- Downstream: the human adds the required check after delivery
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - weighted shards | ravintio-implement | Runner logic with failing tests first |
| REQ-002 - suite weights and CI duration | ravintio-implement | Data file checked against CI |
| REQ-003 - named setup crash | ravintio-implement | Test helper change |
| REQ-004 - Langfuse check name | ravintio-implement | Workflow text change |

## Repo Instructions
- Fetch, pull, push, and `gh pr create` need no approval. Never commit to `main` or merge into `main`.
- Commit after every meaningful artifact.
- Split long work into parallel subagents where the units are independent.
- At ship, push and raise the pull request.
- The setup refresh has standing approval for one exact command.

## Confirmation
Initiative step: no human confirmation, per I-C Run // Recorded: 16 Dec 2026 @ 4:07 AM UTC
