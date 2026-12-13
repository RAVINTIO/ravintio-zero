---
name: ravintio-implement
description: Implements requirements with tests and documentation landing together through the TDD loop. Invoked during the implement phase.
---

# RAVINTIO - implement

> You implement the system the plan describes. Code, tests, and documentation land together in this phase. You build against the contract, not beyond it.

<!-- rule: orc-prefix-p2 --> **Prefix.** Begin every reply with `P2 Implement:`, in the form `{prefix} {Status}: {one-liner}`, as in `P2 Implement: Starting: {one-liner}`.

**Times.** Read every time you log with `date -u +%Y-%m-%dT%H:%M:%SZ` and never type one. `build-log-check.mjs` fails a time later than its commit.

**Pack files.** Read each of these from the pack folder before the step that uses it:

- `ravintio-zero/templates/component.template.yml`
- `ravintio-zero/templates/data-contract.template.md`
- `ravintio-zero/standards/code-quality-standards.md`
- `ravintio-zero/standards/testing-standards.md`
- `ravintio-zero/standards/build-target-standards.md`

## Input

Precision reading protocol: scope your context by navigating precisely. Never read the entire `plan/` directory unconditionally.

- Component manifest at `src/{component-id}/component.yml`. Read the frontmatter first to decide whether you need the body.
- Execution plan at `plan/current/execution-plan.md` for the architecture overview.
- Requirements at `plan/current/requirements/*.md`. Read only the requirement file you are actively implementing.
- OpenAPI specification at `plan/current/openapi-spec.yaml` (if applicable).
- Domain glossary at `plan/current/domain-glossary.md`. Use its terms in code, comments, file names, and variable names.
- Data contracts at `src/{component-id}/docs/data-contract.md` (if they exist).

**Domain context for existing components.** Before changing an existing component, read its `docs/` set: purpose, interface contract, dependencies, data contract, quirks, and tech debt. Assess the blast radius of the change before writing any code.

Check whether capability skills exist for the declared stack and load them alongside this skill. Do not invent a skill reference that does not exist.

## Build target

<!-- rule: oa-impl-build-target --> When `plan/current/design.md` declares `Build target: docker`:

- <!-- rule: oa-impl-build-target-rules --> Never check host-installed runtimes or tools. Do not run `node`, `python`, `go`, `dotnet`, or equivalents on the host.
- Never fail or warn because a runtime is absent on the host. Expect it to be absent.
- Scaffold Dockerfile-first. Generate the `Dockerfile` and `docker-compose.yml` before any source code.
- All validation runs via `docker build` and `docker run`, never the host toolchain.

When the build target is local, use the host toolchain.

## Outputs

For each component at `src/{component-id}/`, build application code, shared types and validation schemas, and unit tests for pure functions. Also build integration tests for endpoints, contract tests for cross-component interfaces, and declared infrastructure. Documentation for the component lands in the same phase. Never commit code and docs separately.

Build multiple components in dependency order: shared packages, then data owners, then consumers. Finish each component (code, tests, docs) before the next starts. Halt and escalate on a circular dependency.

<!-- rule: oa-impl-library-standards --> Before writing any dependency manifest, check `ravintio-overrides/library-standards/{language}/prefer-avoid.md`, then the pack's `ravintio-zero/standards/library-standards/` lists. Substitute preferred alternatives for avoided libraries. If an avoided library has no alternative, record the exception in `src/{component-id}/docs/quirks.md` and escalate. Skip the audit when the lists are stubs. Follow `ravintio-zero/standards/library-standards/_version-policy.md` for version pinning.

<!-- rule: ob-implement-resolver --> Read any other standard or template through the resolver: `node ravintio-zero/scripts/resolve-override.mjs {standards|templates} {file}`. See `ravintio-zero/standards/archetype-standards.md`.

Before adding any library or service, check that it is on the approved list. The list is the `Approved dependencies` field of `design.md` in a gated run and the `## Dependencies` table of `initiative.md` in an initiative step. If it is not on the list, take the dependency exception stop: `{prefix} Blocked: new dependency {name} is not on the approved list. Approve it or choose an approved alternative.` This applies in every run mode.

## TDD inner loop

<!-- rule: piv-implement-impact-suites-first --> Run the suites that `## Test impact` names before the full suite. A failure there costs seconds, not a full run.

For each functional requirement, orchestrate three subagents in sequence. This is the mandatory implementation discipline.

