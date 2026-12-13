# Changelog (0000885-refused-writes-and-strict-mode, 13 Dec 2026)

**Feature:** Refused writes and strict mode
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `agent-dispatch-standards.md` holds the rule `ob-dispatch-open-stops`. A dispatching agent reads the build log for an open stop before each dispatch and starts no subagent while one is open. Each skeleton prompt tells the subagent to do the same.
- `hook-enforcement.md` holds the rule `ob-hook-refusal-all-routes`. A refusal covers the Write tool, a heredoc, `tee`, and a redirect, and `/tmp` is no exception.
- The plan rule `plan-guard-bypass-separators` lists the heredoc, `tee`, and temp folder redirect forms for a `gate-write` change.
- The strict banner of `check-orchestrator-presence.mjs` names its cause and says the ack write can change a tracked file. It prints no ack file content.
- ADR-0401 records the banner decision. Two new suites cover the text rules and the banner.
- This step builds backlog entries 0000803, 0000789, and 0000802. Entry 0000769 was already built by 0000842 (ADR-0398) and P0 closed it.

## Why

A subagent wrote and ran a probe script by heredoc after `gate-write` refused a step. The strict banner also fired on a task notification and gave no cause, so a step lost a saved suite run. The chart keeps `strict-mode` able to block, so the step adds clearer text and no quiet path.

## Deviations

- The banner fix does not make `clean-clone-test.mjs` mark the source repo, and it leaves the ack skip in `suite-reuse.mjs` alone. Each widens a guard or a check, which the chart forbids.
- A `/tmp` heredoc write still passes `gate-write`. The brief defers a block.

## Validation results

- Two new suites pass, with 7 and 12 checks. Sixteen impact suites pass.
- The chart row leaves the full suite to CI. The baseline run waited for a suite slot behind other steps.
- Security review: overall risk low, three informational findings.
- `docs-check.mjs check`, `prose-check.mjs check`, `pack-facts.mjs --check`, and `sync-installed.mjs --check` pass.

## Skipped phases

None.
