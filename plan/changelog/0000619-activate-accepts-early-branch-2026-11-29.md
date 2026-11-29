# Changelog (0000619-activate-accepts-early-branch, 29 Nov 2026)

**Feature:** Activation accepts an early initiative branch
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `initiative-activate.mjs` activates an initiative whose branch already sits on `origin` with no draft. It takes the chart from a draft path the human names, or from the single charted draft in `plan/roadmap/`.
- The script reads the draft before it switches branch. It removes the draft folder with `git rm` only when the branch tracks it.
- The script refuses a path outside the repo root, a symlink, and a draft that is not `charted`.
- The no-draft block now shows the draft-path form.
- The I-A Chart and I-B Activate sections of the roadmap standards describe the early-branch order.
- Two suites cover the script and the standards text, in both test trees.

## Why

The human started initiative 0000041 in claude-code-launcher on 2026-11-27 with the branch first. Activation blocked with `holds no draft to activate` until the chart landed through its own draft PR. Backlog entry 0000612 filed the gap.

## Deviations

- The entry also asks for a command that cuts the empty branch and reserves the id. This run defers it, because `git` and `reserve-id.mjs` do the same work by hand.
- The agent ran units U-1, U-2, and U-3 inline and dispatched no subagent, because each unit is small.

## Validation results

- The two new suites, the two existing activate suites, and the suites that name the roadmap standards pass.

## Skipped phases

None.