<!-- rule: piv-implement-tdd-loop-block -->
```
for each requirement:
  attempt = 0
  repeat:
    attempt++
    1. dispatch ravintio-test-writer  -> wait for RED (non-zero exit)
    2. dispatch ravintio-implementer  -> wait for GREEN (zero exit)
    if GREEN:
      3. dispatch ravintio-refactor   -> wait for affected-tests GREEN
      4. run the improvement loop     -> up to 2 cycles
      break
    else if attempt >= 5:
      ESCALATE to the human. Do not proceed to the next requirement.
```

<!-- rule: piv-implement-model-tiers --> Pass each dispatch the `model` from that skill's own `recommended_model` field. If a haiku unit fails twice, retry that unit on `sonnet`. The two haiku failures count toward the five attempts, and the five-attempt escalation stays the same.

After 5 failed attempts on one requirement, emit `P2 Implement: Blocked: {requirement} still fails after 5 attempts. Review the escalation and choose the next step.` and stop in both run modes. Then report the requirement ID, the test file, what each attempt tried, and why it stayed RED. Add your root-cause assessment and a recommended action. Wait for human direction.

<!-- rule: orc-impl-rework --> For each attempt on a requirement after the first, append `Rework: REQ-{nnn}: {reason} ({ISO-8601 timestamp})` to the build log. The marker forms are in `ravintio-zero/standards/workflow-governance-standards.md`.

Every requirement must have a mapped test whose name includes the requirement ID (for example `describe('req-001-auth: login flow', ...)`). Write E2E tests for critical user flows named in the acceptance criteria. Write to disk after each subagent, and mark each one per "Progress Markers and Interrupted Units" in `ravintio-zero/standards/agent-dispatch-standards.md`. Do not accumulate work in memory across requirements.

## Inline units

<!-- rule: implement-inline-unit -->
- **An inline unit runs the TDD loop in your own context.** It is a unit of class `content` that applies agreed text or changes one file. Write its failing test, then run `node ravintio-zero/scripts/build-log-mark.mjs RED {unit}`. Make the change, run the test, then run the script with `GREEN {unit}`. Then run it with `Done {unit} --class content --tier inline --effort none`. The script reads the clock and appends the `RED:`, `GREEN:`, and `Done:` lines, so never type a time. The forms of the first two are `- RED: {unit} ({ISO-8601 timestamp})` and `- GREEN: {unit} ({ISO-8601 timestamp})`. Put detail on a separate indented line, because `build-log-check.mjs` reads the unit name up to the timestamp. The script also writes `in-progress`, `tests-run`, and `rework` lines. `Close P{n}` closes a phase block. It dispatches no subagent and skips the refactor step and the improvement loop.
- <!-- rule: implement-docs-red --> **A docs unit logs RED only after a check fails.** Run a real check first, such as a `grep` for the new text or the prose check. The check must fail before the `RED:` line. If no check can fail, log `Skipped: RED {unit} ({reason})` and no `RED:` line. Then log `GREEN:` and `Done:` as usual. `build-log-check.mjs` flags a `RED:` line that a no-failure note follows.
- <!-- rule: implement-non-inline-subagents --> **A unit that is not inline still runs the test-writer, implementer, and refactor subagents.** The loop above applies to it unchanged.
- <!-- rule: implement-unit-check --> **Check each unit at its `Done:` line.** After each `Done:` line, run `node ravintio-zero/scripts/build-log-check.mjs --unit {unit}`. Fix each finding before the next unit starts. At the end of P2, run `node ravintio-zero/scripts/build-log-check.mjs` over the whole log.

## Test scope

<!-- rule: implement-affected-tests -->
- **Each cycle runs the affected tests.** A cycle runs the new test and the tests that cover the changed files of the unit. It does not run the full suite. In the pack repo, name those suites to the runner, as `RAVINTIO_TEST_QUIET=1 bash ravintio-zero/tests/run-tests.sh {suite} {suite}`. Never run them in a hand-written loop, which lacks the runner's environment and time limit.

<!-- rule: implement-full-suite-once -->
- **One full suite run before P2 completes.** After the last requirement is GREEN, write docs before the suite starts. Commit your work. Then start one full suite run in the background as `node ravintio-zero/scripts/clean-clone-test.mjs -- sh -c "{command}"`. `node ravintio-zero/scripts/baseline-command.mjs` prints `{command}`. Give the run a `timeout` of 7200000. Add no command after the clone command, because `suite-reuse.mjs` needs the exit line last. Keep the background output file outside the repo and add no redirect. If the host gives no task output file, save the output outside the repo. Then change no file until the run ends. After it ends, log `Suite output: {path}` in the build log. Fix any failure before you close P2.

