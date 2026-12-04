# Design - 0000646-how-zero-works

## Feature
- Problem: no doc tells a person, step by step, how Zero works.
- Adoption mode: standard-iterative
- Feature ID: 0000646-how-zero-works
- Discovery: see `plan/current/discovery.md`

## Product Layer
- User stories:
  - US-001: As a reader, I read two numbered lists, so that I know how a feature run and an initiative work.
  - US-002: As a maintainer, I get a failed check when the doc drifts from its rules or from a changed skill.
- Acceptance criteria confirmed: 6
  - `docs/how-zero-works.md` names each phase, P0 to P4, and each stage, I-A to I-E.
  - The doc holds only the two headings that its manifest lists, each with one numbered list and nothing else.
  - The doc holds no date, version, feature id, backlog id, ADR id, or `Last updated:` line.
  - The doc holds none of these words: "previously", "now", "new", "no longer", "changed", "since", "will".
  - `docs-check.mjs check` passes on the doc.
  - The manifest limits steps and words. Its `update_when` names the orchestrator skill, the phase skills, the initiative skill, and `roadmap-standards.md`.
- Constraints: each step is one sentence that names the actor and what the step produces.
- Integrations: `docs-check.mjs`, `gate-write.mjs`

## Architecture Layer
- Latency target: deferred - recorded in scope
- Availability target: deferred - recorded in scope
- Scalability target: deferred - recorded in scope
- Security: no new input and no new code path outside a test
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Markdown, a YAML manifest, and a Bash test
- Components: `ravintio-zero`, the pack
- Data ownership: `ravintio-zero` owns the doc test. The repo `docs/` folder owns the doc.
- Deployment: none
- API versioning: not applicable

## Component Paths
- docs/
- src/ravintio-zero/tests/
- ravintio-zero/tests/

## Scope
- In: the doc, its manifest, the manifest list in `docs/manifest/README.md`, and one test in both test trees
- Out: changes to `docs-check.mjs`, to any skill, and to `roadmap-standards.md`
- Deferred: performance targets, which block nothing

## Assumptions
- The manifest `update_when` globs cover whole skill folders - impact if wrong: a flow change leaves the doc stale.

## Risks
- A change to a covered file that leaves the flow alone still forces a doc edit. Likelihood medium, impact low.

## Dependencies
- Upstream: 0000644 governed living docs
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - process-reference-doc | ravintio-implement | a doc with a test |
| REQ-002 - doc-manifest | ravintio-implement | a manifest with a test |

## Repo Instructions
- `custom-001`: push to `origin` and create PRs without asking. Never commit to `main` or merge into it.
- `custom-002`: split long work into parallel subagents.
- `custom-004`: ship pushes and raises the PR, and never merges into `main`.
- `custom-006`: the exact setup refresh command has standing approval.

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 04 Dec 2026 @ 06:58 a.m. UTC
