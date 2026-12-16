# Design - 0000903-eval-clone-isolation

## Feature
- Problem: an eval score does not measure the skill under test, and a brief keeps processes and variables it does not need.
- Adoption mode: standard-iterative
- Feature ID: 0000903-eval-clone-isolation
- Discovery: see `plan/current/discovery.md`
- Version: minor bump from 0.230.0, set by the merge queue

## Product Layer
- User stories:
  - US-001: As a maintainer, I score a brief in a clone that holds the pack of `--ref`, so that the score measures that skill.
  - US-002: As a maintainer, I get results only after the brief's processes stop, so that none can change an output.
  - US-003: As a maintainer, I give a brief only the variables it needs, so that it cannot read the rest.
- Acceptance criteria confirmed: 4
- Constraints: no live model call. No change that widens what a brief may do.
- Integrations: none

## Architecture Layer
- Latency target: setup adds under 60 seconds to each brief.
- Availability target: not applicable, a local script.
- Scalability target: not applicable, briefs run one at a time.
- Security: the source repo and the briefs stay trusted input. A brief gets an allowlist of variables.
- Data privacy: no regulated data.
- Observability: each failed brief names its reason in the result note.
- Cost boundary: no paid call in this run.

## Engineering Layer
- Stack: Node.js built-ins and bash, GitHub Actions CI, build target local.
- Lint and format: `node --check` on the script.
- Components: `ravintio-zero`, the pack.
- Data ownership: the runner owns the output folder and each clone in it.
- Deployment: ships with the pack.
- API versioning: not applicable.

### Clone preparation

1. Check out `--ref` and clear the inherited run state, as today.
2. Remove `origin` and clear the reflog.
3. Run `bash ravintio-zero/setup.sh claude-code` in the clone, with the brief's variables. A missing script or a non-zero exit fails the brief.
4. Commit any change that setup made to tracked or unignored files, and keep `main` on that commit.
5. Check that the installed `SKILL.md` of `--skill` starts with the text of the clone's source file. Setup appends override blocks after it. If it does not, fail the brief.
6. Write the sandbox settings to `.claude/settings.local.json`, as today.

### Process group

The runner starts setup and each brief as the leader of its own process group. When the command exits, times out, or the runner gets a signal, the runner stops the whole group. It reads results only after that. A process that starts a new session leaves the group. Windows has no process group, and the sandbox does not run there.

### Variables

A brief and setup get only these variables:

- `HOME`, `PATH`, `USER`, `LOGNAME`, `SHELL`, `TERM`, `TMPDIR`, `TZ`, `LANG`, and each `LC_` variable
- the Windows profile and system variables
- each `ANTHROPIC_` and `CLAUDE_` variable, and `XDG_CONFIG_HOME`, for the model login
- `AWS_` variables only if the maintainer sets `CLAUDE_CODE_USE_BEDROCK`
- `GOOGLE_` variables and `CLOUD_ML_REGION` only if the maintainer sets `CLAUDE_CODE_USE_VERTEX`
- the proxy and certificate variables
- each `OTEL_` variable that holds no Langfuse key

The new flag `--pass-env {name}` adds one variable by name. It never adds a variable that the runner drops today.

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/

## Scope
- In: backlog entries 0000771 and 0000772.
- Out: a live paid eval run.
- Deferred: the live sandbox check and a block on reads outside the clone. Both stay as a new backlog entry.

## Assumptions
- The model login works from the allowlisted variables and `HOME`. Impact if wrong: a brief fails, and `--pass-env` adds the variable.

## Risks
- A maintainer's login needs a variable outside the list. Likelihood low, impact low.
- Setup installs a hook that stops a brief. Likelihood low, impact medium, and the score then shows the real pipeline.

## Dependencies
- Upstream: none
- Downstream: `eval-compare.mjs` reads `results.json`, which keeps its shape.
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - installed pack | ravintio-implement | Script and suite change |
| REQ-002 - process group stop | ravintio-implement | Script and suite change |
| REQ-003 - variable allowlist | ravintio-implement | Script and suite change |

## Repo Instructions
Four files in `ravintio-overrides/instructions/` apply:

- git permissions
- subagent decomposition
- ship push and PR
- the standing setup refresh approval

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // 16 Dec 2026 @ 06:25 UTC
