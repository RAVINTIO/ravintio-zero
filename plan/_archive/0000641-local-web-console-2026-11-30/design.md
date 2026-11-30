# Design - 0000641-local-web-console

## Feature
- Problem: The human follows an initiative through the coordinator's chat replies, and each control needs a coordinator turn. Progress is invisible between replies.
- Adoption mode: standard-iterative (signal: `plan/_archive/` holds prior runs and `src/` holds source)
- Feature ID: 0000641-local-web-console
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)
- Track: full
- Version: 0.182.0 to 0.183.0 (minor, the queue sets it at merge)
- Decisions: the rows for steps 1-30 apply. The build log logs each one.

## Product Layer
- User stories:
  - US-001: As a human on the loop, I open one page, so that I see the run state.
  - US-002: As a human on the loop, I click a control, so that the coordinator's script runs.
  - US-003: As a human on the loop, I start the console with a token, so that no other page or machine reaches it.
- Acceptance criteria confirmed: 7
- Constraints: every control calls an existing script. The console offers no merge, resume, prompt, or tree edit.
- Integrations: `initiative-status.mjs`, `initiative-pause.mjs`, `initiative-queue.mjs`, `initiative-run.mjs`, `gh pr checks`

## Architecture Layer
- Latency target: a status request answers in under 1 second on a fixture repo. The server polls `gh` at most once a minute.
- Availability target: deferred - recorded in scope
- Scalability target: one local human, one browser tab or a few
- Security: loopback bind only, random token on every request, `Origin` check on every POST, redaction of tokens and keys in the log tail, read-only mode. Data classification: local repo files, no regulated data.
- Data privacy: no regulated data
- Observability: the server prints the URL once and one line per control it runs
- Cost boundary: not constrained

## Engineering Layer
- Stack: Node.js ES modules, `node:http`, one static HTML page, Bash tests. No new package.
- Components: `ravintio-zero` (one component). It gains five files.
  - `console.mjs`: the entry.
  - `console-read.mjs`: the readers.
  - `console-control.mjs`: the controls.
  - `console-server.mjs`: HTTP and events.
  - `console-page.html`: the page.
- Data ownership: no data. The console reads files the driver and steps own.
- Deployment: pack files in `src/ravintio-zero/`, mirrored to `ravintio-zero/`. Setup never installs or starts the console.
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In: readers, controls, server, page, read-only mode, gated run view, tests, docs, ADR.
- Out:
  - A merge into `main` or of a step PR.
  - A tree edit while the driver holds the lock.
  - A resume or prompt into a step.
  - HTTPS, accounts, and a remote bind.
  - Setup installing the console.
- Deferred: a skill that reuses the readers. It blocks nothing.

## Assumptions
- `initiative-status.mjs` can export its reader with no change to its output - impact if wrong: the console copies the logic and a test pins the match.
- A test can bind port 0 and read the address back - impact if wrong: tests use a fixed free port.
- A fake `gh` on `PATH` can stand in for GitHub - impact if wrong: the poll test needs another seam.

## Risks
- A control runs a script with the wrong arguments. Likelihood low, impact medium. Controls take no free text except a queue item, and tests pin each argument list.
- The log tail leaks a secret. Likelihood medium, impact high. A redaction test covers tokens and keys, and the tail shows parsed lines only.
- The pack trees drift. Likelihood low, impact medium. The mirror diff runs in the suite.

## Dependencies
- Upstream: step 26 (merged), the `console` lane predecessor.
- Downstream: none.
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| Plan requirements are set in P1 | ravintio-implement | scripts with tests and a docs unit |

## Repo Instructions
- custom-001 local git only, custom-002 prefer subagent decomposition, custom-004 ship pushes and raises the PR, custom-006 standing setup refresh approval. None change this step.

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 30 Nov 2026 @ 05:48 AM local (2026-11-30T05:47:06Z)
