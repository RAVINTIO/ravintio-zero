# Design - 0000753-trace-process-reference

## Feature
- Problem: No check compares a step in `docs/how-zero-works.md` with its rule. An unsupported step passes the suite.
- Adoption mode: standard-iterative (assumed from its only signal, `plan/_archive/` beside `src/`)
- Feature ID: 0000753-trace-process-reference
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)

## Product Layer
- User stories:
  - US-001: As a maintainer, I map each doc step to one rule anchor, so that every step names its source.
  - US-002: As a maintainer, I run a suite that fails a step with a missing anchor or changed rule, so that the doc stays true.
  - US-003: As a maintainer, I anchor each rule that a step describes, so that no step lacks a source.
- Acceptance criteria confirmed: 4
- Constraints: edit `src/ravintio-zero/` and mirror to `ravintio-zero/`. A step with no rule leaves the doc.
- Integrations: none

## Architecture Layer
- Latency target: the suite runs in under 10 seconds
- Availability target: deferred - recorded in scope
- Scalability target: deferred - recorded in scope
- Security: no auth. The helper reads tracked files only. Data classification: public repo text.
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Bash suites, Node ESM helper, no new package. Build target local, CI GitHub Actions.
- Lint and format: the prose check and the pack format checks
- Components: `ravintio-zero` holds the trace file, the helper, the suite, and the added anchors.
- Data ownership: `ravintio-zero` owns the trace file and the anchors. The doc stays read only to the check.
- Deployment: none
- API versioning: not applicable
- Trace design: the file `ravintio-zero/tests/fixtures/how-zero-works-trace.tsv` holds one row per step. A row has the list name, the step number, the anchor id, a step hash, and a rule hash.
- Trace helper: `ravintio-zero/tests/helpers/process-trace.mjs` has a `check` mode that prints each failure. Its `record` mode rewrites both hashes after review. The rule text is the anchor paragraph that `rule_text` reads.

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In: the trace file, the helper, the suite, the added anchors, and an ADR.
- Out: a new pack script and doc rewording, except where no rule supports a step.
- Deferred: nothing deferred.

## Assumptions
- Suites that compare skill text strip anchors - impact if wrong: an added anchor fails one suite, and the step updates its pin.
- Hash drift on a reworded rule is the intended signal - impact if wrong: later steps edit the trace more often.

## Risks
- A rule that a step describes sits in a file that another step edits: likelihood medium, impact low. The hash fails and the editor reviews the doc.
- A mirror gap between the two trees: likelihood low, impact medium. The existing mirror suite catches it.

## Dependencies
- Upstream: `rule_text` in `tests/helpers/assert.sh`, and the doc `docs/how-zero-works.md`.
- Downstream: steps 21 and 22 may edit rules that the trace names.
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - trace file | ravintio-implement | Data file with a docs unit |
| REQ-002 - trace check | ravintio-implement | Suite and helper through TDD |
| REQ-003 - missing anchors | ravintio-implement | Pack text edits |

## Repo Instructions
- Git: fetch, pull, push, and raise PRs without asking. Never commit to `main` or merge into it. Commit after each artifact.
- Subagents: split long work into parallel subagents where the units are independent.
- Ship: push and raise the PR, never merge into `main`.
- Setup refresh: run `ravintio-zero/setup.sh claude-code --strict-orchestrator` without asking, and only that exact command.

## Confirmation
Human confirmed this design before proceeding: no. The initiative self-confirms it as `draft-accepted (initiative)`. // Date and Time confirmed: 06 Dec 2026 @ 01:37 PM
