# Architecture Overview

## What this repo is

This repo is RAVINTIO Zero itself. It holds one component, `ravintio-zero`, which other projects install into their working tree.

RAVINTIO Zero is not a service. It has no runtime of its own. It ships these things:

1. **Skills.** Markdown instructions that Claude Code auto-discovers from `.claude/skills/`. Thirteen skills drive the five-phase pipeline and its support work.
2. **Hooks.** Node `.mjs` scripts that Claude Code invokes synchronously at tool-call boundaries. Enforcement hooks block or annotate. Git hooks guard commits and pushes. No hook makes an outbound network call.
3. **Standards, templates, and schemas.** The reference material that skills read from `ravintio-zero/` by full path.
4. **Setup scripts.** `setup.sh` and `setup.ps1` copy the above into a target project and wire `.claude/settings.json`.

The pack source lives in `src/ravintio-zero/`. The root `ravintio-zero/` is a plain installed copy. Hooks, the driver, and skills run that copy. Run `node src/ravintio-zero/scripts/sync-installed.mjs` to refresh it from the source. Add `--check` to compare the two byte for byte. Consumer repos install the pack at `ravintio-zero/` and keep that path. See `src/ravintio-zero/docs/layout.md` and ADR 0295.

The repo runs its own pipeline on the installed `ravintio-zero/`. Git reads its hooks from `ravintio-zero/hooks` through `core.hooksPath`.

---

## Pipeline

The pipeline runs five phases, numbered P0 to P4. There is one route: every change is a feature change, and a small change is a small run. Each agent message starts with its phase prefix, then a status and a one-liner, as in `P1 Plan: Complete: 4 requirements, 2 ADRs`. The status is Starting, Resuming, Complete, Question, Blocked, or Skipped. `Question:` asks the human a question and ends with a question mark. `Blocked:` marks an exception stop only. A step that waits on its own work keeps working (ADR-0318).

| Phase | Prefix | Owning skill |
|-------|--------|--------------|
| Discovery | `P0 Discovery:` | ravintio-orchestrator |
| Plan | `P1 Plan:` | ravintio-plan |
| Implement | `P2 Implement:` | ravintio-implement |
| Validate and accept | `P3 Validate:` | ravintio-validate-and-accept |
| Ship | `P4 Ship:` | ravintio-ship |

### Story map and Gherkin criteria

P1 starts with a story mapping pass. It writes `plan/current/story-map.md` from `templates/story-map.template.md`, with the user's activities along the top and the stories under each one. A gap that the brief states or implies becomes another story and a requirement. Any other gap goes to the out-of-scope list. `templates/requirement.template.md` asks the author for one criterion on the empty list of each list output.

Each acceptance criterion is one checkbox line, `- [ ] AC-{n}: {name}`, with indented `Given`, `When`, and `Then` bullets under it. `And` and `But` continue the step above. The limit of three criteria counts checkbox lines.

`scripts/consistency-check.mjs` reports a criterion that lacks a step or holds steps out of order, with the file and criterion. It also reports a plan that has requirements but no `story-map.md`, and a story map that misses a requirement's story. Every execution plan holds a `## Concurrency plan` table of units, dependencies, write targets, and batches. Check 8 reports a plan that lacks the section. It reports a unit alone in its batch with no reason. It reports two units in one batch that share a write target. It reports a dependency on a unit in the same or a later batch.

Check 8 also reads an optional `Shared resources` column and reports two units in one batch that name one resource. Check 9 reports an ADR that names a Bash 4 feature without an `Oldest shell:` line. Check 10 reports a plan with no unit that writes under `docs/`. Check 3 resolves ADR references in `plan/current/adr/` and `docs/adr/`. The implement phase dispatches by those batches. Before the concurrency plan, the plan skill's Test impact scan greps `ravintio-zero/tests/` and the repo's own test folders. It looks for tests that hold a skill count, a skill-text budget, a size cap, or a backlog entry id.

It also looks for tests that hold a reference file name, a runner allowlist entry, or a fixture-pinned line. The `New test file` cause lists the style tests. Other causes cover pack files, output order, hooks, paths, line windows, doc limits, and runner discovery.

It lists suites that find the repo root with `$ZERO_DIR/..` or `SCRIPT_DIR/../..`. It also lists each state file that keys data by path, such as `plan/state/prose-baseline.json`. A `History move` cause fires when a run moves or copies archived content into a live folder. It lists each suite that holds a `plan/_archive/` exclusion. The `Size cap` cause lists every test that measures the edited skill with each cap value and plans growth against the lowest cap. The `Reference file edit` cause names `test-0000151-req-011-orchestrator-references-split.sh`, which freezes every base line of the orchestrator skill and caps the boot template. A `Prose rewrite` cause greps `ravintio-zero/tests/` and its fixtures for each edited sentence and lists the matches in the execution plan.

A `Pack content` cause lists `test-0000042-req-010-pack-wording-allowlist.sh` and the other wording tests for a run that adds a content file under `ravintio-zero/`. The scan holds 25 lines at most. For each test it lists, the scan also greps `ravintio-zero/tests/regression/` for a file with the same name and lists the match. A run can add a file name, command, or flag to a `SKILL.md`. The `Skill-text budget` cause then lists each suite that loops over every skill and matches the term. One example is `test-0000151-req-008-quiet-test-output.sh`. A `Diff reader` cause fires when a unit reads a git diff or a file list.

It asks for a test world for each of add, rename, and delete, because git lists a rename apart from an add. A testing-standards rule bans a test that diffs the working tree against `HEAD` or another moving ref, and `test-0000550-req-002-no-head-diffs.sh` fails any suite that does. For a pack file edit, P0 lists `src/ravintio-zero/` and `ravintio-zero/` in `## Component Paths`. The execution plan lists each match in a `## Test impact` table. After that scan, the plan skill's Branch-point reread step runs `git fetch origin` and reads each file a unit edits from `origin/{base}`. The plan records the last commit that touched each file in a `## Branch-point reads` table.

It repeats the reread if the base moves before the plan gate (ADR-0306). The plan skill's Pass signal paths step applies when a requirement judges another component by its exit code. It lists each path to the pass signal, launcher failures included, and gives each path an acceptance criterion. The implement phase runs the suites that table names before the full suite. `ratchet-check` guards each step line, so a loop edit that removes or rewords one exits 2. Both programs cut an echoed line to 200 characters and append ` …[truncated]` if they cut it. A long line never floods the agent's context. Ship Step 3 runs `scripts/build-log-check.mjs` on the build log before Archive.

It names each phase with a blank `Start`, `End`, or `Wall clock`. It also names a phase with a `Wall clock` more than one minute from `End` minus `Start`. It names a missing block that has no `Skipped: P{n}` line. It also fails a `Total wall clock` that is blank or reads `not recorded`. The merge queue polls `gh pr checks --json` after its version push and merges only when every check passes. It stops with the check name when one fails. The validate-and-accept skill tells the agent to run `command -v {program}` and then search the common install folders before a report says a program is missing.

It also gives a claim that only documentation backs the outcome `unverified (docs only)`, which never counts as `verified`. The acceptance evidence lists the search commands and each unverified claim by name.

### Resume findings

`hooks/enforcement/auto-trigger-orchestrator.mjs` runs `scripts/resume-detect.mjs` with a 2 second timeout on the prompt where it injects the load instruction. The script prints one fixed line per signal for the 12 Resume Detection checks, in check order, and `no resume signals` when it finds none. It prints no repo text. An id that fails its pattern prints as `unreadable`. If the script is missing, exits non-zero, or passes the timeout, the hook injects `resume detection did not run` and the skill runs every check. A step session and an initiative session get the same findings, and each names its own skill.

A step session on a `feat/` or `hotfix/` branch with no `plan/current/build-log.md` and no `plan/_archive/{id}-*` folder also gets `unfinished step: no build log and no archive, start P0` and `step branch commits: {n}`. A session with an untracked P3 report and no `### P3:` heading in its build log also gets `untracked P3 report: no P3 block`. `skills/ravintio-orchestrator/references/orchestrator-resume-detection.md` holds the 12 checks in full, and the Resume Detection rule in the orchestrator `SKILL.md` points there.

The load instruction fires once per session. The hook writes the `session_id` to the ignored file `plan/.orchestrator-loaded` when it injects the instruction, and stays silent while the file holds the current id. Without a `session_id` it injects every time. The advisory banner of `check-orchestrator-presence.mjs` follows the same rule.

Migration findings come from the ledger `plan/state/migrations.md`, which sits outside the pack. Each row holds a migration id, a result (`done` or `not applicable`), and the pack version. A `done` row gives no finding. A `not applicable` row gives none at the same pack version, unless a `**Detect:**` line in the migration file shows its condition is now true. The migrator appends rows and edits nothing inside `ravintio-zero/`. Migration 0006 copies the pack's `_done/` records into the ledger. `test-0000560-req-001-ledger-rows-with-detect.sh` pins each row kind beside a true and a false Detect line.

Each backlog entry carries `priority` (`high`, `medium`, or `low`) and `theme` in its frontmatter. A missing field reads as `medium` and `unsorted`. `scripts/backlog-index.mjs` writes `plan/backlog/index.md`, grouped by theme and ordered by priority. With `--check` it exits 1 when two entry folders share an id, and prints one `check: duplicate backlog id` line for each. It also exits 1 when the committed index differs from a fresh run, and CI runs that check.

The generate mode and `--review` ignore a duplicate, because the merge queue builds the index before `id-collisions.mjs` renumbers (ADR-0350). With `--review` it lists entries older than `backlogReviewDays` in `product.yml` (default 5), counted from **Date filed**. Discovery Start Actions step 10 runs the review and offers entries in index order. Migration 0007 sets the defaults on existing entries.

`check-reply-prefix.mjs` checks `last_assistant_message` from the Stop payload. If the field is absent, it reads the last assistant message that follows the last user prompt and holds no `tool_use` block. It rereads the transcript up to 4 times. If it finds no final reply, it stays silent. It compares a leading `hh:mm` with the local clock, taking the shorter way round the day. A difference over 2 minutes is a miss, as is a missing prefix. `RAVINTIO_REPLY_CLOCK` and `RAVINTIO_REPLY_MARGIN_MIN` override the clock and the margin.

The hook still only warns (ADR-0305). It also warns on a final reply whose `Question:` status line holds no question mark. It logs a `question:` line for each one (ADR-0318). A status outside Starting, Resuming, Complete, Question, Blocked, Skipped, Ready, and Restart draws a Status check warning and a `status:` log line. The `PostToolUse` hook `clock-context.mjs` returns the local `hh:mm` after every tool call, so an agent reads a time and never estimates one (ADR-0319).

