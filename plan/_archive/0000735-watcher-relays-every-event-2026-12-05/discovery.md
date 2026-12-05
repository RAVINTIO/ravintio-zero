---
title: "Discovery - 0000735-watcher-relays-every-event"
summary: "Raw discovery-pass findings for initiative 0000733 step 2."
---
# Discovery - 0000735-watcher-relays-every-event

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | standard-iterative |
| Detection signal | `src/` beside `plan/_archive/`, the only signal |
| Git pre-flight | Initiative step on `feat/0000735-watcher-relays-every-event`, cut by the driver at `019a7576` |
| Skills inbox | empty |
| Track | light |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md` and `product.yml`): `0.189.0`
- Prior features: 0000643, 0000644, and 0000646 (2026-12-04). Watcher changes came in 0000205, 0000241, 0000354, 0000379, 0000450, and 0000622.
- Constraining rules: `rm-steplog-watch`, `rm-status-events`, and `watch-own-build-log` in `ravintio-zero/standards/roadmap-standards.md`.
- Component map: one component, `ravintio-zero`. `src/ravintio-zero/` and `ravintio-zero/` hold the same watcher.

## Cause of the miss

`ravintio-zero/scripts/initiative-watch.mjs` remembers the count of build log lines it has read. On each pass it reads only the lines after that count. A step that inserts a line above the end of its build log adds no new line after the count.

| Step of 0000613 | Feature | `## Summary` at the end of the log from P0 | Events |
|------|---------|------|------|
| 3 | 0000616 | yes | missed |
| 16 | 0000629 | yes | missed |
| 20 | 0000633 | yes | missed |
| 5 | 0000618 | no | relayed |

Evidence is the first build log commit of each step: `61610eff`, `5a18ecad`, `e2dd69fc`, and `9765baa9`. The list bullet that the entry names is not the cause. Step 5 and step 3 both write bullets.

A second gap exists. Ship moves a step's log to `plan/_archive/{feature-id}-{date}/` in its worktree. The concurrent watcher reads only `plan/current/build-log.md`, so a line added after the move never prints.

## Open signals

- Step 15 of 0000613 (0000628): its archived log holds no `P4 Ship: Blocked:` line, so the exact write that the watcher missed is unreadable.
