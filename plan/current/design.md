# Design - 0000643-langfuse-skill-evaluation

## Feature
- Problem: The evaluation runner prints a score per brief but keeps no history. The maintainer cannot compare two skill commits or two models side by side, and has no record of cost per brief.
- Adoption mode: standard-iterative (signal: `plan/_archive/` holds prior runs and `docs/about.md` names version 0.185.0)
- Feature ID: 0000643-langfuse-skill-evaluation
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)
- Track: full
- Version: 0.185.0 to 0.186.0 (minor, the queue sets it at merge)
- Decisions: Langfuse keys and model calls need the human at P3 (chart row for step 30). Queue items name three more units: the `gate-write` subshell fix, the Langfuse install doc, and two backlog entries already filed.

## Product Layer
- User stories:
  - US-001: As a maintainer, I run the runner with `--langfuse`, so that each brief yields one trace. The trace carries the skill, its commit, and the model.
  - US-002: As a maintainer, I compare two runs on the same briefs, so that I see each rubric score for both. For two models, I also see the cost per brief.
  - US-003: As a maintainer, I keep every Langfuse key in my environment, so that no key reaches a tracked file, a log, or agent context.
  - US-004: As a maintainer, I follow one install guide, so that Langfuse runs on my own machine with Docker Compose.
  - US-005: As a maintainer, I rely on `gate-write` to check a write after a subshell `cd` against the real folder. It then allows only what the design lists.
- Acceptance criteria confirmed: 8
- Constraints: the runner runs locally on request and never in CI. The `langfuse` package loads only when the maintainer passes `--langfuse`. The default run never loads it. Keys come from `LANGFUSE_PUBLIC_KEY`, `LANGFUSE_SECRET_KEY`, and `LANGFUSE_BASEURL`. The subshell change narrows the guard and widens nothing.
- Integrations: the `langfuse` npm package (3.39.2), a self-hosted Langfuse v3 server on the maintainer's machine, and the `claude` command line

## Architecture Layer
- Latency target: not constrained. A run takes as long as the model takes.
- Availability target: deferred - recorded in scope
- Scalability target: deferred - recorded in scope
- Security: the runner reads the three Langfuse variables from the environment only. It never prints, logs, or writes a key. It exits with code 2 before any model call if a key is missing under `--langfuse`. Data classification: none regulated. A trace holds the brief name, the scores, and the model name, never the brief text.
- Data privacy: no regulated data
- Observability: one Langfuse trace per brief, one Langfuse score per rubric item, and one dataset run per skill commit and model
- Cost boundary: each run costs paid model calls on the maintainer's account. The runner prints the brief count and needs `--yes`. The cost per brief appears in the trace and in the comparison.

## Engineering Layer
- Stack: Node.js ES modules, Bash tests, one npm package (`langfuse`) kept in its own folder
- Components: `ravintio-zero` (one component). It gains `scripts/eval-langfuse/` (reporter and `package.json`), `scripts/eval-compare.mjs`, new runner options, and an install guide in `docs/`.
- Data ownership: the runner owns its output folder and its `results.json`. Langfuse owns the traces. The runner writes to Langfuse only through the reporter.
- Deployment: pack files in `src/ravintio-zero/`, mirrored to `ravintio-zero/`. Langfuse runs in Docker Compose outside this repo.
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/
- .gitignore

## Scope
- In:
  - REQ-001: the reporter sends one trace per brief with the tags skill, skill commit, and model, plus one score per rubric item.
  - REQ-002: the runner gains `--skill`, `--model`, `--ref`, and `--langfuse`. It reads cost, tokens, and turns from `claude -p` output and writes `results.json`.
  - REQ-003: `eval-compare.mjs` prints two result sets side by side, with each rubric score and the cost per brief.
  - REQ-004: no Langfuse key appears in a tracked file, an output file, or a log.
  - REQ-005: `gate-write` restores the folder from before a subshell when the subshell closes (queue item `gate-write-subshell-cd`).
  - REQ-006: `docs/langfuse-local-install.md`, a link from the architecture overview, and the standards update (queue item `langfuse-install-doc`).
  - Queue items `flaky-late-reply-wait` and `step-guard-evasion`: filed as backlog entries 0000699 and 0000700 with no build.
- Out:
  - Any CI job that runs the runner.
  - Any Langfuse Cloud use.
  - A change to the three briefs.
  - A build of entries 0000699 and 0000700.
- Deferred: a doc manifest for `docs/langfuse-local-install.md`. Step 31 adds manifests, and the build report notes that the file needs a how-to manifest. Live traces need the human's keys, so the live run waits at P3.

## Assumptions
- The `claude -p --output-format json` result holds `total_cost_usd`, `num_turns`, and `usage` - impact if wrong: the rubric items for cost, tokens, and turns read as missing. The live run at P3 shows it.
- The SDK reads `LANGFUSE_BASEURL` and no `LANGFUSE_HOST` - impact if wrong: traces go to the wrong host. The install doc names the variable the SDK reads.
- A fake client can stand in for the SDK in tests - impact if wrong: the tests need a local HTTP stub.

## Risks
- The human sets no keys, so no live trace exists. Likelihood medium, impact medium. The step waits at P3 and the tests cover the reporter with a fake client.
- A key leaks into a log. Likelihood low, impact high. REQ-004 tests the runner output and the tracked files.
- The subshell fix blocks a command that passed before. Likelihood low, impact low. The change only narrows the guard.
- A new npm package adds supply-chain exposure. Likelihood low, impact medium. The step pins the version and commits the lock file. Nothing installs until the maintainer runs `npm ci` in the folder.

## Dependencies
- Upstream: step 29 (merged) for the runner and the briefs.
- Downstream: step 31 adds manifests to docs. It needs one for `docs/langfuse-local-install.md`.
- Approved dependencies: the `langfuse` npm package (library), the Langfuse web and worker images, and the Postgres, ClickHouse, Redis, and MinIO images (services). The chart approved each for step 30.

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - Langfuse reporter | ravintio-implement | script with a test |
| REQ-002 - runner options and results file | ravintio-implement | script with a test |
| REQ-003 - comparison command | ravintio-implement | script with a test |
| REQ-004 - no key in files or logs | ravintio-implement | test over tracked files and output |
| REQ-005 - gate-write subshell restore | ravintio-implement | hook with a test in both trees |
| REQ-006 - install guide and standards | ravintio-implement | docs unit |

## Repo Instructions
- custom-001 local git only, custom-002 prefer subagent decomposition, custom-004 ship pushes and raises the PR, custom-006 standing setup refresh approval. None change this step.

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 30 Nov 2026 @ 08:12 AM GMT