### Run modes

At the end of P0, the orchestrator asks how to run P1 to P4. It writes the answer, `gated` or `autonomous`, to `plan/.run-mode` and logs it. No other value is valid.

- **Gated.** The run stops for the human at the P1, P2, P3, and P4 gates. The P4 gate comes before the PR.
- **Autonomous.** The run stops at none of those gates. P3 writes its evidence to `plan/current/acceptance-evidence.md`. P4 copies it into the PR body and ends with `P4 Ship: Complete: PR #{n} ready for your review`.

On resume, a missing or unknown `plan/.run-mode` makes the orchestrator ask the question again and name the value it found.

**Run speed.** After the run mode, the orchestrator asks for a run speed and writes `standard` or `fast` to `plan/.run-speed`. A missing or unknown value counts as `standard`. An initiative step takes the initiative's `**Speed:**` field.

- **Standard.** Each phase applies its own parallelism rules.
- **Fast.** Each phase skill dispatches the units in its `### Fast batch` list, each batch in one message. The rules sit in `## Fast batches` of the dispatch standard. A subagent in a batch never runs `git stash`, `git checkout`, or `git reset`, because a stash takes the uncommitted work of every other subagent. Each unit commits with `git commit -m "{message}" -- {paths}` and never amends in a batch. The step session never runs `git stash`, `git checkout -- {path}`, `git reset`, or `git clean` while any subagent runs, and it tests a clean tree in a scratch clone. In an active initiative, a step stages by explicit path and leaves queued backlog entries untracked.

Phases run in order at either speed, and the gates and exception stops stay the same. Each build-log phase block records `End` and `Wall clock`, and the build report lists them with the agent count. Phases read every logged time from `date -u +%Y-%m-%dT%H:%M:%SZ` and close each block with a `Complete:` line. `scripts/build-log-check.mjs` fails a time more than 5 seconds later than the commit that adds it, and names both times. It fails a closed block with no `Complete:` or `Skipped:` line. It also fails three or more units that share one `RED:` or `GREEN:` time.

It fails a `RED:` timed before the `In progress:` line of its unit. It fails a `Complete: P{n}` line timed more than one minute before the first commit of that phase's artefacts. P4 uses `plan/changelog` as its artefact, because ship runs the check before the archive. The check looks for that first commit on the first-parent line, without merges. Each finding names the unit or phase and the line number. Ship Step 8 deletes `plan/.run-speed` with the other sentinels.

**Exception stops.** Both modes stop and print `{prefix} Blocked: {action needed}` in these cases:

- A requirement or check still fails after 5 attempts.
- P2 needs a schema change. In an initiative step, a change that matches a chart-approved additive row does not stop.
- The P3 security review finds an unmitigated critical or high issue.
- A push or `gh pr create` fails.
- A possible credential appears in a file that the run is to commit, or in the PR body.
- P1 or P2 adds a library or service that is not on the approved dependency list. The list is `design.md` "Approved dependencies" in a gated or autonomous run, and `initiative.md` "## Dependencies" in an initiative step.

Each stop adds a `Blocked:` line to the build log. A resumed run does not pass it until a `Resolved:` line follows.

No mode merges a PR or commits to `main`. The human merges every PR.

**Context size.** At each gate in a gated run, the orchestrator reports the context size. Past about 150,000 tokens, it recommends `/clear`.

**Ship order.** P4 creates no tag. Step 8 reads the run mode, then clears the pipeline sentinels in a commit. Step 9 checks the PR body with `scripts/check-attribution.mjs`, pushes the branch, and raises the PR. So the sentinels never reach `main`. Step 4 removes `plan/current/` with `git rm -r -q plan/current` after the copy. The Claude Code safety check refuses a plain recursive delete (ADR-0320). P2 writes docs before the full suite starts and changes no file while it runs. P2 and P3 finish docs and security edits first (ADR-0406).

**Orchestrator references.** The orchestrator `SKILL.md` is 9,000 bytes or fewer. It keeps the Hard Limits, the prefix table, a short Resume Detection rule, and the Pack Index. Fifteen files under `skills/ravintio-orchestrator/references/` hold the sections that apply at one moment of a run. They cover adoption modes, discovery coaching, discovery records, mid-pipeline changes, run speed, scope lock, and session commands. They also cover the skills catalogue, resume detection, P0 coaching, the fresh P0 start, the P0 gate, phase invocation, exception stops, and context hygiene.

**Skill line cap.** The skill files total at most 1720 lines, and a suite holds the total at 1600 lines or fewer so later steps have room. `skills/ravintio-ship/references/ship-steps.md` holds the changelog, build assessment, PR, main-PR, and initiative rules of ship. `skills/ravintio-implement/references/implement-docs.md` and `implement-dispatch.md` hold the documentation and dispatch rules of implement. A moved rule keeps its anchor, and the `rule_text` scan finds it in the references folder (ADR-0400).

Each moved section keeps its lines word for word. The initiative stage prefix block sits in `ravintio-zero/standards/roadmap-standards.md`. The Pack Index names one trigger for each file and one rule for template reads. A line-preservation test fails if a moved line is missing.

**Model tiers.** Every Agent call passes `model`, set to `sonnet` or `haiku`. The three TDD skills set `model: haiku`. A haiku unit that fails twice retries on sonnet. A table in the dispatch standards gives each implementation unit a class (`content`, `code`, `test`, `config`, or `docs`), a tier, and an effort level. The class and three signals set them. The table's tier replaces the skill's `model` for that dispatch, and the `Done:` line records `{class}, {tier}, {effort}`. A `content` unit that applies agreed text or changes one file runs inline. It writes a `RED:` marker before a `GREEN:` marker, and `build-log-check.mjs` checks the pair (ADR-0285). A `docs` unit has no executable check.

It still logs both markers with its class, and check 7 requires them (ADR-0353). Check 7 reads `inline` and `docs` in any of the first three `Done:` fields. It flags a value outside its own field. `build-log-check.mjs --unit {unit}` runs check 7 for one unit (ADR-0387). The implement skill runs that command after each `Done:` line. `build-log-mark.mjs Done` refuses an inline or docs unit with no earlier `RED:` and `GREEN:` line (ADR-0366). A WebFetch of a full reference page goes through a sonnet or haiku subagent that returns an extract. A unit report holds four fields: the RED line, the GREEN line, the commit hash, and any deviation.

The orchestrator rejects a report that lacks one and resumes the unit once (ADR-0346).

### Release sizing

Discovery sizes each release against a budget. The optional `releaseSize` field in `product.yml` sets it to `small`, `medium`, or `large`, and the default is `medium`. Discovery gives each candidate requirement a size class from the files it touches, then recommends a fill up to the budget.

**Ids.** Backlog, feature, and initiative ids come from the counter file `plan/backlog/.next-id`. `scripts/reserve-id.mjs [qty]` takes an exclusive lock beside the file, reads the next free id, and writes the id plus `qty`. It then prints the block, one id per line. A held lock, a malformed or symlinked counter, or a bad quantity exits 1 and leaves the file unchanged. `--init` creates a missing counter from the highest id in the plan folders, once. `--commit` then commits the counter file alone with `git commit -- {counter}`, so a session on another branch sees the reservation. A failed commit exits 1 and keeps the raised counter value. `--commit` refuses on a branch that starts with `initiative/`, exits 1, and changes nothing.

**Unique ids in a run.** `reserve-id.mjs` reads the same counter in each other worktree of the repo. It starts the block above the highest value (ADR-0402). It reads only a regular file of at most 64 bytes that holds a number, and it warns about any other file. Before it reads `origin`, it requires a `remote.origin.url` value and passes `--upload-pack=git-upload-pack`. `scripts/backlog-slug-check.mjs --target {dir} --slug {slug}` exits 1 and names the folder when an open entry holds the slug. It reads the target, the other worktrees, and the initiative branch tip. The `ravintio-file-backlog` skill runs it before it reserves an id. `scripts/initiative-branch.mjs` holds the branch read that three scripts share.

No counter commit lands directly on an initiative branch. In an active initiative, the script also reads the same counter on the initiative branch on `origin`, and starts at the higher value. The read writes no ref and no `FETCH_HEAD`. If the script can't read `origin`, it warns and uses the local counter. Two unmerged steps can still reserve the same id, and the merge queue renumbers one copy. A copied entry reserves a local id and names its source id. If two branches reserve the same ids, git shows a conflict on `.next-id`. Keep the higher value and renumber the entries on the branch that merges second.

**ADR home.** Every ADR is a file at `docs/adr/{NNNN}-{slug}.md` with a repo-wide four-digit number. The counter is `docs/adr/.next-id`, and the plan skill reserves from it with `reserve-id.mjs --file`. An ADR names its component in its front matter. Plan writes it with status `proposed`, and ship sets `accepted` and adds a row to `docs/decisions-index.md`. The archive links to `docs/adr/` and holds no copy. Migration 0009 runs `migrations/migrate-adr-home.mjs` through `.sh` and `.ps1` wrappers. It restores the ADRs of the earliest features from git history and numbers all ADRs in feature order. It then rewrites references with `docs/adr/.migration-map.json` and rebuilds the index. A second run alters nothing.

**Human-only settings.** A chart names a setting as a `Human setting:` row in `## Decisions`. Before P2, the plan skill runs `scripts/human-settings-check.mjs`. It reads each row with `gh api -X GET` against an endpoint allowlist, and prints a `Blocked:` line on a mismatch. It never writes a setting.

**Light discovery and audits.** A fix or small change can take the light P0 track. The orchestrator offers it, and `discovery.md` records `Track: light` or `Track: full`. A light run still writes `discovery.md`, `design.md`, and the build log, and it switches to the full track and logs `Track switched: light to full` if the change grows. Coaching records group into one commit per topic, while a requirement, an ADR, and `design.md` commit at once. P0 coaching checks that a criterion's tested content exists and asks whether a major bump is pre-approved for an advisory fix. The plan skill re-runs the dependency audit before the plan gate and logs `Audit: re-run at P1 ({result})`.

### Install lifecycle

`setup.sh` and `setup.ps1` carry three lifecycle flags. `--doctor` checks the install and exits 1 on a problem. Its skill comparison skips setup's instruction block. `--update {source}` copies the pack from a local folder, commits it, and reruns setup with the flags in `plan/state/{tool}.md`. `--uninstall` reverses the setup changes, keeps the developer's own entries and every `plan/` record, and refuses while `plan/.orchestrator-active` or `plan/.initiative-runner.lock` exists. Both shells run all three through `scripts/install-lifecycle.mjs`.

