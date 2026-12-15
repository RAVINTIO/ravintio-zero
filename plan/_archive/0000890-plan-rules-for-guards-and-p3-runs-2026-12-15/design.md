# Design - 0000890-plan-rules-for-guards-and-p3-runs

## Feature
- Problem: The plan skill has no rule for five gaps that earlier runs found late, in P2 or P3.
- Adoption mode: standard-iterative (signal: source in `src/` beside `plan/_archive/`)
- Feature ID: 0000890-plan-rules-for-guards-and-p3-runs
- Discovery: see `plan/current/discovery.md`

## Product Layer
- User stories:
  - US-001: As a plan author, I name the P3 run method for a criterion that needs a driving script. The script then lands as a suite case.
  - US-002: As a plan author, I list the text forms of a free-text guard. P2 then finds no new form.
  - US-003: As a plan author, I list where a guard reads each input, so that a working tree read gets its own bypass row.
  - US-004: As a plan author, I grep the tests for each name that a workflow edit adds. The scan then finds a suite that bans that text.
  - US-005: As a plan author, I read the code that draws a named UI message. The branch-point reads table then lists that file.
- Acceptance criteria confirmed: 5
- Constraints: Edit both trees. `gate-write` stays as strict as it is. No skill line cap change.
- Integrations: none

## Architecture Layer
- Latency target: not applicable
- Availability target: not applicable
- Scalability target: not applicable
- Security: no auth. No guard widens. Data classification: public repo text.
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: markdown references and bash suites / GitHub Actions CI / Build target: ci-only
- Lint and format: `node ravintio-zero/scripts/prose-check.mjs` through the commit hook
- Components: ravintio-zero, the pack that holds the plan skill and its suites
- Data ownership: ravintio-zero owns `ravintio-zero/skills/ravintio-plan/references/`
- Deployment: none
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In: five plan rules, one suite for each, living docs that a glob triggers.
- Out: any guard change, skill line cap change.
- Deferred: nothing deferred.

## Assumptions
- None of the five entries is already done - impact if wrong: the step builds a rule that exists.
- The plan skill has 151 free lines, and the rules go to `references/` - impact if wrong: the cap test fails.

## Risks
- A suite pins text that the step edits. Likelihood medium, impact low. P1 runs the Test impact scan.
- The rules add lines to `plan-rules.md`, which a living doc `limits` entry may cap. Likelihood low, impact low.

## Dependencies
- Upstream: none
- Downstream: none
- Approved dependencies: none. Initiative rows for step 14 add no dependency.

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| US-001 to US-005 | ravintio-plan | Each rule edits a plan skill reference |

## Repo Instructions
- custom-001 local git only
- custom-002 prefer subagent decomposition
- custom-004 ship push and raise PR
- custom-006 standing setup refresh approval

Version: plan with 0.223.0 (minor bump on 0.222.0). The merge queue sets the released version.

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 15 Dec 2026 @ 04:52 PM UTC
