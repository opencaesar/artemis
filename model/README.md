# The model

A SysML v2 model of the ADD. The Sysmantic workspace is the repo root (`sysmantic.toml` there), so VS Code,
agents, the notebooks and the build all share one Sysmantic server.

## Layers

| Folder | Contents |
|---|---|
| `method/` | NASA SE Handbook concepts (Need, Goal, Objective, Function, LogicalElement, ProductElement, KPP, Decision, Risk, Discrepancy, …), each annotated with its SE process and handbook section |
| `tailoring/` | ADD kinds, each specializing one method concept (e.g. `ElementClass → LogicalElement`, `DataGap → Risk`), with their attributes |
| `domain/` | Space-exploration vocabulary |
| `content/` | The ADD itself: objectives, use cases, functions, elements, per-phase allocations, gaps, KPPs, decisions, and the discrepancies found in the sources |

## How relationships are encoded

- Relationships are dependencies tagged with a method relationship kind: `#Satisfies`, `#AllocatedTo`, ….
- Links that are a modeling judgment, not stated in the ADD, also carry `#ModelerAsserted` or `#Inferred`.
- Phase-specific allocations live in one package per Moon Base phase (`'Allocations PH-1'`, …), because
  Sysmantic drops metadata written inside a dependency's body.

## Queries

`queries/` holds the SPARQL queries the notebooks and the dashboard use; `queries/checks/` holds the
traceability checks. Each file starts with `# title:`, `# sehb:` and `# description:` lines. To run one:

```sh
sysmantic query @model/queries/ngo-hierarchy.rq
```

In VS Code, the Sysmantic query panel saves new queries here, as `.vscode/settings.json` sets
`sysmantic.queriesFolder` to `model/queries`.

The dashboard reads some queries by name, so renaming a query or its columns can break a dashboard card;
the build fails if a name it reads is missing (see [tools/README.md](../tools/README.md#the-dashboard-app)).

## Changing the model

- Change `.sysml` files only with Sysmantic's `update` tool, which edits the text and reports the diagnostics it
  added and removed. Then run `check`.
- In VS Code, the Sysmantic extension provides the Sysmantic tools to its agents with no setup.
- Claude Code reads `.mcp.json`, which runs `sysmantic` from the PATH. The extension's copy isn't on the PATH,
  so this also needs the [Sysmantic command line](https://github.com/modelware/sysmantic#command-line); then
  approve the `sysmantic` server when prompted.
- `tools/import_docs.py --overwrite` rebuilds the model from `docs/` and **discards** every change made since.

## Known limitations

- The ADD defines no interfaces, MOPs, TPMs or technical requirements, so those views are empty by design.
- Technology gaps have empty `trl`/`stateOfTheArt` attributes (see [docs/README.md](../docs/README.md)).
- Sysmantic's `eval:value` returns strings with their quotes and lists as text; `notebooks/sysmantic_client.py`
  parses them.
