# Plan reference: Batch, guard, and pin rules

> Read this file before you write the concurrency plan, a guard or hook requirement, a dependency pin, or a skill edit. Also read it for script state, a permission, a contained process, or a parsed input. Read it too for a doc trigger or a planned human stop. Read it for a P3 run, a guard on free text, a working tree read, a UI message, or a Test impact row. The plan `SKILL.md` points here from its Pack Index.

## Inline units

- <!-- rule: plan-inline-batch-one-unit --> If two or more units share a batch and run inline, list them as one unit. One agent then builds them with one `RED:` time. If three or more units share a `RED:` time, check 11 of `build-log-check.mjs` blocks ship.

## Guard and hook changes

A guard is a fail-closed check, such as a hook that blocks a command or a write.

- <!-- rule: plan-guard-bypass-list --> If a requirement changes a guard or a hook, list its bypass forms under `## Bypass forms` in the requirement. A bypass form is an input that could get past the changed check. Write one acceptance criterion for each form. The rule also covers a change that aims to widen nothing.
- <!-- rule: plan-guard-bypass-separators --> List at least the forms that a command tokenizer treats as separators: parentheses, `case` patterns, redirects, and brace groups. Then add each other form that the changed check reads. For a change to `gate-write`, also list a heredoc into a file, `tee`, and a redirect into a temp folder.
- <!-- rule: plan-guard-text-forms --> If a requirement adds a guard that matches free text, such as a reply, its `## Bypass forms` list names the text forms. Name Markdown marks between and inside the words, extra or missing spaces, letter case, and a changed prefix. Write one acceptance criterion for each form. Split the requirement if the list needs more than three.
- <!-- rule: plan-guard-input-source --> If a requirement changes a guard, the plan asks where the guard reads each input, from a commit or from the working tree. Give each working tree read a row under `## Bypass forms`, with one acceptance criterion. Examples are a deleted file and a file that becomes a link.
- <!-- rule: plan-guard-bypass-split --> A requirement holds three acceptance criteria at most. If the list needs more, split the requirement. Never put two forms in one criterion.

## P3 runs

- <!-- rule: plan-p3-run-method --> If an acceptance criterion needs a driving script in P3, the plan names the P3 run method for it. The plan makes the driving script a suite case under the Component Paths. A scratch script in a temp folder fails, because `gate-write` blocks it. Never plan a change that loosens `gate-write`.

## UI messages

- <!-- rule: plan-ui-message-read --> If a requirement names a message that a UI shows, the plan reads the code that draws it in the named screen state. Another element, such as a prompt, can hide the message in that state. List that file in the `## Branch-point reads` table with the unit that edits it.

## Dependency pins

- <!-- rule: plan-pin-record --> For each new or changed dependency, read the latest release from its registry. Read which server version your pin supports. Add `Pin: {name} {pin}, latest {version}, supports server {version}, project installs {version} ({time})` to the build log. If the dependency talks to no server, write `none` for both server values.
- <!-- rule: plan-pin-server-match --> Compare the pin with the server that the project installs. Examples are an image in a Compose file and the version that a guide's clone step fetches. If the pin does not support that server, change the pin or the server before P2.
- <!-- rule: plan-pin-below-latest --> If a pin is below the latest release, add the reason to its `Pin:` line. A reason never overrides `ravintio-zero/standards/library-standards/_version-policy.md`. That policy bars an older major unless `quirks.md` documents a compatibility constraint.

## Skill line cap

- <!-- rule: plan-skill-free-lines --> If a unit edits a `SKILL.md`, count the lines of `skills/*/SKILL.md` at the branch point, as `cat ravintio-zero/skills/*/SKILL.md | wc -l`. Write `Free lines under the cap: {n} of 1720` under `## Test impact` in the execution plan. If a unit adds lines that pass the cap, plan a unit that moves rule text from the same skill to a reference file first. Never raise the cap.

## State and inputs

- <!-- rule: plan-state-reset --> If a requirement adds state to a long-running script, it names what resets that state. An example is a record of seen lines that outlives a step. The requirement gets one acceptance criterion that runs across that reset.
- <!-- rule: plan-input-sample --> If a unit parses a file or stream that another program writes, the requirement holds a sample captured from a real run. One test reads that sample. A file that a test builds by hand misses lines that the host adds, such as a trailer.

## Permissions and contained processes

- <!-- rule: plan-permission-exclusions --> If a requirement permits an action by reference to other text, the plan reads that text. An example is a block message that tells the reader to add a path to `design.md`. List each action the permission must exclude. Write one acceptance criterion for each. Split the requirement if the list needs more than three.
- <!-- rule: plan-contained-process-cases --> If a unit contains or sandboxes another process, the plan lists what that process can leave behind and what the parent hands it. Examples are an inherited `GIT_DIR` and output links that the runner follows. Write one acceptance criterion for each case.

## Living docs and Test impact

- <!-- rule: plan-living-docs-triggers --> Match the files of each unit against the `update_when` globs in `docs/manifest/`. List each doc that a glob triggers in the living docs unit. `docs-check.mjs ship` fails a triggered doc that the branch leaves unchanged.
- <!-- rule: plan-human-stop-edits --> If the plan holds a planned human stop, list the edits that follow each possible answer. Name the suites, docs, ADRs, and reports that each answer changes. Give each edit to a unit.
- <!-- rule: plan-test-impact-unit --> Turn each Test impact row that needs an edit into a unit or a checklist line. Name that unit in the row. A listed file with no owner, such as `run-tests.sh`, fails in CI.
