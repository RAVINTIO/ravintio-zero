# Changelog (0000883-ids-stay-unique-during-a-run, 13 Dec 2026)

**Feature:** Ids stay unique during a run
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `reserve-id.mjs` starts a block above the same counter in every other worktree of the repo.
- New `backlog-slug-check.mjs` refuses a slug that an open entry holds in the target, in another worktree, or on the initiative branch tip. The `ravintio-file-backlog` skill runs it before it reserves an id.
- New `initiative-branch.mjs` holds the branch read that `reserve-id.mjs`, `backlog-uncommitted.mjs`, and `backlog-slug-check.mjs` share.
- `backlog-uncommitted.mjs --apply` reads each file again before it writes. The preview lists each rewrite with its match count. A failed run names the old and new id of each renamed folder.
- The id scripts require `remote.origin.url`, pass `--upload-pack=git-upload-pack`, and print no Unicode format character from a folder name.
- `id-collisions.mjs` rewrites Markdown files only, reads every path as a literal, and requires `--ours` to be `HEAD` or an ancestor of `HEAD`.
- `pipeline-wait.mjs` reads the workflow file with `lstat` and floors the poll at 1 second. `initiative-activate.mjs` counts a dangling symlink as a workflow file.
- `initiative-queue.mjs check` refuses a `--base` value that starts with a dash.

## Why

Two sessions of one run could file one id, and several helper scripts read unsafe input. The backlog entries 0000867, 0000811, 0000775, and 0000777 asked for these fixes. ADR-0401 records the sibling counter decision.

## Deviations

- The design scope read "finishes a failed rewrite on a second run". The security report asked only for a failure line that names the old and new ids, so the design now says that.
- Two suites changed a pin each: `test-0000739-req-001-002-uncommitted-entries.sh` (preview lines) and `test-0000485-req-002-queue-renumbers.sh` (a Markdown fixture). `test-0000164-req-005-file-backlog-skill.sh` pins the new `orc-fb-collisions` text.

## Validation results

- Full suite in a clean clone: 648 feature suites and 19 regression suites passed, 0 failed.
- All 8 requirements verified by execution. No critical or high security finding.

## Skipped phases

None.
