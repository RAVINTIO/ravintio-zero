# Design - 0000655-route-approval-to-stopped-step

## Feature
- Problem: A coordinator has no named route to deliver a human approval to a stopped step. The step restarts without it.
- Adoption mode: standard-iterative
- Feature ID: 0000655-route-approval-to-stopped-step
- Discovery: see `plan/current/discovery.md`

## Product Layer
- User stories:
  - US-001: As a coordinator, I commit the approval on the step's `feat/` branch before the restart, so that the step finds it.
  - US-002: As a coordinator, I read one rule in the initiative skill, so that I never leave an approval uncommitted in a step worktree.
- Acceptance criteria confirmed: 4
- Constraints: the initiative skill stays under 120 lines. The two pack trees stay identical.
- Integrations: none

## Architecture Layer
- Latency target: deferred - recorded in scope
- Availability target: deferred - recorded in scope
- Scalability target: deferred - recorded in scope
- Security: the route adds no permission. The approval commit holds the human's recorded decision, and no credential. Data classification: none.
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Markdown standards and skills, bash test suites
- Components: `ravintio-zero` holds the edited standard, the edited skill, and the new test.
- Data ownership: the roadmap standards and the initiative skill belong to `ravintio-zero`.
- Deployment: none
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- plan/
- docs/

## Scope
- In: a roadmap standards section with the rule `rm-approval-route`.
- In: one rule line in the initiative skill, `ini-approval-route`.
- In: a test in both trees that pins both rules.
- In: backlog entry 0000687 (watcher missed phase events), filed by the queue item `watcher-missed-phase-events`. The step files it and does not fix it.
- Out: a script that commits the approval.
- Out: the worktree fast-forward (0000599) and the watcher fix (0000687).
- Deferred: nothing deferred.

## Assumptions
- The coordinator knows the step worktree path - impact if wrong: the commit lands on the wrong branch.
- The skill gains one line - impact if wrong: the 120 line test fails and a line elsewhere must shrink.

## Risks
- The skill edit triggers the driver `Restart:` stop after the merge - likelihood high, impact low. The initiative skill restarts the driver without asking.
- Both trees drift apart - likelihood low, impact medium. The step edits both and the sync test checks them.

## Dependencies
- Upstream: none
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - standards rule | ravintio-implement | standard text with a test |
| REQ-002 - skill rule | ravintio-implement | skill text with a test |

## Repo Instructions
Git Permissions, Commit Granularly, the standing setup refresh approval, and the ship push rule from `ravintio-overrides/instructions/`. Decision applied (initiative chart): the coordinator commits the approval on the step's `feat/` branch in its worktree before the restart.

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 30 Nov 2026 @ 02:07 AM CET
