# Changelog (0000842-docs-current-guards-cover-writes, 09 Dec 2026)

**Feature:** Docs stay current and guards cover step writes
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- The merge queue writes the feature id and merge date to `docs/about.md`.
- A manifest has a trigger or a `no_trigger_reason`. `docs-check.mjs check` fails one with neither, or with both.
- The docs check enforces `limits.paragraph_words` and flags history words.
- The component registry and dependency graph manifests have triggers. The graph names every hook file.
- `docs/architecture-overview.md` reads as the current state in blocks of 120 words or fewer and describes the five new rules.
- I-E Delivery runs `docs-check.mjs check` and `ship --base origin/main`.
- Ship runs `archive-check.mjs` before the archive commit, and the commit guidance names literal paths for `git add`.
- A docs unit logs RED only after a check fails.
- `gate-write` refuses a Write, Edit, redirect, `case` arm, brace group, heredoc, `tee`, or `sed -i` outside the worktree in a step session.

## Why

Step sessions wrote to the main tree, and docs fell behind the code. Backlog entries 0000843, 0000806, and 0000829 to 0000834 and 0000839 asked for these fixes.

## Deviations

- `test-0000842-req-006-overview.sh` checks the history uses of "once". Current-state prose keeps "once" for one time.
- The agent changed `test-0000635-req-003-resume-reference.sh` to read six lines under the heading, because the paragraph split moved the finding down.
- The agent re-recorded the process trace for step 25, because the delivery rule split into two anchors.

## Validation results

- Clean clone of `HEAD`: 638 feature suites and 19 regression cases passed.
- Security review: overall risk low, no critical or high finding.
- `docs-check.mjs check` and `ship --base origin/main` both exit 0.

## Skipped phases

None.