Setup copies only committed files in `ravintio-zero/` and `ravintio-overrides/`, and fails outside a git repository. For an uncommitted fresh pack, it prints the commands that commit it. Strict mode stays on across re-runs and goes off only with `--no-strict-orchestrator`. `scripts/pack-facts.mjs` writes `ravintio-zero/pack-facts.json`, the single list of flags, hooks, skills, and phases, and CI fails when the file is stale.

**Park.** When the human says "park", the orchestrator shelves the feature on its branch. It writes `plan/current/park.md`, pushes the branch, and raises a `chore/park-{feature-id}` PR. That PR files a backlog entry with status `parked`. The working tree then returns to `main`. The git and `gh` steps live in the orchestrator's `scripts/park.mjs`. If a local add or commit fails on the chore branch, park unstages and deletes the entry, then returns to the feature branch. Park refuses an `--entry` that is the target path, so that cleanup never deletes the only copy.

Park also refuses any symlink in the entry path. It checks each part with `lstat` and the real path against the real `plan/backlog/`, before it creates, writes, or removes anything. At a later discovery, backlog pickup offers resume or discard for a parked entry. Park and pickup never merge a PR, never commit to `main`, and never force-push.

### CI concurrency

The repo workflow `.github/workflows/ravintio.yml` holds a top-level `concurrency` block (ADR-0349). A newer push to a pull request cancels the older run of that pull request. A push run keys on its commit, so no newer push cancels it. A `closed` event has a group of its own. Every push still runs every suite.

### Workflow governance

The pipeline measures its own workflow as well as the product. Phase skills write four fixed marker lines to the build log: `Rework:`, `Blocked:`, `Requirement change:`, and `Gate revised:`. Ship adds a fifth, `CI duration:`, when the CI wait ends, read with `gh run view`. At ship, `scripts/workflow-metrics.mjs` counts them in the archived build log and loop-state files. It reports the longest CI run against the 420-second target. It compares each count against a threshold in `standards/workflow-governance-standards.md` (ADR-0308). It also reports units and rework by class and tier from the `Done:` lines, and never blocks on that report.

Ship adds the resulting `## Workflow governance` section to `build-report.md` and the PR description. A breach shows in both places and never stops ship. If the script fails, ship writes `Workflow governance: not measured` with the reason.

### Skill evaluation

A maintainer scores a skill change with `scripts/eval-run.mjs`. The runner clones the repo once for each fixed brief in `scripts/eval-briefs/` and runs `claude -p` in the clone. Before the run, it removes the inherited run state and the `origin` remote. It installs the pack in the clone and checks the skill under test. It also writes sandbox and permission settings in the clone (ADR-0384). It passes listed variables only, and it stops each brief's process group (ADR-0414). It scores only the run folder that the brief created. The score uses the output of `workflow-metrics.mjs`.

The score is 100 minus 20 for each breach, with a floor of 0. A failed run scores 0. The suite runs locally on request, on the maintainer's Claude account. It exits 2 without `--yes`, or when the environment sets `CI` or `GITHUB_ACTIONS`. No workflow job runs it. `standards/skill-evaluation-standards.md` documents the options and the score (ADR-0374).

The runner also writes `results.json` in its output folder. It holds one row per brief.

`scripts/eval-compare.mjs` reads two of those folders and prints each rubric item for both side by side. It needs no server. With `--langfuse`, the runner also sends one trace per brief to a Langfuse v4 server on the maintainer's machine. The reporter in `scripts/eval-langfuse/` holds the Langfuse JavaScript SDK and OpenTelemetry packages. It sends traces over OpenTelemetry and scores over the score API. The runner reads the keys from the environment and redacts them in errors. If Langfuse rejects an upload or the upload fails, the runner exits 1 (ADR-0377). The [local install guide](langfuse-local-install.md) shows how to start Langfuse with Docker Compose.

### Initiatives

An initiative is a chain of feature steps that the human approves once. The standard `ravintio-zero/standards/roadmap-standards.md` holds the detail, and the orchestrator and ship skills point to it. Five stage prefixes sit beside the five phases: `I-A Chart:`, `I-B Activate:`, `I-C Run:`, `I-D Advance:`, and `I-E Delivery:`. They are stage letters, not phase numbers. The pipeline keeps exactly five phases.

- **Storage.** A draft lives in `plan/roadmap/{id}-{slug}/initiative.md` on any branch. The one active initiative lives in `plan/current-initiative/initiative.md` on the branch `initiative/{id}-{slug}`. Initiative ids share the backlog sequence.
- **Chart and activate.** I-A Chart runs on `main`, checks that each entry is clear enough to draft from, and collects the approved dependency list. It ends with the human's single approval. That approval covers each step's predicted schema change, listed in the initiative's `## Schema changes` table. I-B Activate cuts the initiative branch, writes the active initiative, and offers the driver. One initiative is active per working tree. Chart also runs a guard check on each entry.

  If an entry widens `merge-guard`, `gate-write`, `ratchet-check`, or another fail-closed hook, chart names the guard and asks for a separate approval. Chart lists each confirmation that a step's skills ask for. It records the exact command as a `Confirmation:` row in `## Decisions`, or plans a human stop. The `## P1 skips` table says whether each step may skip P1. A step with no `yes` row stops with `I-C Run: Blocked:` if it would skip P1.
- **Run.** Each step runs P0 to P4 in `autonomous` mode on a feature branch cut from the initiative branch. Up to `**Concurrency:**` steps run at once, each in its own worktree. The chart `Lane` and `After` columns say which steps may overlap. P0 builds the brief from the step's backlog entries and self-confirms the design and scope lock, marked `[source: draft-accepted (roadmap)]`.
- **Watch.** The driver starts each step with `--output-format stream-json --verbose`, so the step log holds one JSON event per line. `scripts/initiative-watch.mjs` reads the appended bytes of the current step log every 10 seconds. It prints one `I-C Run: activity:` line per tool call, subagent start, and assistant text, each at 200 characters or fewer, and never prints tool results. With no `plan/current/build-log.md` it prints `waiting for the build log` and skips the stale check, and it names the running step from the newest step log. A step with no build log of its own prints `step {n}: no build log yet` and no phase.

  With no current build log, the watcher reads only an archived log of that step's feature id. This holds for the serial path and for each concurrent step. The watcher counts how often it has seen each event line text. It therefore prints an added event line wherever a step writes it (ADR-0382). The watcher reports a stale log once per stale state, reports a branch switch in one line, and reads the lock state on each heartbeat. The initiative skill does not relay activity lines. It relays watcher lines only at phase events, blocks, and stops, and it reads step test output only after a stop.

  The watcher reads the chart `Status` column, so a merged step never shows as ready or running. It prints `I-C Run: event: step {n} ready PR #{k}` once for each `ready` file that appears. It prints a queue stop line from a step log once. It prints `I-C Run: stop: step {n}: {line}` once for each stop record that appears. Each heartbeat quotes the last event line of the build log, not a template row of the summary table. It adds `suite running {name}, {age}` while a process runs under the step's clean-clone folder, and the stale check stays quiet then. When the lock disappears it prints `I-C Run: event: driver exited` (ADR-0314).

  `scripts/initiative-status.mjs` prints the same state on demand: driver state, step counts, ready PRs, running steps, and live stops. It prints `stopped step {n}` for a running step with an open stop. It counts the stopped steps. It also lists a stop that the driver holds in its record file. It drops a stop for a merged step. It also warns about each folder under `plan/backlog/` that holds files but no tracked file. If the folder's id is at or below `.next-id` on the initiative branch, the line says so. `scripts/backlog-uncommitted.mjs` holds that check. If you run it with `--apply`, it gives each clashing entry an unused id above that counter. It rewrites old ids in uncommitted entries only (ADR-0385).
- **Advance.** At P4, the agent raises the step PR against the initiative branch and waits for green CI. P4 sets no version and never edits the chart. Under the concurrent driver the step writes its PR number to its control folder and ends. Otherwise it runs the merge queue itself. The queue sets the version, squash-merges the PR, and tags the squash commit. Outside an initiative, the CI `release-tag` job tags the merge commit after the human merges.

  The step archives its run only after that CI wait, in a closing push that also clears the sentinels, so a failing check stays fixable. It then waits for the checks on the closing push and writes `ready` only when every check passed (ADR-0298). The step writes `ready` last and reads it back, and `initiative-ready.mjs` prints the `Ready:` line only after that read-back.
- **Delivery.** I-E Delivery archives the initiative and raises one PR to `main` that asks for a merge commit. The human merges it. The coordinator then runs `scripts/initiative-cleanup.mjs`. It refuses while a driver holds the runner lock. It moves the driver logs and control folders to `.git/ravintio-archive/{id}-{slug}/`. It removes step worktrees, but keeps one with uncommitted files or unpushed commits and prints `Kept:`. It names each queue item it leaves. It runs `scripts/initiative-retro-check.mjs`, which reads the delivered chart and lists each step with no retrospective record. A gap never blocks delivery.
- **History checks.** `scripts/check-initiative-history.mjs` lists the first-parent commits of an initiative branch and compares them with the `## Steps` table of the chart. It expects one commit per step, titled `{feature-id}: {Title} (#{n})` from the `Title` column, then at most one `{initiative-id}: Initiative admin (#{n})` commit. It reads the chart from `--chart`, from `plan/current-initiative/`, or from the archived chart named by the id in `--head`. It fails on any other commit. I-E Delivery runs it before the PR, lists each failing commit in the PR body, and stops.

  The title and the first body line ask for a merge commit. CI runs it as the `initiative-history` job on a PR from `initiative/*` to `main`, and CI runs the suite on each push to `initiative/**`. The `main-merge-check` job runs `scripts/check-main-merge.mjs` on each push to `main` and fails when an initiative PR landed as a one-parent commit. Both scripts read git only and keep no state. `docs/main-ruleset.md` in the pack names the ruleset that allows only the merge commit method on `main`, which the human applies.
- **Coordinator PRs.** Nothing commits directly on an initiative branch. Activation, queued backlog entries, scope edits, and the I-E Delivery archive and retrospective each arrive as a titled PR (`{id}-{slug}: {summary} (#{n})`). The coordinator raises it only while the driver is not running, runs the full suite first, and squash-merges it with `--delete-branch` after green CI. Admin that aligns with a step does not get its own PR. While the driver runs, the coordinator queues it as a folder in `plan/.initiative-queue/`, and its `item.md` names the step and the destination path.

  The step commits the item on its feature branch before P4 raises the PR, and reserves the id for a queued backlog entry itself. Admin that fits no step lands through a `chore/` PR. `merge-guard` does not change. It checks only the PR base. Ship sets the changelog `**PR:**` field and pushes it before the squash.
