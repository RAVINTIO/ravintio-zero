# Implement reference: documentation

> Read this file before the P2 documentation pass. The implement `SKILL.md` points here from its `## Documentation` section.

## Documentation

This phase produces the docs, alongside the code they describe.

Per-component artifacts at `src/{component-id}/docs/`:

| Artifact | File |
|---|---|
| Component purpose | `purpose.md` |
| Interface contract | `interface-contract.md` |
| Dependencies | `dependencies.md` |
| Data contract (if it owns data) | `data-contract.md` |
| Risk and scope | `risk.md`, `scope.md` |
| Quirks and tech debt (if any) | `quirks.md`, `tech-debt.md` |
| Test coverage summary | `test-coverage.md` |

Living docs at `docs/` describe the current system state. Update them, do not recreate them, and keep them present-tense. History goes to change records only.

| Living doc | Path | Condition |
|---|---|---|
| Component registry | `docs/component-registry.md` | Always |
| Dependency graph | `docs/dependency-graph.md` | Always |
| Architecture overview | `docs/architecture-overview.md` | Always |
| Decisions index | `docs/decisions-index.md` | Always |
| API index | `docs/api-index.md` | When a component exposes an API |

<!-- rule: docs-impl-manifest --> Before each edit under `docs/`, read the doc's manifest in `docs/manifest/`. Refuse an edit outside its `scope`, and put that content where `out_of_scope` says. State only what is true now, in Simplified Technical English. For a new doc, write the manifest first. Read the matching template before you write a living doc for the first time. If `docs/` is absent, fail with a clear message and do not proceed.

Docs rules:

- Account for every artifact. Produce what is missing, or note a legitimate absence explicitly (for example no data contract when `ownsData: false`).
- Keep cross-references consistent: registry links to each purpose doc, and the dependency graph matches the per-component dependency files.
- Check for drift between spec and implementation: endpoints, glossary terms, component boundaries, data ownership, ADR compliance, and dependency direction. Flag drift, do not silently fix it.
- <!-- rule: oa-impl-iteration-log --> Write the change record at `plan/changelog/{feature-id}-{date}-iteration.md` from `ravintio-zero/templates/iteration-log.template.md`.
- File each deferred item and tech debt row as its own `plan/backlog/{id}-{slug}/entry.md` per `ravintio-zero/templates/backlog-entry.template.md`.

## Docs edit pass before the suite

- <!-- rule: implement-docs-pass-before-suite --> Run this pass after the last requirement is GREEN and before the full suite starts. Then P3 finds its docs already edited and reuses the run.
  - Scope and loop: the same as the `p3-docs-edit-pass` rule in `ravintio-validate-and-accept`. The loop ends when `node ravintio-zero/scripts/prose-check.mjs check --files {changed docs}` exits 0.
  - After the loop, run `node ravintio-zero/scripts/docs-check.mjs check`. Also run each suite that names an edited doc under `ravintio-zero/tests/`, through `run-tests.sh`, as the `implement-affected-tests` rule says. Fix each failure first.
  - If no user-facing doc changed, write `Skipped: docs edit pass (no user-facing doc changed)` in the build log.
