# Design - 0000895-p0-start-order-and-baseline-timing

## Feature
- Problem: P0 start loses commands to a guard and can log a run mode with no run file. It also hides suite durations and waits about 28 minutes for a local baseline run.
- Adoption mode: standard-iterative (signal: archive beside source)
- Feature ID: 0000895-p0-start-order-and-baseline-timing
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)

## Product Layer
- User stories:
  - US-001: As the agent, I write the sentinel and each run file in its own Write call, so that `gate-write` blocks no command (0000714)
  - US-002: As the human, I see ship stop on a `Run mode:` or `Run speed:` line with no run file (0000790)
  - US-003: As the human, I read the end time and length of each background suite run, so that a slow run shows its cause (0000685)
  - US-004: As the agent, I record the baseline from a CI log, so that P0 waits for no local suite run (0000668)
- Acceptance criteria confirmed: 4 (see `feature-brief.md`)
- Constraints: every existing pinned rule keeps passing. Both trees hold the same file. No skill grows past the cap.
- Integrations: none

## Architecture Layer
- Latency target: not applicable
- Availability target: not applicable
- Scalability target: not applicable
- Security: no auth change. Data classification: none. No hook change. The new check only adds a failure condition.
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Node `.mjs` scripts, Markdown, and Bash suites. CI is GitHub Actions. Build target: local.
- Lint and format: none
- Components: `ravintio-zero` pack
- Data ownership: the pack component owns its files. No dataset.
- Deployment: none. The installed copy under `ravintio-zero/` mirrors `src/ravintio-zero/`.
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/

## Scope
- In: write-order text in `orchestrator-p0-start-actions.md`. A run-file check and a `Suite run:` format check in `build-log-check.mjs`. CI log input for `baseline-failures.mjs`. The `Suite run:` rule in the P0 and P3 text. Suites in both trees.
- Out: any hook change, any `SKILL.md` growth past the cap, any change to the P3 baseline compare.
- Deferred: nothing deferred.

Design choices:
- 0000668 offers one option, a baseline from CI. It widens no guard. A local run stays the fallback when no CI log exists.
- 0000714 has partial coverage. Step 6 already gives the sentinel its own call. The step extends the rule to the run files and names the Write tool.
- 0000790 offers the check in `build-log-check.mjs`. The check runs only for a log at `plan/current/build-log.md`, so fixtures elsewhere stay clean.

## Assumptions
- The CI log holds the runner output behind a timestamp prefix - impact if wrong: the CI route fails and the step runs the suite locally.
- Ship runs `build-log-check.mjs` before the archive step removes the run files - impact if wrong: the check finds a false gap.

## Risks
- A new check fails an existing suite fixture. Likelihood low, impact low. The check skips logs outside `plan/current/`.
- A new sentence drops a key term that an `assert_rule` suite pins. Likelihood low, impact low. The pinning suites catch it in P2.

## Dependencies
- Upstream: none
- Downstream: later steps follow the new P0 order
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - run file write order (0000714) | ravintio-implement | A text edit with a pinning suite |
| REQ-002 - run file check (0000790) | ravintio-implement | A script check with a suite |
| REQ-003 - suite run log lines (0000685) | ravintio-implement | Text plus a format check |
| REQ-004 - CI baseline (0000668) | ravintio-implement | A script change with a suite |

## Repo Instructions
- Git permissions: fetch, pull, push, and `gh pr create` need no asking. Work on a `feat/` branch. Never commit to `main` or merge into `main`.
- Commit granularly and continuously.
- Prefer subagent decomposition for long tasks.
- Standing approval for the setup refresh: only the exact command `ravintio-zero/setup.sh claude-code --strict-orchestrator`.

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 15 Dec 2026 @ 06:02 PM local