- **Reshape at delivery.** `scripts/reshape-initiative.mjs` rebuilds an initiative branch on a second branch `{branch}-reshaped`. That branch holds one titled commit per step, then one chore commit whose tree equals the old head. It finds each step commit through its `v{Version}` tag and replays the steps in merge order, which is ascending `Version`. It replays with `git merge-tree --write-tree` and `git commit-tree` so no working tree changes, and folds in the admin commits that `--assign` names. On a conflict it also tries folding each earlier admin commit into the next step.

  It keeps a fold only if the replay is clean and the final tree equals the old head, and it prints each fold. With `--tags` and `--push` it moves each step tag by deleting the old tag and pushing a replacement. After its `wrote` lines it prints the step table in replay order. The columns are `Step`, `Title`, `Version`, and `Tag`. A conflict that no fold clears exits 1. Nothing force-pushes.
- **Suite marker.** Both test runners write the git-ignored marker `plan/.suite-running` with their pid before the first tree snapshot and remove it on exit. The strict-mode hook `check-orchestrator-presence.mjs` stays quiet for a step session while the marker names a live process. An ack prompt then cannot change `plan/.orchestrator-ack` mid-run. The tree check never exempts that file (ADR-0344).
- **Strict banner cause.** The strict banner of `check-orchestrator-presence.mjs` adds two fixed sentences. One names the cause: no session id, no ack file, or an ack file that holds another value. The other says the ack write can change a tracked file. A saved suite run stays reusable only if the write comes first. The banner never prints ack file content, and the hook adds no condition that silences it beyond the suite marker (ADR-0403).
- **Sentinel write.** The P0 start action for the sentinel says to write `plan/.orchestrator-active` in a call of its own, before any `plan/` artifact. The `gate-write` hook checks the sentinel before a command runs, so it blocks a command that also writes an artifact. `test-0000631-req-001-sentinel-own-call.sh` checks the sub-bullet (ADR-0357). Two more sub-bullets cover the design and the paths. One says to write `design.md` in a call of its own before any write outside `plan/` and `docs/`.

  The other says to write each path from the repo root. The hook resolves a bare name after `cd` against the call's folder and reads it as a path outside the design. `test-0000632-req-001-design-first-root-paths.sh` checks them (ADR-0359). The hook resolves a target after a `cd` in the same command. A design entry such as `product.yml` names a root file.
- **Pin update marker.** A step that edits pinned text logs `Pin update: {suite file}: {reason} ({ISO-8601 timestamp})` and writes no postmortem. Check 8 of `build-log-check.mjs` passes the line when `execution-plan.md` beside the log names the suite file. If the plan does not name it, the check reports a finding that names the suite. Every `Rework:` line still needs a postmortem. `test-0000629-req-001-pin-update-marker.sh` covers both cases (ADR-0361).
- **Suite wait.** The P0 start actions and the validate skill tell a session to wait on an end marker or a process id. They ban `pgrep -f`, because the pattern also matches the shell that runs the wait loop. `test-0000557-req-001-safe-suite-wait.sh` fails any skill or standard line that holds `pgrep -f` without `Never`.
- **Console.** `scripts/console.mjs` starts an optional local web console. It listens on `127.0.0.1` only and prints a URL with a random token. Every request needs the token, and every POST needs a same-origin `Origin` header. The page shows the driver, steps, the log tail, events, the queue, PR CI states, and disk health. Its controls run `initiative-pause.mjs`, `initiative-run.mjs`, and `initiative-queue.mjs`. It has no control to merge, resume, prompt, or edit the tree, and `--read-only` turns every control off. `initiative-status.mjs` exports the status reader, so the page and the script share one source. Setup never installs or starts the console (ADR-0373).
- **Merge queue.** `scripts/merge-queue.mjs` merges one ready step PR at a time. It checks the PR title against the chart row. It merges the initiative branch into the PR branch with the subject `{id}: Merge the initiative branch` and waits for CI. It applies the row's `Bump` and writes the version to every file in `ravintio-zero/version-files.txt` through `scripts/version-files.mjs`. A list line that starts with `? ` is optional, and the scripts skip it when the file is absent. The pack repo lists its source copy `src/ravintio-zero/component.yml` that way. The queue checks that the files agree, records the version and a `## Merges` row in the chart, squash-merges, and tags the merge commit.

  After each push it waits until GitHub shows the pushed head, then for CI on that head. Before the squash it waits until GitHub reports the PR mergeable, and it retries a "not mergeable" refusal once. While `gh pr checks` lists no check, the CI wait reads `mergeable`. It stops on `CONFLICTING`, because GitHub starts no workflow for a conflicting PR. `scripts/pipeline-wait.mjs` also exits 2 on a conflicting PR, and the step then merges the initiative branch and pushes again. It also stops if no check appears within `MQ_NOCHECKS_MS`. A step reads `mergeable` before its own CI poll and merges the initiative branch if the PR conflicts (ADR-0311).

  After every listed check passes, the queue runs `scripts/pipeline-wait.mjs` for the head. It stops on any exit but 0, so a partial check list cannot pass (ADR-0401). The driver does the same before it queues a green archived PR, and waits at most 60 seconds. Suites replace the script with `MQ_PIPELINE_WAIT_BIN` or `RAVINTIO_PIPELINE_WAIT_BIN`.

  Before the closing push, the step fetches the initiative branch and merges it if it has moved. Another step's merge then leaves no stale index in that push.

  After that manual merge, the step runs `scripts/id-collisions.mjs` on the merge commit and then `scripts/backlog-index.mjs`. It commits the results before the push, or the `Check the backlog index` step of `validate-branch` fails. After each check watch, the step runs `scripts/pipeline-wait.mjs`. The script waits until the newest run of each workflow on the head finishes with no failure. If the repo holds the pipeline workflow, that workflow must have a run (ADR-0392). A queue item with a `**Chart title:**` line renames a step. `scripts/initiative-queue.mjs check` blocks the step until the chart row holds that title. `MQ_POLL_MS` and `MQ_TIMEOUT_MS` set the poll interval and limit. Versions then follow merge order. I-D Advance runs its `title` command before the squash.

  The concurrent driver runs `run` for each ready step in a queue worktree, one PR at a time in ready order. A step outside that driver runs it itself. The queue also sets `**Position:**` to the lowest step that has not merged. An earlier failed run may leave a set-version commit on the PR branch. If the base version has moved, a rerun reverts that commit in one more commit. It does this before the base merge, so the merge has no conflict on the version rows. If the base merge conflicts only on shared files, `scripts/shared-files.mjs` resolves them. Counter files take the higher number. The queue rebuilds the backlog index.

  Five living docs keep the step's `Last updated:` line and the rows that either side added. Two are the decisions index and the architecture overview. Two more are the component registry and the dependency graph. The fifth is each component doc at `src/{id}/docs/{name}.md`. A conflict on `plan/.feature-id` keeps the PR branch's choice, deleted or held, and ship Step 8 deletes the file (ADR-0345). `scripts/shared-doc-resolver.mjs` can also keep the lines that both sides added to a doc on the list `SHARED_DOCS`. The list holds `docs/how-zero-works.md` and both `component.yml` copies, and the human approves each file before it joins (ADR-0397). Any other conflict stops the queue.

  After the base merge, `scripts/id-collisions.mjs` finds an ADR or a backlog entry that the PR added under an id the base also holds. It gives the PR's file the next free id and fixes the references in files the PR wrote. It raises the counter and rebuilds the backlog index. The queue commits the change and prints a `renumbered:` line (ADR-0312). After every base merge, clean or resolved, `regenerateSharedFiles` rebuilds the backlog index and raises each counter to the higher value of the two merge parents. If a file changes, the queue commits it with the subject `{id}: Regenerate shared files` before the push, after any renumber (ADR-0313). `scripts/coordinator-merge.mjs --base {ref}` merges the initiative branch into a coordinator branch.

  `id-collisions.mjs` rewrites Markdown files only and reads every path as a literal. It requires `--ours` to be `HEAD` or an ancestor of `HEAD`. Before `backlog-uncommitted.mjs --apply` writes a file, it reads the file again and stops if the text differs from the plan. Its preview lists each file to rewrite with its match count.

  It resolves allowlisted conflicts, regenerates the shared files, aborts on any other conflict, and never pushes (ADR-0315). `scripts/coordinator-pr-check.mjs --base {branch}` names open `feat/` PRs that change the same files as a coordinator PR (ADR-0302). `scripts/initiative-queue.mjs drain --step {n}` removes the queue items of a merged step. `scripts/bulk-edit.mjs {spec.json}` applies literal edits from a JSON spec file. The roadmap standards tell the coordinator to write such scripts with the Write tool and run them with bash (ADR-0317). `run` refuses a head or base name from `gh pr view` that starts with a dash, before any `git` call uses it. Tests cover the rerun path and the post-set version check.

  A test fails when the list omits a tracked file that carries the product version, or names a required file that does not exist. A run writes the chart and the version files, then commits them. If it fails before the commit lands, the queue restores those paths to HEAD in the index and the working tree. It prints a `restored:` line and touches no other path. The next run then starts on a clean tree (ADR-0347). Every run ends with HEAD detached in the queue worktree. A restart can then check out the step branch (ADR-0299, ADR-0301, ADR-0311).
- **Approval route.** The coordinator delivers a human approval to a stopped step as one commit on the step's `feat/` branch in its worktree, before the restart. The commit holds the proposal status change and the `Resolved:` line (ADR-0368).
- **Decisions rows.** `scripts/decision-rows.mjs list --step {n}` lists the chart's `## Decisions` rows that name a step, with ranges such as `25-41` expanded. P0 runs it and logs one `Decision applied (initiative chart)` or `Decision not applicable (initiative chart)` line for each row. Check 9 of `scripts/build-log-check.mjs` finds the step from the log's Feature ID. It fails a log that has neither line for an applicable row (ADR-0316).
- **CI scans and branch cleanup.** `.github/workflows/codeql.yml` runs CodeQL for JavaScript and GitHub Actions on pull requests into `main` and `initiative/**`. Default setup scans only the default branch, which is why this workflow runs on those pull requests. A human turns default setup off. The `cleanup-branch` job in `ravintio.yml` runs when a PR into `main` or `initiative/**` closes as merged. It holds `contents: write` on that job only, skips a fork head, and refuses `main` and `master`.

  It also checks the ref name and exits 0 when the branch is gone. Every other pull request job skips the `closed` event. A comment `# ravintio:job-guard-exempt` above a job key tells `test-0000169-req-006` to skip the pull request guard check for that job. The plan skill's test impact scan names workflow edits, and the P3 security checklist names incomplete escaping.
