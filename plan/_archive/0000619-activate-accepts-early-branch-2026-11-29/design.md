# Design - 0000619-activate-accepts-early-branch

## Feature
- Problem: `initiative-activate.mjs` blocks with `{branch} already exists on origin and holds no draft to activate` when the human cut `initiative/{id}-{slug}` before the chart. The chart then needs its own draft PR into that branch before activation runs. `roadmap-standards.md` does not describe the early-branch order.
- Adoption mode: standard-iterative (signal: `plan/_archive/` beside `src/`)
- Feature ID: 0000619-activate-accepts-early-branch
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)
- Track: full, with the initiative self-confirmation of I-C Run
- Version: last known 0.161.0, bump minor, planned 0.162.0. The merge queue sets the released version.
- Source: backlog entry 0000612, pulled in by the step row.

## Product Layer
- User stories:
  - US-001: As a coordinator, I activate an early initiative branch with no draft, so that the chart lands in one activation PR.
- Acceptance criteria confirmed: 3
  - AC-001: Given an `initiative/{id}-{slug}` branch on `origin` with no draft, and a draft path the human names, `initiative-activate.mjs --yes {path}` opens one PR into that branch. The PR carries `plan/current-initiative/initiative.md` with status `active`. The script prints no `holds no draft` block.
  - AC-002: Given an early branch with no draft and no draft path, the script still blocks. The block message names the new draft-path form.
  - AC-003: The I-A Chart and I-B Activate sections of `roadmap-standards.md` describe the early-branch order and the draft-path form.
- Constraints: A pack edit lands in `src/ravintio-zero/` and `ravintio-zero/` together. A new test goes in both test trees. Every sentence follows `ravintio-zero/standards/writing-standards.md`. The script keeps its limits: git and gh only, no force push, merges only into `initiative/*`.
- Integrations: none

## Architecture Layer
- Latency target: not applicable, script and text change
- Availability target: not applicable, script and text change
- Scalability target: not applicable, script and text change
- Security: no auth change. The named draft path resolves inside the repo root. The script refuses a symlink and a path outside the root. Data classification: none.
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Node 20 script, Markdown standards text, Bash regression tests, GitHub Actions CI. Build target: none.
- Components: `ravintio-zero`, the pack that holds the activate script, the roadmap standards, and their tests
- Data ownership: `ravintio-zero` owns the script, the standards, and the tests. No other component writes them.
- Deployment: pack files in the repo, no runtime
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In: let `initiative-activate.mjs` take a draft at a path the human names when the early branch holds no draft. Describe the early-branch flow in the I-A Chart and I-B Activate sections of `roadmap-standards.md`. One regression test in each test tree.
- Out: the pre-chart cut command and id reservation. A change to `merge-guard`, to the driver, or to the CI workflow.
- Deferred: a command that cuts and pushes an empty `initiative/{id}-{slug}` and reserves the id. It blocks nothing, because the human can cut the branch with git and reserve the id with `reserve-id.mjs`.

## Assumptions
- The human cuts the early branch and reserves the id by hand today. Impact if wrong: the activation flow needs the deferred cut command.
- The named draft sits in the working tree of the repo that runs the script. Impact if wrong: the script cannot read the chart before it switches branches.

## Risks
- A suite pins the old block text or the activate step list. Likelihood medium, impact low. The step updates the pin and logs a `Rework:` line per the chart.
- Reading the draft before the branch switch loses an uncommitted draft if a later step fails. Likelihood low, impact low. The script reads the draft into memory and leaves the file on disk.

## Dependencies
- Upstream: none
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - activate-named-draft | ravintio-implement | Script change with one regression test |
| REQ-002 - early-branch-standards | ravintio-implement | Standards text with a pin check |

## Repo Instructions
Four files in `ravintio-overrides/instructions/` apply: local git only, prefer subagent decomposition, ship pushes and raises the PR, and standing setup refresh approval.

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 29 Nov 2026 @ 07:33 p.m. GMT
