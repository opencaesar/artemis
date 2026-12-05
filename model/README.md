# The model

A SysML v2 model of the ADD. The Sysmantic workspace is the repo root (`sysmantic.toml` there), so VS Code,
agents, the model site and the model check all share one Sysmantic server.

## Layers

| Folder | Contents |
|---|---|
| `method/` | NASA SE Handbook concepts (Need, Goal, Objective, Function, LogicalElement, ProductElement, KPP, Decision, Risk, Discrepancy, …), each annotated with its SE process and handbook section |
| `tailoring/` | ADD kinds, each specializing one method concept (e.g. `ElementClass → LogicalElement`, `DataGap → Risk`), with their attributes |
| `domain/` | Space-exploration vocabulary |
| `content/` | The ADD itself: objectives, use cases, functions, elements, per-phase allocations, gaps, KPPs, decisions, and the discrepancies found in the sources |

## How elements are named

Each content element's ADD ID is its short name and its ADD title is its name:
`part def <'HLS'> 'Human Landing System' :> Element, 'EC-CRT'`. An element with no title is named by
its ID (`<'FN-T-101 L'> 'FN-T-101 L'`). References use the ID (`'HLS'`). Queries find an element by
its ID with `kerml:declaredShortName` and read its title with `kerml:declaredName`. The method,
tailoring and domain definitions, and the Moon Base (`individual part def 'Moon Base'` and its
`individual part moonBase`), have names only.

## How relationships are encoded

- Relationships SysML has are written in SysML's notation: a use case's `satisfy` (an objective) and
  `perform` (a function), `allocate` (a function or step to an element), `#refinement` dependencies
  (objectives to goals to the need), and a concern's `stakeholder` members. The ConOps scenario holds
  its steps as actions, in `first … then …` order, and each phase objective holds its success criteria
  as its own requirements. Technology gaps, like data gaps, are concerns.
- The decomposition workbook's sub-architectures and functional areas are views: each functional
  area is nested in its sub-architecture's view and `expose`s the functions and use cases whose IDs
  place them in it; a sub-architecture exposes only those in none of its areas.
- The others are dependencies tagged with a method relationship kind: `#NeededIn`, `#Enables`, ….
- Links that are a modeling judgment, not stated in the ADD, also carry `#ModelerAsserted` or `#Inferred`.
- Moon Base phases are time slices of the Moon Base, an individual: the one base the phases build up
  (`timeslice part 'PH-1'` in `individual part moonBase : 'Moon Base'`, in order by `first … then …`).
  Each holds what happens in it: a `perform` of each function it needs (marked `@DeclaredUnallocated`
  when the workbook says nothing performs it then), a `part` for each element active in it, and its
  allocations.
- Change `.sysml` files only with Sysmantic's `update` tool, which edits the text and reports the diagnostics it
  added and removed. Then run `check`.
- In VS Code, the Sysmantic extension provides the Sysmantic tools to its agents with no setup.
- Claude Code reads `.mcp.json`, which runs `sysmantic` from the PATH. The extension's copy isn't on the PATH,
  so this also needs the [Sysmantic command line](https://github.com/modelware/sysmantic#command-line); then
  approve the `sysmantic` server when prompted.
- `tools/import_docs.py --overwrite` rebuilds the model from `docs/` and **discards** every change made since.

## Known limitations

- The ADD defines no interfaces, TPMs or technical requirements, so those views are empty by design. Its KPPs state
  quantities in their sentences; the model reads 17 of them as measures of performance: `#mop` attributes of an
  element class, each declared once, which the KPP has as its `subject` and constrains. The ADD ties each KPP to an
  operational domain, not to an element, so the class is inferred from the domain (the subject is marked
  `@Inferred`). Three KPPs state no quantity.
- Technology gaps have empty `trl`/`stateOfTheArt` attributes (see [docs/README.md](../docs/README.md)).
- Sysmantic's `eval:value` returns strings with their quotes and lists as text; the documents' queries strip
  the quotes and match list items as text.