- **PRs into main.** Only `initiative/*`, `chore/*`, and `hotfix/*` branches may target `main`. Before the agent asks for a merge, a `chore/*` or `hotfix/*` branch holds one commit on top of `origin/main`. For either branch with more than one commit, the agent builds one squashed commit on a fresh branch. It raises a replacement PR and never force-pushes. `scripts/check-pr-into-main.mjs` runs in the CI job `squash-before-main` and fails a PR that breaks the rule. It ignores `initiative/*`.
- **Driver.** `ravintio-zero/scripts/initiative-run.mjs` runs each step as its own `claude -p` session. A lock file at `plan/.initiative-runner.lock` stops a second driver. A lock does not stop one if it holds only the pid of an exited process. The driver prints the pid and takes the lock (ADR-0324). While a session runs, `scripts/step-stops.mjs` reads the step build log. It records an open `Blocked:` or `Question:` line in `plan/.initiative-logs/step-{n}.stop.json`. The stop stays live until a later `Resolved:` line, also after a driver restart. A session may add a `Resolved:` line as its last build log line. The resume after it does not count if a stop record held a stop at the start of that session (ADR-0389, ADR-0395).

  A record binds to the build log it came from, and the driver reads at most 2 MB of a log. A failed save of the record prints a warning and keeps the stop in memory. If a session ends with no build log, the driver reads the last line of the session result. It records a `Question:` or `Blocked:` line there. The chart's optional `**Suite concurrency:**` field, default 2, sets the clean-clone suite runs at once. The driver passes it as `RAVINTIO_SUITE_SLOTS`, and `scripts/clean-clone-test.mjs` waits for a free slot file under `plan/.initiative-logs/suite-slots/` (ADR-0396). Before the queue removes a step worktree, the driver lists the untracked files under `plan/backlog/`.

  If it finds any, or git cannot list them, it keeps the worktree and stops the queue for that step (ADR-0325). The driver gives each step session a private temp folder at `{worktree}/.t` and sets `TMPDIR`, `GIT_CEILING_DIRECTORIES`, and `RAVINTIO_STEP_TMP` to it. The Claude Code Bash tool replaces `TMPDIR` but keeps `RAVINTIO_STEP_TMP`. `run-tests.sh` makes its run folder under that variable. It sets `GIT_CEILING_DIRECTORIES` to the run folder. A suite workspace helper stops the suite when `mktemp` returns nothing. The driver passes no sandbox settings unless `RAVINTIO_STEP_SANDBOX=1`. With that value it passes `--settings` that `scripts/step-sandbox-settings.mjs` builds. The settings allow `github.com` and the SSH agent socket. They also allow writes to the worktree, its git folder, the control folder, and `.t`.

  A sandboxed prompt tells the session to stop with `Blocked:` and the path when a write fails. `scripts/step-sandbox-probe.mjs` runs a real session with the same settings and reports push, `mktemp`, and blocked-write results (ADR-0352). After a merge it removes the step worktree, which removes the folder, and runs `git worktree prune`. It deletes nothing outside the repo (ADR-0352). On a restart, the driver brings the step worktree up to the initiative tip. It fast-forwards a worktree with no commit of its own. For a worktree with commits of its own, it runs `scripts/coordinator-merge.mjs` and then `scripts/id-collisions.mjs`. A conflict outside the shared files stops the driver with a `Blocked:` line.

  Five suites and the git-isolation helper exit on `TERM`, `INT`, and `HUP`. Their `EXIT` traps then remove their temp folders. With `**Concurrency:**` in the chart, the driver runs a scheduler, and without it the serial path. When more steps are ready than slots are free, `readySteps` in `initiative-chart.mjs` lists them longest chain first. Chart order breaks ties. The chain of a step is the run of unmerged steps behind it through `After` lists or its lane (ADR-0322). The scheduler starts each ready step in a worktree at `plan/.initiative-worktrees/step-{n}` and copies the setup output into it. Each step gets a control folder at `plan/.initiative-control/step-{n}/`. The step sees `RAVINTIO_INITIATIVE_QUEUE=1`, `RAVINTIO_INITIATIVE_ROOT`, and `RAVINTIO_INITIATIVE_CONTROL`. It writes its PR number to the `ready` file there.

  The command is `scripts/initiative-ready.mjs --pr {n}`. If the file is empty or invalid, the driver asks `gh` for the open PR of the step branch. It rewrites the file when exactly one PR matches (ADR-0305). A step may end with no `ready` file. The driver then queues it with no resume if its one open PR targets the initiative branch. Every check must pass, and the PR must hold no `plan/current/` file (ADR-0362). A restarted step with no commit of its own first moves onto the initiative ref with a fast-forward. A stop ends further starts, lets running steps reach ready, and prints `I-C Run: Step {n}: {state}` for every step. `scripts/initiative-chart.mjs` parses the `## Steps` table by header name.

  The driver stops on a `Blocked:` or `Question:` line, a stalled `position`, or a failed `claude` call, and a restart resumes the same step. It reads a block from the build log, from the archived log, and from the `result` text of the session's last `result` event. The line may carry an `hh:mm` time and a short prefix, as in `13:41 I-D Advance: Blocked:`. It passes `--model` (default `sonnet`) and an optional `--max-turns` to each child. A capped step that exits non-zero stops with `I-C Run: Blocked:`. Each step writes `plan/.initiative-logs/step-{position}.log`. If that log exists when the step starts, the driver renames it to `step-{position}.attempt-{k}.log` first. A stop line names the kept attempts after `Earlier:`.

  The driver appends `work.kind`, `ravintio.initiative`, and `ravintio.step` labels to the child's `OTEL_RESOURCE_ATTRIBUTES`. The label encoder is `scripts/initiative-labels.mjs`. If a step exits 0 with no `Blocked:` line and an unchanged position, the driver resumes its session with `claude -p --resume {session}`. It does so at most twice, then prints `I-C Run: Blocked:`. After a merged step, the driver compares the initiative branch ref before and after the step. If the step edited `initiative-run.mjs`, `initiative-watch.mjs`, or the initiative skill, the driver prints `I-D Advance: Restart:` with the edited files, releases the lock, and exits 1. The initiative skill then starts another driver and watcher without asking. In the concurrent driver, a Restart-only hit hands over instead.

  The driver fast-forwards the root and starts a successor with `--handoff {pid}`. It writes the successor pid into the lock and prints `A new driver took over new starts.` The old driver then starts no step and runs no queue. It supervises its own sessions and exits 0 when they end. The successor adopts each step whose `running` file holds the old pid. It queues a step when its `ready` file appears. It stops further starts on a `stopped` file, which the old driver writes for a blocked step. A Setup hit, a failed spawn, and a failed fast-forward keep the stop (ADR-0323).

  If the step edited a file under `ravintio-zero/skills/`, `ravintio-zero/hooks/`, `ravintio-zero/setup.sh`, or `ravintio-zero/setup/`, the installed copies in `.claude/` are stale. The driver then prints `I-D Advance: Setup:`, or one `I-D Advance: Restart: Setup:` line when the step also edited a restart file, releases the lock, and exits 1. The initiative skill reruns the setup command that a `Confirmation:` row approves, checks that every hook runs, and starts another driver. A repo instruction that the human asks for mid-run goes into the scope of the current or next pending step in `initiative.md`. The initiative session never writes the override itself, so `gate-write` stays as it is. A pause request, written by `scripts/initiative-pause.mjs request` to `plan/.initiative-control/pause`, stops further starts and the merge queue.

  The driver stops each running session at its next `Complete: P{n}` build log line, then runs `initiative-pause.mjs write`. That command writes `plan/current/pause.md` in each stopped step worktree and `plan/current-initiative/pause.md` in the root. The driver prints `I-C Run: Paused:`, releases the lock, and exits 0. Resume detection reports `initiative pause record present`. The next driver reads and removes the initiative record and the request. It restarts each step in its worktree, where the orchestrator restores the step record. A step session never moves, renames, or deletes the driver files `plan/.initiative-logs/`, `plan/.initiative-runner.lock`, or `plan/.initiative-queue/`. The phase guard in the test suite skips `plan/.initiative-logs/`. The start and continue prompts of a step name the queue items whose `**Step:**` line names it.

  The driver takes the names from `scripts/initiative-queue.mjs`, prints only folder names that match `^[A-Za-z0-9._-]{1,80}$`, and never prints item content. Ship runs `initiative-queue.mjs check`, which fails when a named item has no committed destination and no `Queue item {name}: {reason}` line in the build log (ADR-0307). After a queue failure the driver still queues every other ready step, one attempt for each (ADR-0309). The failed step keeps its `ready` file and reads `stopped`. The next driver queues it again. The driver prints the `I-D Advance: Blocked: queue stopped on step {n}` line and its reason at the failure, and appends it to the step log (ADR-0314). After the approved setup command exits 0, the driver runs `scripts/hook-check.mjs` from the installed pack.

  A failure prints `I-D Advance: Blocked: hook check failed after setup:` and stops the driver (ADR-0339).
- **Merge guard.** The `merge-guard` hook blocks any `gh pr merge` unless the command uses `--squash` and the PR base starts with `initiative/`. It reads the base with `gh pr view` and blocks when it cannot read one. Merging into `main` stays human-only. A command that names a merge in text, such as a heredoc line, also blocks. The message says so and tells the agent to write files with the Write tool.

  The ship skill gives the merge as one plain line, `gh pr merge --squash --delete-branch {n}`. `{n}` is the literal PR number, and the line takes no command substitution, variables, or pipes, so the guard can confirm the squash. A step session under the concurrent driver runs with `RAVINTIO_INITIATIVE_QUEUE=1`. There the guard blocks every merge command before it parses, because only the merge queue merges a step PR (ADR-0301).

The implement phase dispatches a TDD trio per requirement: ravintio-test-writer, ravintio-implementer, and ravintio-refactor. After GREEN and refactor, an improvement loop of up to 2 cycles per requirement runs a fresh-context reviewer and applies its finding through ravintio-refactor. Each cycle writes an `Improve:` marker to the build log. Eight support skills complete the set of sixteen: ravintio-initiative, ravintio-loop-runner, ravintio-optimise-agent, ravintio-migrator, ravintio-refresh-setup, ravintio-file-backlog, ravintio-postmortem, and ravintio-retrospective. After a `Resolved:` line or a `Rework:` line, the orchestrator runs ravintio-postmortem, which writes a blameless record to `plan/postmortems/`. Each record holds one corrective, one preventive, and one detective row, and `scripts/postmortem-check.mjs` checks them. A row reads `none, because {reason}` when a type has no action.

