# Changelog (0000896-prose-check-friction, 15 Dec 2026)

**Feature:** Prose check friction
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- Five phase texts tell the phase to run `node ravintio-zero/scripts/prose-check.mjs check --files {new records}` before it commits a record. They are the P0 start actions and the plan, implement, validate, and ship skills.
- Rule `p0-start-decisions` names the fenced `Decision applied (initiative chart):` line for a fork of 22 words or more. Check 9 of `build-log-check.mjs` reads the line and the prose check skips the fence.
- The Chart-time decisions rule `rm-decisions-steps` tells Chart to word each fork with no passive verb and under 25 words. It also tells Chart to name the file or command that settles a fork about a state.
- `prose-rules.mjs` exports `splitSentences`, `overLimit`, `passivePhrases`, and `passiveIn`. `docs-rules.mjs` imports them and holds no sentence or passive code of its own.
- The passive function builds its pattern from a profile. The profile `standard` serves the prose check and the profile `extended` serves the docs check. Each profile keeps what its check matched before.
- ADR-0410 records the shared functions.
- Four docs describe the change: step 3 of the feature run list in `docs/how-zero-works.md`, the dependency graph, the architecture overview, and the decisions index.
- Two new suites pin the text and the shared functions. Both trees carry each file.
- This step builds backlog entries 0000686, 0000703, 0000695, 0000705, and 0000727.

## Why

The commit hook rejected records that broke the prose check, and each rejection cost a rewrite. A long chart fork also failed the check. The docs check and the prose check counted sentences and passive voice with separate code.

## Deviations

- Entries 0000686 and 0000703 ask for one change, so the step built it once.
- Entry 0000727 asked for one passive function. A union of both old patterns raised 161 prose baseline counts. The step uses one function with one profile for each check, so neither check gets stricter or weaker.
- Four suites pin the plan skill at 213 lines. The plan sentence went onto the last line of the skill.
- The first `mktemp` call put its folder under the worktree `.t/`, and the step moved the baseline output to `/tmp`.

## Validation results

- 176 affected suites ran. Three failures came from the plan skill line pin, which the step fixed. One came from the baseline clone inside the worktree and passed on rerun.
- The baseline run on the base commit passed 668 feature suites and 19 regression suites. It took 35 minutes.
- `docs-check.mjs check`, `docs-check.mjs ship`, `prose-check.mjs check`, `pack-facts.mjs --check`, and `sync-installed.mjs --check` pass.
- The step ran no full local suite on the branch head. The chart decision row leaves it to CI.

## Skipped phases

None
