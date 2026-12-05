# Design - 0000747-ship-order-and-suite-reuse

## Feature
- Problem: ship fails its docs check on a fresh ADR. A live run passes on an exit code. A step repeats a long suite run.
- Adoption mode: standard-iterative
- Feature ID: 0000747-ship-order-and-suite-reuse
- Discovery: see `plan/current/discovery.md`

## Product Layer
- User stories:
  - US-001: As a step agent, I index ADRs before the ship docs check, so that it passes
  - US-002: As a human at a live-run stop, I see the proof output, so that an exit code never passes alone
  - US-003: As a step agent, I reuse the P2 suite run in P3, so that the step saves a run
- Acceptance criteria confirmed: 6
- Constraints: pack edits go in `src/ravintio-zero/` with a mirror in `ravintio-zero/`. New tests go in both test trees.
- Integrations: none

## Architecture Layer
- Latency target: a reused run saves one full suite run of about 30 minutes. The reuse check ends in under 5 seconds.
- Availability target: not applicable
- Scalability target: not applicable
- Security: the new script runs `git` with an argument array and no shell. It treats the saved output as data. Any doubt exits 1, so the suite runs again.
- Data privacy: no regulated data
- Observability: the script prints one line with its verdict and reason
- Cost boundary: not constrained

## Engineering Layer
- Stack: Markdown skills, Node.js ESM with no new packages, Bash tests, GitHub Actions. Build target: local
- Components: `ravintio-zero`, the pack
- Data ownership: `ravintio-zero` owns its skills, scripts, and tests
- Deployment: none, the pack installs with `setup.sh`
- API versioning: not applicable

Decisions:

1. Ship Step 3 accepts the run's ADRs and adds the index rows before the docs checks. Step 4 loses that item.
2. The validate skill gains one rule for live-run stops. The stop names one output of the work under test. P3 reads it before it logs the stop as passed.
3. P2 commits, then runs its full suite in a clean clone with `clean-clone-test.mjs -- sh -c "{command}"`. P3 uses the same form.
4. `clean-clone-test.mjs` prints the commit id and the command before the command runs.
5. A new script, `suite-reuse.mjs check {output}`, exits 0 only if all of these hold:
   - the output names a commit and the command that `baseline-command.mjs` prints
   - the output holds the `Feature suites:` totals line
   - no tracked or untracked file differs from that commit outside `plan/current/`
6. After exit 0, P3 still runs `baseline-failures.mjs check` on the same output. CI still runs the full suite on the PR head.

## Component Paths
- src/ravintio-zero/
- ravintio-zero/

## Scope
- In: the ship, validate, and implement skills, `clean-clone-test.mjs`, the new script, and tests
- Out: the P0 baseline run, CI jobs, named suite runs, and entry 0000775
- Deferred: nothing deferred

## Assumptions
- No suite result depends on files under `plan/current/` - impact if wrong: P3 reuses a result that a fresh run would not give. CI on the PR head still catches it.
- The host keeps a background task's output file until P3 - impact if wrong: the check exits 1 and the suite runs again.

## Risks
- A wrong reuse hides a failing suite until CI. Likelihood low, impact medium. The script exits 1 on any doubt.
- A test pins text that moves in the ship skill. Likelihood medium, impact low. Update the pin in this step.

## Dependencies
- Upstream: none
- Downstream: every later run that uses the pack
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - adr-index-order | ravintio-implement | One text move with its test |
| REQ-002 - live-run-proof | ravintio-implement | One rule with its test |
| REQ-003 - suite-reuse | ravintio-implement | Script and skill text through the TDD loop |

## Repo Instructions
Read from `ravintio-overrides/instructions/`:

- `custom-001-local-git-only.md`: git permissions. The agent may fetch, pull, push, and run `gh pr create`. Only the human commits to `main` or merges into it. Commit after every artifact.
- `custom-002-prefer-subagent-decomposition.md`: split long tasks into parallel subagents, or state why a task cannot split.
- `custom-004-ship-push-and-raise-pr.md`: ship pushes and raises the PR, and never merges into `main`.
- `custom-006-standing-setup-refresh-approval.md`: the exact command `ravintio-zero/setup.sh claude-code --strict-orchestrator` needs no further approval.

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 05 Dec 2026 @ 04:23 UTC
