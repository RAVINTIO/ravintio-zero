# Changelog (0000661-gate-write-bare-root-filename, 30 Nov 2026)

**Feature:** gate-write accepts a bare root filename
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `gate-write` accepts a design path entry with no `/` and a file extension, such as `product.yml`. It matches the file at the repo root only.
- `gate-write` resolves a write target after a `cd` in the same Bash command.
- Two test suites, `test-0000661-req-001-gate-write-bare-root-file.sh` and `test-0000661-req-002-gate-write-path-after-cd.sh`, in both pack trees.
- ADR-0372, and updates to `hook-enforcement.md`, `docs/architecture-overview.md`, and `docs/decisions-index.md`.

## Why

A step that wrote `product.yml` hit a block, because the hook dropped each entry with no slash. A command such as `cd plan/current && cat > story-map.md` also read as a write outside the design. Backlog entry 0000649 asked for both fixes, and the human approved the widening in initiative 0000613.

## Deviations

The plan listed `ravintio-zero/standards/hook-enforcement.md` in a docs unit. A first draft of the bare-entry rule matched the stripped form of `ravintio-zero/`, so `test-gate-write-windows.mjs` failed. The fix marks a bare entry before the slash strip.

Another step took ADR number 0371 first. This run renumbered its ADR to 0372 after the merge from the initiative branch.

## Validation results

- Clean-clone suite: 562 feature suites and 19 regression suites passed.
- Six acceptance criteria verified by running the hook.
- Security review: five Low findings, none open.

## Skipped phases

None.
