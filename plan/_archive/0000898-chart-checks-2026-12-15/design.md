# Design - 0000898-chart-checks

## Feature
- Problem: Chart took a wrong path, a clashing key, a missing module, and a forced doc edit without a check. Four steps in other repos stopped or conflicted.
- Adoption mode: standard-iterative (signal: archive beside source)
- Feature ID: 0000898-chart-checks
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)

## Product Layer
- User stories:
  - US-001: As the human, I see Chart open each path in a decision, so that no wrong link target reaches a step (0000819)
  - US-002: As the human, I see each key clash at Chart, so that I pick a new name there (0000853)
  - US-003: As the human, I see each module that `go.sum` lacks for a listed Go package, so that I approve it at Chart (0000713)
  - US-004: As the human, I see Chart put steps that force one doc edit in one lane, so that no PR conflicts (0000792)
- Acceptance criteria confirmed: 5 (see `feature-brief.md`)
- Constraints: every existing `assert_rule` pin on the standards file keeps passing. Both trees hold the same file.
- Integrations: none

## Architecture Layer
- Latency target: not applicable, a text change
- Availability target: not applicable
- Scalability target: not applicable
- Security: no auth change. Data classification: none. No hook or script changes.
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Markdown and Bash suites. CI is GitHub Actions. Build target: local.
- Lint and format: none
- Components: `ravintio-zero` pack, which holds `standards/roadmap-standards.md`
- Data ownership: the pack component owns its files. No dataset.
- Deployment: none. The installed copy under `ravintio-zero/` mirrors `src/ravintio-zero/`.
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/

## Scope
- In: four anchored rules in `roadmap-standards.md`, in both trees. One suite that pins them, in both trees. The living doc that the manifest ties to the standards file.
- Out: a queue change for list conflicts, any script or hook change, any `SKILL.md` edit.
- Deferred: nothing deferred.

Design choice for entry 0000792: the entry offers two options. The chart row for step 22 says to keep the queue stop and add the lane rule at Chart. The step builds the lane rule only.

Placement of each rule:
- 0000819: `rm-decisions-path-check` in Chart-time decisions.
- 0000853: `rm-chart-binding-check` in I-A Chart, after the guard check.
- 0000713: `rm-dependency-module-check` in Chart-time dependency approval.
- 0000792: `rm-lanes-doc-globs` in Chart-time lanes.

## Assumptions
- Chart follows the standards text, so a rule there adds the check - impact if wrong: the checks never run.
- The named sections exist under their current names - impact if wrong: a rule lands in the wrong place.

## Risks
- A new sentence drops a key term that an existing `assert_rule` suite pins. Likelihood low, impact low. The pinning suites catch it in P2.
- The living doc trace for `docs/how-zero-works.md` goes stale. Likelihood medium, impact low. Update the doc in P2.

## Dependencies
- Upstream: none
- Downstream: later charts apply the checks
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - path check (0000819) | ravintio-implement | A text edit with a pinning suite |
| REQ-002 - key clash check (0000853) | ravintio-implement | Same file, same suite |
| REQ-003 - module check (0000713) | ravintio-implement | Same file, same suite |
| REQ-004 - doc glob lane rule (0000792) | ravintio-implement | Same file, same suite |

## Repo Instructions
- Git permissions: fetch, pull, push, and `gh pr create` need no asking. Work on a `feat/` branch. Never commit to `main` or merge into `main`.
- Commit granularly and continuously.
- Prefer subagent decomposition for long tasks.
- Ship pushes and raises the PR and never merges into `main`.
- Standing approval for the setup refresh: only the exact command `ravintio-zero/setup.sh claude-code --strict-orchestrator`.

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 15 Dec 2026 @ 08:56 AM local
