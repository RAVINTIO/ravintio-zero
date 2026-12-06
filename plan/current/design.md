# Design - 0000751-ci-runs-langfuse-client-tests

## Feature
- Problem: CI installs no package, so the real Langfuse client tests skip, and a pack maintainer can merge a broken `sdk.mjs`.
- Adoption mode: standard-iterative
- Feature ID: 0000751-ci-runs-langfuse-client-tests
- Version: 0.202.0 planned (minor)
- Discovery: see `plan/current/discovery.md`

## Product Layer
- User stories:
  - US-001: As a pack maintainer, I get a failed check if a package upgrade breaks `sdk.mjs`, so that no broken reporter merges
- Acceptance criteria confirmed: 4
- Constraints: the install command is `npm ci --ignore-scripts --prefix ravintio-zero/scripts/eval-langfuse`, with no key and no model call
- Integrations: the npm registry, at install time only

## Architecture Layer
- Latency target: the new job finishes in under 5 minutes
- Availability target: not applicable
- Scalability target: not applicable
- Security: read-only contents, no secret, no token in `.git/config`, no package install script, versions fixed by the committed lockfile
- Data privacy: no regulated data. The tests talk to a stub server on `127.0.0.1`.
- Observability: the job log
- Cost boundary: one extra Linux job for each pull request push

## Engineering Layer
- Stack: GitHub Actions, Bash, Node.js. No frontend, database, or cloud. Build target: ci-only for the job, local for the suites.
- Lint and format: `node ravintio-zero/scripts/prose-check.mjs check`, `node ravintio-zero/scripts/sync-installed.mjs --check`, `node ravintio-zero/scripts/pack-facts.mjs --check`, `node ravintio-zero/scripts/docs-check.mjs check`
- Components: `ravintio-zero`, the pipeline pack
- Data ownership: none
- Deployment: not applicable
- API versioning: not applicable

### Design decisions
- A new job, `eval-langfuse-client`, goes in `.github/workflows/ravintio.yml`. It carries the same pull request guard as the other jobs. The consumer template does not get it.
- The job runs the suite from `src/ravintio-zero/tests/`. It sets `EVAL_RUN=ravintio-zero/scripts/eval-run.mjs`, so the suite uses the packages that the approved command installs. The `validate-branch` job already fails if that copy differs from the source.
- The job sets `RAVINTIO_REQUIRE_LANGFUSE=1`. With it, the suite fails if the packages are absent. This follows `RAVINTIO_REQUIRE_PWSH`.
- The job runs the suite directly with `bash`, because `run-tests.sh` removes that variable.
- The job adds no action beyond the pinned checkout.

## Component Paths
- .github/workflows/
- src/ravintio-zero/
- ravintio-zero/
- docs/

## Scope
- In: the new job, the suite switch, the new suites in both test trees, and the docs that describe CI
- Out: a new package, a package upgrade, a key, a model call, and the consumer workflow template
- Deferred: making the job a required check. Until an admin sets it, a red job does not block a merge on GitHub.

## Assumptions
- The `ubuntu-latest` runner ships Node.js 22 or later - impact if wrong: the new job fails on the step PR.

## Risks
- The npm registry is unreachable during a run. Likelihood low, impact low: a rerun clears it.
- A package on the lockfile has a known flaw. Likelihood low, impact medium: install scripts stay off and the job holds no secret.

## Dependencies
- Upstream: the npm registry
- Downstream: none
- Approved dependencies: the existing `scripts/eval-langfuse` lockfile packages, installed in CI with `npm ci --ignore-scripts`

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - ci-client-job | ravintio-implement | A workflow edit with a text suite |
| REQ-002 - require-switch | ravintio-implement | A suite edit with a failing test first |

## Repo Instructions
The files in `ravintio-overrides/instructions/` apply:
- `custom-001-local-git-only.md`: push and raise PRs, never merge into `main`
- `custom-002-prefer-subagent-decomposition.md`: split independent units across subagents
- `custom-004-ship-push-and-raise-pr.md`: ship pushes and raises the PR
- `custom-006-standing-setup-refresh-approval.md`: standing approval for one setup command

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 06 Dec 2026 @ 02:45 a.m. GMT
