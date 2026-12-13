# Plan reference: Batch, guard, and pin rules

> Read this file before you write the concurrency plan, a guard or hook requirement, a dependency pin, or a skill edit. The plan `SKILL.md` points here from its Pack Index.

## Inline units

- <!-- rule: plan-inline-batch-one-unit --> If two or more units share a batch and run inline, list them as one unit. One agent then builds them with one `RED:` time. If three or more units share a `RED:` time, check 11 of `build-log-check.mjs` blocks ship.

## Guard and hook changes

A guard is a fail-closed check, such as a hook that blocks a command or a write.

- <!-- rule: plan-guard-bypass-list --> If a requirement changes a guard or a hook, list its bypass forms under `## Bypass forms` in the requirement. A bypass form is an input that could get past the changed check. Write one acceptance criterion for each form. The rule also covers a change that aims to widen nothing.
- <!-- rule: plan-guard-bypass-separators --> List at least the forms that a command tokenizer treats as separators: parentheses, `case` patterns, redirects, and brace groups. Then add each other form that the changed check reads. For a change to `gate-write`, also list a heredoc into a file, `tee`, and a redirect into a temp folder.
- <!-- rule: plan-guard-bypass-split --> A requirement holds three acceptance criteria at most. If the list needs more, split the requirement. Never put two forms in one criterion.

## Dependency pins

- <!-- rule: plan-pin-record --> For each new or changed dependency, read the latest release from its registry. Read which server version your pin supports. Add `Pin: {name} {pin}, latest {version}, supports server {version}, project installs {version} ({time})` to the build log. If the dependency talks to no server, write `none` for both server values.
- <!-- rule: plan-pin-server-match --> Compare the pin with the server that the project installs. Examples are an image in a Compose file and the version that a guide's clone step fetches. If the pin does not support that server, change the pin or the server before P2.
- <!-- rule: plan-pin-below-latest --> If a pin is below the latest release, add the reason to its `Pin:` line. A reason never overrides `ravintio-zero/standards/library-standards/_version-policy.md`. That policy bars an older major unless `quirks.md` documents a compatibility constraint.

## Skill line cap

- <!-- rule: plan-skill-free-lines --> If a unit edits a `SKILL.md`, count the lines of `skills/*/SKILL.md` at the branch point, as `cat ravintio-zero/skills/*/SKILL.md | wc -l`. Write `Free lines under the cap: {n} of 1720` under `## Test impact` in the execution plan. If a unit adds lines that pass the cap, plan a unit that moves rule text from the same skill to a reference file first. Never raise the cap.