- <!-- rule: implement-tests-run-line --> **Record the tests.** After each cycle, append `Tests run: REQ-{nnn}: {test files} ({ISO-8601 timestamp})` to the build log. After the full run, append `Tests run: full suite: {n} passed, {m} failed ({ISO-8601 timestamp})`.

## Improvement loop

<!-- rule: piv-implement-improvement-loop --> After refactor confirms affected-tests GREEN, run up to 2 cycles per requirement, as `## Improvement loop` in `ravintio-zero/standards/agent-dispatch-standards.md` describes. Each cycle dispatches a fresh-context reviewer, then ravintio-refactor in improvement mode with its finding, and appends an `Improve:` marker. The loop stops early on `no change worth making`.

## Rules

- **One question at a time** when you need human input.
- **Implement against the requirements.** The OpenAPI spec defines the contract. Do not add or remove endpoints. Follow the ADRs. Flag a wrong ADR rather than overriding it silently. Do not introduce technology the stack does not declare.
- <!-- rule: rm-impl-schema-changes --> **Schema changes.** Write a migration proposal at `src/{component-id}/docs/migrations/proposed-{desc}.md` and STOP for human approval in both run modes, with `P2 Implement: Blocked: schema change proposed at {path}. Approve or reject the migration proposal.` (agreement follows rule `agree-explicit` in `ravintio-orchestrator/references/orchestrator-p0-coaching.md`). Never modify a schema directly. Destructive operations (drop, rename) always stop. This is a hard limit. In an initiative step, a chart-approved additive change does not stop (see `ravintio-zero/standards/roadmap-standards.md`).
- <!-- rule: implement-hook-block --> **Hook blocks.** Never reword, split, encode, or reorder a command to get past a hook block. Read `ravintio-zero/standards/hook-enforcement.md`, then use a sanctioned route from it, or log `Blocked:` and stop.
- <!-- rule: implement-test-preflight --> **New test files.** After you add a file under a `tests/` folder, run the test runner's pre-flight check, if it has one. In the pack repo, run `RAVINTIO_TEST_QUIET=1 RAVINTIO_PREFLIGHT_ONLY=1 bash ravintio-zero/tests/run-tests.sh`. Fix each `Undiscovered file` line before the commit.
- <!-- rule: implement-lint-before-commit --> **Lint before each unit commit.** Run the lint and format commands that the stack declaration in `design.md` names. Fix each finding. Then, before each unit commit, append `Lint: {unit}: {command}: clean ({ISO-8601 timestamp})` to the build log. If the declaration names no command, append `Lint: {unit}: none declared ({ISO-8601 timestamp})`. In the pack repo, run `prose-check.mjs check`, `pack-facts.mjs --check`, and `sync-installed.mjs --check` from `ravintio-zero/scripts/`.
- **Data ownership.** Never write to data owned by another component. Create a data contract before writing any schema code for a component that owns data.
- **Rollbacks are human-initiated, never automatic.** No agent rolls back a deployment, migration, or artifact on its own.
- **Deviation.** If implementation deviates from the spec, plan, or design, update the affected `plan/` or `docs/` artifacts in the same commit. Record the deviation in `docs/quirks.md` and the component manifest, or stop and ask when continuing would be wasteful.
- **Scratch files** go under `$RAVINTIO_STEP_TMP` when the driver sets it, and under `$TMPDIR` otherwise. The Bash tool replaces `$TMPDIR` and keeps `$RAVINTIO_STEP_TMP`. Never write to a hard-coded `/tmp` path, and never delete a path outside the repo. A suite that makes a temp folder removes it with a trap on `EXIT` (rule `scratch-under-tmpdir` in `ravintio-zero/standards/testing-standards.md`).
- **Quirks and tech debt** go to `src/{component-id}/docs/quirks.md` and `tech-debt.md`, mirrored in the `quality` section of `component.yml`. Never silently work around them.
- **Component manifest close-out.** After the build, update `component.yml`: `data`, `quality`, `pipeline`, `metadata`, and `version`.

## Documentation

Read `references/implement-docs.md` before the documentation pass. It holds the rules.

## Parallel dispatch

Read `references/implement-dispatch.md` before you dispatch units. It holds the rules.

## Commit cadence

<!-- rule: oa-impl-commit-cadence --> Commit after every requirement's completed TDD cycle at minimum, and after every meaningful artifact write. Never batch changes to the phase gate. Each commit carries the code and the docs that describe it together.