Ship Step 3 fails a `Resolved:` line or a reworked requirement with no `Postmortem:` line. It also runs the record check on each named record. Ship runs ravintio-retrospective after the build report, and I-E Delivery runs it before the initiative PR. Both write to `plan/retrospectives/`, which P0 discovery and I-A Chart read. In the human's session, ravintio-initiative charts, activates, watches, and delivers an initiative. It starts the driver and the read-only watch script, and it never resumes a step. The orchestrator runs each step in its own session.

---

## Install flow

Setup targets Claude Code and Codex. It copies skills into the tool folder, prunes retired skills, writes the boot file, wires the hooks, and wires the git hooks. The Claude Code flow follows.

```
ravintio-zero/          setup.sh claude-code          target project
├── skills/          ──────────────────────────────────▶   .claude/skills/
├── templates/       ── stays in place, read by full path
├── standards/       ── stays in place, read by full path
├── workflows/       ──────────────────────────────────▶   .claude/commands/
├── hooks/enforcement/ ────────── always ──────────────▶   .claude/hooks/enforcement/
└── templates/standard-boot.md ───────────────────────▶   CLAUDE.md
```

Setup installs only each skill's own folder. Skills read templates, standards, and schemas from the one copy in `ravintio-zero/`, named by full path, such as `ravintio-zero/templates/requirement.template.md`. A suite fails when a skill names a pack file by a short path or names one that does not exist. A rerun removes bundled files that an older install left.

For Codex, `setup.sh codex` and `setup.ps1 codex` install skills in `.agents/skills/`, write `AGENTS.md` from `templates/codex-boot.md`, and wire only `merge-guard` in `.codex/hooks.json`. The Codex docs confirm its `Bash` hook contract. They don't state the `apply_patch` input or the prompt hook context, so the other rules stay instructions in `AGENTS.md`. Setup prints the active and fallback hooks.

Boot files are disposable build outputs. Every run regenerates `CLAUDE.md` from the template, then re-appends the contents of `ravintio-overrides/instructions/` between sentinel markers. Durable local customisation lives in the overrides directory, never in the boot file. If the boot file path is a link, valid or broken, setup writes nothing through it. It skips the regenerate write and the override append, prints `! Refused: {file} is a link, boot file not written`, and exits 0 (ADR-0367). An override with a `target:` field goes to that installed skill instead of the boot file. The hook rules live in `standards/hook-enforcement.md`.

---

## Writing standard

`ravintio-zero/standards/writing-standards.md` holds the pack's prose rules in two marked regions. `scripts/writing-style.mjs` prints each tool's output from those regions. For Claude Code, `setup.sh` and `setup.ps1` write `.claude/output-styles/ravintio-writing.md` and set `outputStyle` to `ravintio-writing` when the key is absent. They leave any other value. For Codex, they keep one writing block in `AGENTS.md`. Setup refuses a link at the style file, its `output-styles` folder, or `AGENTS.md`. It prints a fixed `! Refused:` line, skips that write, and exits 0. `--no-writing-style` skips both outputs, and the setup record and `ravintio-refresh-setup` carry the flag. An output style reaches only the main session. The Agent Dispatch Template and the driver's `--append-system-prompt` name the standard for subagents and step sessions.

## Archetypes and overrides

`ravintio-zero/archetypes/` holds the catalogue of starter archetypes. Each one has an `archetype.json` manifest and a `files/` folder that mirrors `ravintio-overrides/`. An archetype is an `alternative`, which swaps a pack default, or a `constraint`, which adds rules and gates. Two alternatives can't claim the same slot.

`scripts/resolve-override.mjs` resolves a standard or template. An override in `ravintio-overrides/standards/` or `ravintio-overrides/templates/` wins over the pack copy. `archetypes/protected.json` lists the files that hooks enforce, and the resolver always returns the pack copy of those.

`scripts/archetype.mjs` implements `archetype list` and `archetype use {kind}/{name}`. `setup.sh` and `setup.ps1` only dispatch to it. `use` runs every check first, writes nothing on a clash, copies the files into `ravintio-overrides/`, and records the pick in `ravintio-overrides/archetypes.json`.

`scripts/archetype-gates.mjs` runs at P3. It reads the gates of each installed archetype, prints one `PASS` or `FAIL` line per gate, and exits 1 on a failed gate. The validate skill reads its output.

## Prose checks

`ravintio-zero/hooks/enforcement/prose-rules.mjs` holds the prose rules. They are `sentence-length` (over 25 words), `blocklist`, `semicolon`, `em-dash`, and `passive`. The rules skip front matter, fenced code, inline code, tables, and HTML comments. Both `scripts/prose-check.mjs` and the `check-reply-writing` Stop hook import the module.

`docs-rules.mjs` imports the sentence and passive functions of `prose-rules.mjs` (ADR-0410).

The `check-reply-writing` hook also holds the rule `actor-pronoun`. It flags "I", "you", and "your" in a run reply. A run reply opens with `hh:mm` and a run prefix. The hook skips code and `>` lines. The rule lives in the hook, not in `prose-rules.mjs` (ADR-0321).

The `check-reply-writing` hook also holds the Ready check, which can block a stop. In a step session, when a reply claims `I-D Advance: Ready:`, the hook runs `initiative-ready.mjs --check`. The hook blocks the stop unless the check confirms the ready file (ADR-0390). It also blocks a claim of an unconfirmed PR.

`prose-check.mjs` has three commands. `check` reads the in-scope Markdown files, or the staged files, or one commit message. `update` lowers the baseline. `diff --base <ref>` fails when the baseline holds a higher count than it does at `<ref>`. The scope covers Markdown in these places:

- `docs/`
- `ravintio-zero/`
- `ravintio-overrides/`
- `plan/`
- `src/`
- `.github/`
- The repo root.

The scope excludes these paths:

- `plan/_archive/`
- `ravintio-zero/tests/`
- `CLAUDE.md`
- `AGENTS.md`

`plan/state/prose-baseline.json` records the breach count for each file and rule. A count may fall and may not rise. The `commit-msg` hook checks the message. The pre-commit hook checks staged files and runs `diff` against `HEAD`. The CI `prose` job checks every file and runs `diff` against the base branch. The P3 docs edit pass in `ravintio-validate-and-accept` ends only when `check` passes on the edited user-facing docs. The advisory `check-reply-writing` hook reports long sentences and blocklist words in a reply. It runs only when `.claude/output-styles/ravintio-writing.md` exists.

## Setup-config record

`setup.sh` and `setup.ps1` write the tracked record of active setup flags to `plan/state/{tool}.md`, creating the folder when it is absent. The record and the gitignored flags marker hold `tool`, `flags`, and `writtenAt`. The `ravintio-refresh-setup` skill reads and validates that record before falling back to the gitignored marker and hook inference.

---

## Living docs

Each file under `docs/` has one manifest at `docs/manifest/{path}.yml`. `docs/manifest/adr.yml` governs the whole `docs/adr/` folder as a decision record. A manifest fixes these properties of a doc:

- type
- scope
- headings
- size limits
- owner
- update triggers

The rules are on in a repo that holds `docs/manifest/manifest.schema.json`.

- **Write hook.** `gate-write.mjs` refuses a write to a doc that has no manifest, and names the missing manifest.
- **Check.** Pre-commit and CI run `scripts/docs-check.mjs check`. It fails on each of these:
  - an unlisted heading
  - a passed limit
  - a history marker
  - a change word
  - a long sentence
  - passive voice
- **Ship.** `docs-check.mjs ship --base {ref}` fails a doc that an `update_when` glob triggers and the branch leaves alone. Trigger globs come from `HEAD`. It also fails a rewrite of an ADR. An ADR grows only through a `## Revision` section.
- **Manifest guard.** The ship command compares each manifest that the branch edits with the merge base. It fails a base manifest that gains `mode: starter`. It also fails an edited manifest that is invalid. It prints a `weakened:` line for each removed `update_when` glob and each raised limit. The ship skill copies those lines into the PR body.
- **Paragraph limit.** A manifest may set `limits.paragraph_words`. The check then fails a paragraph or list item over that many words. This doc sets 120.
- **History words.** The check flags a history word, such as `used to`, `no longer`, and `formerly`, outside code spans.
- **Triggers.** A manifest with an empty `update_when` states why in `no_trigger_reason`, and a manifest with a glob holds no reason. The component registry and the dependency graph trigger on `src/*/component.yml`. The graph also triggers on the hook files.
- **About page.** The merge queue writes the version, the feature id, and the merge date in UTC to `docs/about.md`, in the front matter and in the table.
- **Delivery.** I-E Delivery runs `docs-check.mjs check` and `docs-check.mjs ship --base origin/main` on the reshaped branch. A breach stops delivery with a `Blocked:` line.
- **Archive commit.** Ship runs `scripts/archive-check.mjs` before the archive commit. It exits 1 if the index deletes `plan/current/` and adds nothing under `plan/_archive/`.
- **Setup.** `docs-check.mjs init` writes the schema, a README, and a `mode: starter` manifest for each existing doc. A starter manifest only warns.

The rules live in `hooks/enforcement/docs-rules.mjs`, which the hook and the script share.

## Enforcement model

Enforcement is deterministic where it can be, and instructional where it cannot.

**Deterministic.** A hook exits 2 with a human-readable message and Claude Code blocks the tool call. `gate-write`, `em-dash-guard`, `ratchet-check`, and `merge-guard` write the reason to stderr and stdout, so the agent sees why the call stopped. `gate-write` gates this project only. Outside a step session, it passes a target whose real path lies outside the project's real root, and resolves symlinks first. So a link inside the project that points outside counts as outside.

**Worktree rule.** A step session has `RAVINTIO_INITIATIVE_STEP=1`. In that session, `gate-write` refuses a write whose real path lies outside the worktree, which is the real path of the call's `cwd`. The rule covers the Write and Edit tools and each shell route the hook reads: redirects, `case` arms, brace groups, heredocs, `tee`, and `sed -i`. A target below `RAVINTIO_STEP_TMP`, `RAVINTIO_INITIATIVE_CONTROL`, `os.tmpdir()`, `/tmp/`, `/private/tmp/`, `/var/folders/`, or `/dev/` still passes. The rule only adds refusals. A target built from a variable or `$(...)` stays outside the check (ADR-0398).

For an in-project target, it blocks a write that has no confirmed design or no matching declared component. `plan/`, `docs/`, and a few root files always pass. `ratchet-check` blocks weakening edits to an active loop's artifacts. `em-dash-guard` rejects U+2014 in scoped prose paths. `merge-guard` blocks a `gh pr merge` that is not a squash into a `initiative/*` branch.

