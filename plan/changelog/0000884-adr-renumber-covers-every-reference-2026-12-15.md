# Changelog (0000884-adr-renumber-covers-every-reference, 15 Dec 2026)

**Feature:** ADR renumber covers every reference
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `id-collisions.mjs` rewrites `ADR {id}` as well as `ADR-{id}` on the lines the PR added.
- The command prints `warning: {file}:{line}: still holds {id}` for each added line that still holds an old id.
- The function skips a collision whose PR file the agent already renamed. The command prints `skipped: {kind} {id}`.
- A collision that `git mv` cannot fix prints `unresolved: {kind} {id}: {reason}` as the last line and exits 1.
- `merge-queue.mjs` prints each warning and stops on an unresolved collision before it commits.
- The Colliding ids section of `roadmap-standards.md` lists the new lines. Item 18 of the initiative list in `docs/how-zero-works.md` names the renumber.
- Two new suites pin the changes. ADR-0408 records the design.
- This step builds backlog entry 0000800, and the remaining two parts of entry 0000810.

## Why

Three steps in other repos fixed a renumber by hand. The command printed nothing when it left an id behind or failed on a hand-renamed ADR. A step now sees each id that the renumber missed, skipped, or could not fix.

## Deviations

- Feature 0000623 (commit 2869ec27) already built entry 0000836, so the step builds nothing for it.
- Feature 0000748 (commit 92c7b643) built part of entry 0000810. The step builds the skip and the unresolved line.
- The PR body and an id range outside a file in the tree stay out of scope. The command reads files only.

## Validation results

- 39 affected suites passed, and the two new suites passed.
- `docs-check.mjs check`, `prose-check.mjs check`, `pack-facts.mjs --check`, and `sync-installed.mjs --check` pass.

## Skipped phases

None
