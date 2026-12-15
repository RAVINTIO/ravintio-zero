# Design - 0000897-ship-template-and-test-writer-text

## Feature
- Problem: six gaps in pack text cost failed commands, a design change, a lost record, or an untested rule.
- Adoption mode: standard-iterative
- Feature ID: 0000897-ship-template-and-test-writer-text
- Discovery: see `plan/current/discovery.md`

## Product Layer
- User stories:
  - US-001: As a step session, I commit the CI duration marker before the archive, so that the removal succeeds
  - US-002: As a step session, I commit `plan/current` changes before the archive, so that no archive command fails
  - US-003: As a discovery agent, I list a bumped component manifest in the design, so that `gate-write` allows the edit
  - US-004: As a plan agent, I state both bounds for a number or time, so that a huge value gets a test
  - US-005: As a test writer, I cover each input validation line, so that no rule reaches green code untested
  - US-006: As a reviewer, I keep the iteration log after ship, so that both records survive
- Acceptance criteria confirmed: 6
- Constraints: no hook or guard changes, and `SKILL.md` files stay at or under 1720 lines
- Integrations: none

## Architecture Layer
- Latency target: not applicable to pack text
- Availability target: not applicable
- Scalability target: not applicable
- Security: no authentication surface, and pack text is public
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Markdown pack text, Bash suites, GitHub Actions, build target local
- Lint and format: `node ravintio-zero/scripts/prose-check.mjs check --files {changed docs}`
- Components: `ravintio-zero`, the pack
- Data ownership: `ravintio-zero` owns its skills, templates, and tests
- Deployment: merge to `main` through the initiative branch
- API versioning: not applicable
- Version: 0.226.0 planned (minor). The merge queue sets the released version.
- Iteration log path: `plan/changelog/{feature-id}-{date}-iteration.md`. The PR changelog keeps its path.

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In: the six backlog entries 0000820, 0000852, 0000851, 0000874, 0000781, and 0000778
- Out: hook and guard changes, new scripts
- Deferred: nothing

## Assumptions
- No script reads the iteration log by name. Impact if wrong: that reader misses the log.
- Ship reads the archived build log after Step 4. Impact if wrong: the report misses the CI marker.

## Risks
- A suite pins text that the step edits. Likelihood medium, impact low. The step updates the pin.
- Another step edits the same skill file. Likelihood medium, impact medium. The step merges the initiative branch before the closing push.

## Dependencies
- Upstream: step 1 of initiative 0000876, merged
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - ci-marker-order | ravintio-implement | Text rule with a suite |
| REQ-002 - archive-staged-changes | ravintio-implement | Text rule with a git fixture suite |
| REQ-003 - manifest-component-path | ravintio-implement | Text rule with a `gate-write` suite |
| REQ-004 - numeric-bounds | ravintio-implement | Template and skill text with a suite |
| REQ-005 - input-validation-cases | ravintio-implement | Skill text with a suite |
| REQ-006 - iteration-log-path | ravintio-implement | Skill and template text with a suite |

## Repo Instructions
The files in `ravintio-overrides/instructions/` apply:

- Human sessions use a `feat/` branch. Commit at once. Merging into `main` is human-only.
- Split independent units into parallel subagents where the units are large enough.
- Ship pushes the branch and raises the PR.
- The standing setup refresh approval covers one exact command.

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 15 Dec 2026 @ 08:50 PM GMT
