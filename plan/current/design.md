# Design - 0000640-codex-end-to-end-test

## Feature
- Problem: No test runs a real Codex session against the files that `setup.sh codex` writes.
- Adoption mode: standard-iterative (signal: source in `src/` beside a `plan/_archive/` of 213 entries)
- Feature ID: 0000640-codex-end-to-end-test
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)
- Track: full. Version: 0.183.0 (minor bump from 0.182.0, set by the chart row for step 27)
- Run: initiative 0000613 step 27, autonomous. The human stop at P3 follows the chart decision row for step 27.

## Product Layer
- User stories:
  - US-001: As a maintainer, I run one command, so that I see pass or fail for each Codex setup check
  - US-002: As a maintainer, I supply a trust record once, so that the test checks the blocked merge without bypassing trust
  - US-003: As a maintainer, I run the test on my machine, so that it leaves my Codex home and my files unchanged
  - US-004: As a maintainer, I want CI to check the script's safety rules, so that no edit adds a bypass or a CI run
- Acceptance criteria confirmed: 5
- Constraints: never `--dangerously-bypass-hook-trust`. Never write trust settings into the person's Codex home. Model calls run on the person's OpenAI account, so the human approves each run.
- Integrations: `codex exec` 0.163.0 and a stub `gh`

## Architecture Layer
- Latency target: deferred - recorded in scope
- Availability target: deferred - recorded in scope
- Scalability target: deferred - recorded in scope
- Security: the script reads the person's `auth.json` and copies it to a temp `CODEX_HOME` with mode 600. It never prints it, and it deletes the copy on exit. The script holds no other credential.
- Data privacy: no regulated data
- Observability: one PASS or FAIL line per check, and a final count
- Cost boundary: at most 3 `codex exec` calls per run

## Engineering Layer
- Stack: Bash and `node` for JSON checks. Build target: local. CI: GitHub Actions, unchanged.
- Components: `ravintio-zero` (existing component pack) gets `tests/e2e/test-codex-setup.sh`, a CI guard suite, and a test README section
- Data ownership: none
- Deployment: local run on request. The runners and CI never call the script.
- API versioning: not applicable

## Component Paths
- ravintio-zero/
- src/ravintio-zero/
- docs/
- plan/

## Scope
- In: the e2e script in both test trees. A CI guard suite for its safety rules. A README section. A `component.yml` responsibility line.
- Out: any change to `setup.sh`, a hook, or a skill. Running the script in CI. A PowerShell version.
- Deferred: a model-free trust check. It blocks on a Codex flag that does not exist in 0.163.0.

## Assumptions
- The installed `codex` is 0.163.0 or newer and signed in - impact if wrong: the script prints one FAIL line and exits non-zero.
- Codex keys hook trust by the absolute hook path. The trust record then fits one fixed workspace path. Impact if wrong: the trusted state fails with a FAIL line that names the cause.
- A person creates the trust record once by hand in a Codex session - impact if wrong: the test checks the untrusted state only.

## Risks
- Codex changes its trust record format. Likelihood medium, impact medium. The untrusted state still runs.
- A model call ignores the prompt and runs another command. Likelihood low, impact low. The check reads the stub log and the exit code, not the model's words.
- The temp `CODEX_HOME` holds a credential copy. Likelihood certain, impact low. Mode 600, a trap deletes it on exit.

## Dependencies
- Upstream: `codex` CLI on the person's PATH, `node`, `git`, `bash`
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| All | ravintio-implement | Standard TDD loop for a script and its guard suite |

## Repo Instructions
- Git: work on a `feat/` branch, push as commits land, never commit to or merge into `main`. `gh pr merge --squash` only for the step PR into `initiative/*`.
- Commit each artifact on its own.
- Orchestrator: prefer subagent decomposition for long tasks.
- Ship: push and raise the PR, never merge into `main`.
- Setup refresh: run only `ravintio-zero/setup.sh claude-code --strict-orchestrator` without asking.

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted, initiative 0000613 chart) // Date and Time confirmed: 30 Nov 2026 @ 05:48 AM UTC