**Instructional.** Skills tell the agent what to do. The orchestrator's hard limits, the one-question-at-a-time rule, and the phase gates all rely on the agent following its instructions.

Every hook fails open on an unexpected error. Exit 0 with no output means the tool call proceeds. That is deliberate: a broken hook must never stop a session.

---

## Upgrade cleanup

Setup does not remove legacy telemetry wiring. A consumer with the legacy telemetry wiring removes four items by hand:

- the `mcp__structured-telemetry-mcp__emit_event` matcher entries in `.claude/settings.json`
- `.claude/telemetry-enabled`
- `plan/.telemetry-failures/`
- `plan/.telemetry-receipts/`

Setup still prunes retired hooks. See Retired hooks under Re-run safety.

**Rename upgrade.** The rename upgrade renames the pack, the overrides folder, the skills, and the marker files. If setup finds the earlier pack or overrides folder in the project root, it stops before it installs anything. It names the folder and the migration helper to run. Each run also removes the two earlier marker files when present, and skips a symlink. Skill pruning removes the earlier skill folders.

Migration 0004 and its helpers, `migrations/migrate-ravintio-rename.sh` and `.ps1`, do the upgrade. They move the overrides folder and the workflow file. Inside the workflow they rewrite the pack paths and the pack's own variables, and leave other names such as secrets. They remove the earlier markers. They never delete the earlier pack folder. They stop git tracking it and move it to `.ravintio-backup/`, which `.git/info/exclude` hides.

The human deletes the backup after checking it. A conflict, an earlier backup, or a symlink at a moved path stops the helper before it moves anything. A symlinked parent folder skips only the step that writes through it, with a warning. A rerun changes nothing. After a run that changes the project, the helper moves 0004 to `migrations/_done/`.

A migration can declare an `Applies when:` condition. The orchestrator and `ravintio-migrator` skip a migration whose condition is false and leave it pending. So 0004 ships pending, and never runs in this repo. A step session never asks the human about a pending migration. Chart lists each one and takes the human's answer as a `Migration:` row in `## Decisions`. A step runs `ravintio-migrator` for a migration that has a row, with the row's answer as the reply. For any other, it writes `Migration pending: {id}` in its build log and carries on. The coordinator raises each such line in its next report (ADR-0343).

---

## Re-run safety

Setup is safe to re-run on a project that an older release installed.

**Retired flags.** Setup accepts four flags that earlier releases removed:

- `--structured-telemetry-mcp`
- `--backend-url`
- `--context-mode-mcp`
- `--include-full-skill-library`

Each exits 1 during argument parsing, before setup changes anything. The error names the flag, says that the flag does not exist and has no effect, and tells the user to remove it. Setup never prints or stores a `--backend-url` value, in either the spaced or the `=` form. Any other unknown flag also exits 1, and its error shows the flag name only. Matching is exact and case-sensitive in both scripts.

Setup checks the tool straight after argument parsing, ahead of the old-folder check. An unknown tool exits 1 and leaves the repo unchanged. A missing tool prints the usage text and exits 0, also with no change. The `ravintio-refresh-setup` skill names a retired flag that a record or marker holds, and leaves it out of the command it proposes.

`setup.ps1` never prints a tool name that isn't a plain name.

**Retired hooks.** Both scripts prune a hook only if its name is on the retired list, which `setup.sh` keeps as `RETIRED_HOOK_NAMES` and `setup.ps1` as `$RetiredHookNames`. Pruning deletes the installed hook file. The hook install step also drops each `settings.json` entry that runs a retired hook, on every event. A hook that is not on the list stays.

**Write failures.** One catch around the shared `writeSettings` prints a fixed line with the relative path and exits 1. It covers the hook install and the allowed-tools write, and `setup.ps1` prints the same line.

**Atomic settings writes.** Every `settings.json` write goes to `settings.json.ravintio-tmp` in the same folder first, then replaces the target. So `settings.json` always holds either the whole prior file or the whole written one. Setup removes a leftover temporary file before it writes, and creates the temporary one exclusively, so it never follows a planted link. The written file keeps the original's mode, or its ACL on Windows. Setup leaves a read-only `settings.json` unchanged. `setup.sh` writes a symlinked `settings.json` through to its real file. Setup rewrites other files whole on each run, such as the boot file.

**Leftover temporary file.** Each run removes a leftover `settings.json.ravintio-tmp` before its first settings write, even when `node` is missing. It removes a file or a link, never a folder, and never follows a link.

**Hooks run from the project root.** Both scripts set `CLAUDE_BASH_MAINTAIN_PROJECT_WORKING_DIR` to `1` under `env` in `.claude/settings.json` and keep every other `env` entry. They wire each Claude Code hook as `node "${CLAUDE_PROJECT_DIR}/.claude/hooks/enforcement/guard-run.mjs" {guard|advisory} {hook}.mjs`. Codex gets the absolute project path, because it sets no project-dir variable. The launcher finds the hook beside itself. In guard mode it turns a missing or crashing script into exit 2 and names the script. In advisory mode it reports a missing script once and exits 0. Each guard command also ends with ` || exit 2`, so a missing launcher or a missing `node` blocks the call. The suffix exists because Claude Code treats the exit 1 of a missing launcher as non-blocking.

**The guard blocks forced adds.** The `block-forced-add` guard runs on Bash calls. It exits 2 on `git add -f`, `--force` and its abbreviations, and any short flag group that contains `f`. It reads `git stage` like `git add` and reads a subshell or command substitution as its own segment. It blocks a variable in a `git add` or `git stage` segment or glued to `git`. The ship skill writes each archive `git add` path as a literal. The guard skips inert quotes in `gh pr` and `gh issue` calls (ADR-0409). Setup wires the guard into Codex too. The tracked `.gitignore` lists `plan/.initiative-logs/`, `plan/.initiative-queue/`, and `plan/.initiative-runner.lock`. Ship and CI run `git ls-files -ci --exclude-standard` and fail on a listed file.

**Setup keeps the ack ignored.** `setup.sh` and `setup.ps1` hold a required list of two lines, `plan/.initiative-ack` and `plan/.prefix-misses.log`. If the consumer has a root `.gitignore`, setup appends each missing line and leaves every existing rule alone. It adds a final newline first when the file lacks one. A repo with no `.gitignore` gets the pack file, which holds both lines. `test-0000624-req-001-ignore-initiative-ack.sh` runs setup against a repo with its own `.gitignore` (ADR-0360).

**Two scripts, one result.** `setup.sh` and `setup.ps1` wire the same nine hooks, in the same events, matchers, and order. A parity suite fails if they drift. `setup.ps1` runs on Windows PowerShell 5.1 and PowerShell 7. It reads and writes `settings.json` as UTF-8 with no BOM. Flags and the tool name match case in both scripts.

**Hook entry repair.** Both scripts find a RAVINTIO `PreToolUse` entry by its module name, on any matcher. So an older `Write|Edit` entry gives way to one `Write` entry and one `Edit` entry, and `gate-write` runs once per tool. If `PreToolUse`, `UserPromptSubmit`, or `Stop` holds a value that isn't an array, setup prints a warning that names the event and the file. The warning never prints the old value, because a hook command can hold a secret. It then replaces the value with the RAVINTIO entries and exits 0. An absent or null value gets the entries with no warning.

**Per-command filter.** Both scripts filter `PreToolUse` and `UserPromptSubmit` one command at a time. Setup removes each RAVINTIO command and keeps any user command in the same entry. If an entry holds only RAVINTIO commands, setup drops it. A `hooks` value that holds one object counts as a one-item array, so setup filters it the same way. An entry with no commands stays as it was. A command counts as RAVINTIO only when it runs `<module>.mjs` at a path boundary, matched case-sensitively.

**Invalid JSON.** If `settings.json` isn't valid JSON, the hook install step prints one fixed line that names the file. The line never holds the file's contents. Setup leaves the file unchanged and exits 1, because it can't install the hooks.

**Not a settings object.** If `settings.json` is valid JSON but not a settings object, both scripts print one fixed line that names the file. That covers a top level that isn't an object, and a `hooks` value that is present and isn't an object. Setup leaves the file unchanged and exits 1. `setup.ps1` also gives this line for keys that differ only by case, because `ConvertFrom-Json` can't read them. `setup.sh` accepts those keys, because Node reads them.

**Nesting cap.** `setup.ps1` checks JSON nesting with a counter and a stack, so the check runs in linear time. Nesting deeper than 1024 levels gets the not-a-settings-object line.

**JSON depth.** `setup.ps1` writes `settings.json` with `ConvertTo-Json -Depth 100`, so a deeply nested user value survives a rewrite.

**File copy.** `setup.ps1` copies skill and hook files with `System.IO` calls through `Copy-RavintioItem` and `Copy-RavintioTree`. A cmdlet call per file cost about 4 times as much. The folder copy keeps dot files and empty folders. The SKILL.md path rewrite keeps `Set-Content`, so each host keeps its own BOM rule. A tree suite checks each installed skill against its source folder, file by file.

---

## Tests

A wording test greps every tracked file outside history for the retired word for RAVINTIO Zero. It passes only lines that match an allowlist of generic uses. A phase guard test fails on a phase number outside P0 to P4 or on a retired letter prefix. A brand guard test fails on any tracked path or line outside history that holds the earlier product name, unless an allowlist entry matches. It also fails on a stale allowlist entry.

The guard skips the two allowlist files by exact path in `brand_guard_skips_path`, and the allowlist holds no row for them (ADR 0300). Both test runners give each suite a temporary global git config with `user.useConfigOnly` set and hide the system config. A suite that commits with no identity then fails on a developer machine, as it does on a CI runner (ADR-0303). A BOM suite checks that `doctor` and `setup` read a boot file that starts with a BOM.

`ravintio-zero/tests/run-tests.sh` runs every Bash and PowerShell suite. Before any suite runs, it checks every file under `tests/`. A file that is neither a suite nor on its known list fails the run, and the runner names it. Without `pwsh`, it prints how many PowerShell suites it skipped. Each suite starts without any `RAVINTIO_` variable except `RAVINTIO_PWSH`, `RAVINTIO_TIMING_FILE`, and `RAVINTIO_TEST_QUIET`. The runner compares tracked and untracked files before the first suite and after the last. It fails the run and names each path that differs. Under the totals it lists each failed suite by file name under `Failed suites:`, in quiet mode too.

