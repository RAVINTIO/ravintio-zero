# Design - 0000735-watcher-relays-every-event

## Feature
- Problem: the initiative watcher misses build log events that a step inserts above the end of its log.
- Adoption mode: standard-iterative
- Feature ID: 0000735-watcher-relays-every-event
- Discovery: see `plan/current/discovery.md`

## Product Layer
- User stories:
  - US-001: As the coordinator, I read one event line for each phase event, so that no stop sits unreported.
- Acceptance criteria confirmed: 4
  - AC-1: An event line that a step inserts anywhere in its build log prints once.
  - AC-2: A fixture with four running steps, two with bulleted phase lines, prints every event once.
  - AC-3: A step that appends `- P4 Ship: Blocked: ...` gives one event line.
  - AC-4: A concurrent step whose log ship moved to its own archive still prints its new events, and no old one twice.
- Constraints: the watcher writes no file and keeps its state in memory. The fixture waits on events, not on time.
- Integrations: none

## Architecture Layer
- Latency target: an event prints on the first poll after the write, and the poll stays 10000 ms
- Availability target: not applicable
- Scalability target: up to 9 concurrent steps, the chart limit
- Security: the watcher keeps its symlink refusals for every path it reads. No auth. No private data.
- Data privacy: no regulated data
- Observability: watcher stdout
- Cost boundary: not constrained

## Engineering Layer
- Stack: Node scripts with no dependencies, Bash test suites, GitHub Actions CI
- Components: `ravintio-zero`, the pipeline pack
- Data ownership: no dataset changes
- Deployment: the pack files ship in the repo
- API versioning: not applicable
- Change:
  - Replace the line position in `initiative-watch.mjs` with a count of each event text already seen. A pass prints each occurrence above that count. The count never falls.
  - Apply it to the serial path and to each concurrent step.
  - If a concurrent step has no `plan/current/build-log.md`, read the newest archived log of its own feature in its own worktree.
  - Add the test aid `--poll-ms <n>`. The default stays `POLL_MS`.

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In: the watcher, its suite in both test trees, and the watcher text in the roadmap standards and living docs.
- Out: the driver, the status script, and the console.
- Deferred: none

## Assumptions
- A new event differs in text or adds one more copy. Impact if wrong: a line that a step removes and writes again prints once.

## Risks
- A step that rewrites an old event line prints it again as new. Likelihood low, impact low.
- The new suite depends on process timing. Likelihood medium, impact medium. It waits on output with a wide bound.

## Dependencies
- Upstream: `initiative-chart.mjs`
- Downstream: the `ravintio-initiative` skill relays the event lines
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - relay-inserted-events | ravintio-implement | Script change with a failing test first |
| REQ-002 - follow-archived-step-log | ravintio-implement | Same script and suite |

## Repo Instructions
- `custom-001-local-git-only.md`: fetch, pull, push, and `gh pr create` need no approval. Never commit to `main` or merge into it. Commit after every artifact.
- `custom-002-prefer-subagent-decomposition.md`: split independent units into subagents, or state why a task cannot be split.
- `custom-004-ship-push-and-raise-pr.md`: ship pushes and raises the PR without asking.
- `custom-006-standing-setup-refresh-approval.md`: `ravintio-zero/setup.sh claude-code --strict-orchestrator` needs no further approval.

## Confirmation
Human confirmed this design before proceeding: yes, draft-accepted (initiative) // Date and Time confirmed: 05 Dec 2026 @ 01:16 AM GMT

Version: 0.189.0 plus the row's `minor` bump gives 0.190.0 to plan with. The merge queue sets the released version.
Run mode: autonomous. Run speed: standard.
