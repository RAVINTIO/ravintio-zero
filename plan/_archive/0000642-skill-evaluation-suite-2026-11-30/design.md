# Design - 0000642-skill-evaluation-suite

## Feature
- Problem: A change to a skill has no before-and-after score. The maintainer cannot tell whether a skill edit made the pipeline better or worse on a fixed set of briefs.
- Adoption mode: standard-iterative (signal: `plan/_archive/` holds prior runs and `src/` holds source)
- Feature ID: 0000642-skill-evaluation-suite
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)
- Track: full
- Version: 0.182.0 to 0.183.0 (minor, the queue sets it at merge)
- Decisions: the runner runs locally on request, never in CI, on the maintainer's Claude account (chart row for step 29)

## Product Layer
- User stories:
  - US-001: As a maintainer, I run one command over at least 3 fixed briefs, so that I get a score for each brief.
  - US-002: As a maintainer, I run the suite on request on my machine, so that CI spends no model calls.
  - US-003: As a maintainer, I compare the printed scores before and after a skill change, so that I see whether the change helped.
- Acceptance criteria confirmed: 6
- Constraints: the runner refuses to start when the environment sets `CI` or `GITHUB_ACTIONS`. The pack holds no workflow that runs it. The runner reads no credential and writes none.
- Integrations: the `claude` command line (`claude -p`) on the maintainer's account, and `workflow-metrics.mjs` for scoring

## Architecture Layer
- Latency target: not constrained. A run drives a full pipeline per brief and takes as long as the model takes.
- Availability target: deferred - recorded in scope
- Scalability target: deferred - recorded in scope
- Security: no auth change. The runner passes no credential. The `claude` command uses the maintainer's own login. Data classification: none regulated.
- Data privacy: no regulated data
- Observability: one table on stdout with a score per brief, and each brief's run folder kept in the output folder
- Cost boundary: every brief costs paid model calls on the maintainer's account. The runner prints the brief count and asks for `--yes` before it spends anything.

## Engineering Layer
- Stack: Node.js ES modules, Bash tests, no new package
- Components: `ravintio-zero` (one component). It gains `scripts/eval-run.mjs`, three brief files under `scripts/eval-briefs/`, and a standard that names the score.
- Data ownership: the runner owns its output folder. It writes nothing else.
- Deployment: pack files in `src/ravintio-zero/`, mirrored to `ravintio-zero/`
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In: the runner, three fixed briefs, a score per brief from `workflow-metrics.mjs` output, the local-only guard, tests in both trees, docs.
- Out: Langfuse traces (step 30), any CI job, any change to the skills.
- Deferred: a trend file across runs (blocks nothing, the maintainer compares printed scores).

## Assumptions
- `claude -p` runs a full pipeline when the brief tells it to run autonomously - impact if wrong: the score reports a failed run. The runner still prints it.
- A test can stand in for `claude` with a stub script - impact if wrong: the tests need another seam.

## Risks
- A model run is slow and costly. Likelihood high, impact medium. The runner needs `--yes` and runs on request only.
- A brief drifts from the pipeline. Likelihood medium, impact low. Each brief is a plain file the maintainer edits.
- Pack trees drift. Likelihood low, impact medium. The mirror diff runs in the suite.

## Dependencies
- Upstream: step 26 (merged). Step 30 builds on this runner.
- Downstream: step 30, Langfuse skill evaluation.
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - runner drives each brief and prints a score | ravintio-implement | script with a test |
| REQ-002 - local-only guard and cost confirmation | ravintio-implement | script with a test |
| REQ-003 - three fixed briefs | ravintio-implement | docs unit with a shape test |
| REQ-004 - score standard and docs | ravintio-implement | docs unit |

## Repo Instructions
- custom-001 local git only, custom-002 prefer subagent decomposition, custom-004 ship pushes and raises the PR, custom-006 standing setup refresh approval. None change this step.

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 30 Nov 2026 @ 05:47 AM local