If you pass suite names to `run-tests.sh`, it runs only those suites, with the same environment as a full run. Each suite has a time limit of 1800 seconds, and `RAVINTIO_SUITE_TIMEOUT` replaces it. Without `perl`, the runner sets no limit. At the limit, a Perl program in the runner stops the suite and its child processes. The runner then names the suite under `Timed out suites:` and counts it as failed (ADR-0388). Only exit 0 passes a suite.

Set `RAVINTIO_TEST_QUIET=1` to hide PASS lines and banners. The runner then keeps every FAIL line with its detail, the failing suite name, the summary, and the exit codes. A quiet full run prints about 3 KB. Skills that run the full suite set it.

`helpers/assert.sh` fails a Bash suite that calls an undefined `assert_*` function, and it offers `assert_not_contains`. It also offers `repo_root`, `pack_tree_src`, and `pack_tree_installed`, which return the repo top and the two pack trees from either tree. The installed-copies check in `test-0000151-req-014` skips while an initiative is active and `.claude/skills/.ravintio-manifest` is older than the newest pack skill.

The late reply case of `test-0000320-req-004-final-reply-prefix.sh` loads a Node preload into the hook process. The preload appends the reply after the first transcript read. It also counts each read. The case uses no sleep, so machine load does not change its result.

A suite that checks what a skill, standard, or template says reads the rule by its anchor. It calls `assert_rule` or `rule_text` with key terms, so a reword that keeps the anchor and the terms breaks no suite. `helpers/anchor-conversions.txt` lists each suite the pack has converted and each suite that checks structure with its reason. `test-0000579-req-001-anchor-conversion-guard.sh` reads that list and fails a converted suite that calls no helper.

It also copies the pack and adds a word before each sentence end in every anchored rule. It then reruns a sample of the converted suites from the copy. The boot templates carry no anchors, because setup copies them into installed files. The byte caps on the orchestrator `SKILL.md` count its text without anchors.

`docs/how-zero-works.md` traces each of its steps to one rule anchor. `tests/fixtures/how-zero-works-trace.tsv` holds one row for each step with its anchor, a hash of the step sentence, and a hash of the rule text. `test-0000753-req-001-trace-process-reference.sh` runs `tests/helpers/process-trace.mjs check`. It fails a step whose anchor is missing or duplicated, whose rule text differs from its hash, or whose sentence differs from its hash. It also fails a step with no row. After a maintainer reviews the doc against the rule, `process-trace.mjs record` rewrites the hashes (ADR-0394).

The plan skill runs a test impact scan with one cause for each kind of edit, in `skills/ravintio-plan/references/test-impact-causes.md`. The `Anchor edit` cause covers a rule anchor added to a file. It greps for suites that count bytes with `wc -c`, setup-rendered install files, and ratchet suites that count `assert_` lines. Suites cap the scan at 25 lines, so an added cause raises each cap on purpose (ADR-0358). The `New test file` cause also names the `src/ravintio-zero/tests/` copy as a second write target.

`sync-installed.mjs --check` fails on a test in one tree only. The source copy rule is on the line of that cause. The `Driver environment` cause lists the suites that diff or print the child environment of the driver. The `Rule edit` cause greps the tests for `assert_rule {id}` for each edited rule anchor. The `New pack folder` cause applies when a run adds a top-level folder under `ravintio-zero/`. It lists two suites to check. It asks for a folder row in the README pack table. It also lists `README.md` in `## Component Paths`.

The file `skills/ravintio-plan/references/plan-rules.md` holds the plan rules for the cases below.

- If two or more units share a batch and run inline, the plan lists them as one unit.
- A requirement that changes a guard or a hook lists each bypass form, with one acceptance criterion for each. A bypass form is an input that could get past that check. The requirement template holds a `## Bypass forms` section for the list.
- Each dependency that a run adds or edits gets a `Pin:` line in the build log. The plan compares the pin with the server that the project installs.
- A unit that edits a skill gets a `Free lines under the cap: {n} of 1720` line under `## Test impact`. A unit that adds lines past the cap first moves rule text from the same skill to a reference file.
- Added script state names its reset.
- A unit that parses another program's file holds a real sample of it.
- A permission by reference gets one criterion for each action it must exclude.
- A unit that contains a process lists what that process leaves behind.
- The living docs unit lists each doc that an `update_when` glob triggers.
- Each Test impact row that needs an edit becomes a unit or a checklist line.
- A human stop lists the edits for each answer.
- A guard lists free-text forms and working tree reads.

`ravintio-zero/tests/e2e/codex-setup-e2e.sh` runs a real Codex session against the files that `setup.sh codex` writes. It makes model calls, so only a person runs it. `test-0000640-codex-e2e-script.sh` checks that neither the runner nor CI does. The script copies the sign-in into a temp `CODEX_HOME`. Its trusted state needs a hand-made trust record. It never bypasses hook trust (ADR-0375, ADR-0376). `--merge-only` makes one model call, not two. `--stale-hooks` tests a stale trust record. No real run has shown a hook refusal.

The PowerShell suites run `setup.ps1` in temporary projects. Both runners read `RAVINTIO_SHARD=i/n` and run only shard i of n. The suite times in `shard-weights*.tsv` balance the shards (ADR-0413). In CI, the `windows-powershell-shard` job runs the `.ps1` suites under Windows PowerShell 5.1 in 4 parallel shards, and no shard cancels another. Helpers print per-case timing. `run-tests.ps1` also prints `[timing] setup.ps1 total: {ms} ms over {n} cases` before its summary. Suites append each setup time to the file that `RAVINTIO_TIMING_FILE` names, and the runner deletes it at the end.

The `bash-suites-shard` job runs `run-tests.sh` on `ubuntu-latest` in 4 shards with `RAVINTIO_REQUIRE_PWSH=1`. So it runs every Bash suite, runs the `.ps1` suites under `pwsh`, and fails if `pwsh` is missing. The `bash-suites` and `windows-powershell (powershell)` summary jobs carry the required check names and pass only when every shard passed.

The workflow guards each of those jobs to `pull_request` events. On a pull request, `validate-branch` also runs `scripts/check-attribution.mjs` on the PR description, which it reads from an `env:` entry. On a push to `main` or `master`, only the `release-tag` job runs. It holds `contents: write` and runs `scripts/release-tag.mjs`, which tags `HEAD` with `v{version}` from `product.yml` and skips a tag that exists. The consumer template `hooks/ravintio.yml` carries `validate-branch` and `release-tag` only. Its `chart-link-check.mjs` step rejects added active-chart links in component docs (ADR-0412).

The `eval-langfuse-client` job in `ravintio.yml` runs the real Langfuse client tests (ADR-0393). It installs the locked packages with `npm ci --ignore-scripts --prefix ravintio-zero/scripts/eval-langfuse`. It then runs `test-0000643-req-007-rejected-upload.sh` from the source tree, with `EVAL_SCRIPTS` set to the installed scripts folder. The job has read-only contents and no secret. It sets `RAVINTIO_REQUIRE_LANGFUSE=1`, so a missing package folder fails the suite. The consumer template does not carry this job.

---

## Version derivation

`product.yml` holds the product-level version manifest. Under `versionPolicy: max-component-version`, `scripts/product-version.mjs` reads each listed `component.yml` live and takes the highest. Nothing caches a version, so the list only changes when you add or remove a component.

This project has one component and keeps `product.yml` anyway. Its top-level `id` gives the product a stable name for versioning and for attributing archived runs, wherever you clone the repo. The orchestrator hard-stops at discovery when that `id` is missing.

The five phase names live in prose in `ravintio-zero/pipeline-reference.md`. No module encodes them.

**Test scope.** A repo names its baseline and full-suite command in the optional `baselineCommand` key of `product.yml`. `scripts/baseline-command.mjs` prints it, or prints the pack suite command when the key is absent, and P0, P2, and P3 run that command (ADR-0365). A TDD cycle runs the test it added and the tests that cover the edited files. The implement skill runs one full suite in the background before P2 completes and logs a `Tests run:` line per cycle. P0 starts that run first, after the decision rows and before any P0 artifact.

Both suite runs start in the background with a `timeout` of 7200000. The host stops a background command at 10 minutes. The pack suite needs about 25 minutes (ADR-0356). P0 records the suites that fail on the base commit in `plan/current/baseline-failures.md` with `scripts/baseline-failures.mjs record`. `record` exits 2 and writes no file when the runner output has no `Feature suites:` line. P3 runs the suite in a clean clone of `HEAD` through `scripts/clean-clone-test.mjs`. Then `baseline-failures.mjs check` prints each failed suite as `inherited:` or `new:` and exits 1 on a failure that the baseline lacks.

`check` exits 1 with `no baseline recorded` when the file is missing. Ship lists the inherited suites in the build report (ADR-0275, ADR-0276). Three suites pass or skip in a clean clone with a named reason. The hooks path suite skips its check when the clone sets no `core.hooksPath`. The merge-guard pin suite diffs the hook against a ref only when `PIN_BASE_REF` has a value. The report format suite builds the repo root from its own path.

The coordinator session activates a charted initiative with `scripts/initiative-activate.mjs`. It runs the I-B checks, pushes the initiative branch, lands the coordinator PR, and polls until the PR shows a first check. It then waits for CI. Where the pipeline workflow exists, it also runs `scripts/pipeline-wait.mjs` (ADR-0392). Then it merges. `RAVINTIO_ACTIVATE_CHECK_WAIT` sets the poll limit in seconds, default 120, and `RAVINTIO_ACTIVATE_CHECK_POLL` sets the gap, default 5. If no check appears in time, the script prints `I-B Activate: Blocked:` and merges nothing (ADR-0369). After merging, it moves old logs aside and prints driver and watcher commands.

If the human cut the branch before the chart, the script takes the draft from a named path. It lands the draft in the one coordinator PR. `scripts/initiative-add-step.mjs` adds a step and writes its row in every chart table. The `Feature id` cell holds `{id}-{slug}`, which matches the `FEATURE_ID` pattern that `initiative-chart.mjs` exports and the driver uses. `scripts/coordinator-pr-check.mjs` prints `plan-only` after the plan format checks when a coordinator PR changes only `plan/` files, so the full suite need not rerun. `resume-detect.mjs` prints no pending line for a migration whose `Detect:` line matches nothing.

Both start-up hooks name the initiative skill for a coordinator session, which holds an active initiative or a charted draft (ADR-0296, ADR-0297). The coordinator starts a stage that the pipeline defines as next and reports the start as a status. It asks only at a real fork or before a human-only action, such as a merge into `main`. I-E Delivery starts this way after the driver's clean end, and the driver's summary then reads `action for the human: none, the coordinator runs I-E Delivery`.
