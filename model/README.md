# The model

A SysML v2 model of the ADD. The Sysmantic workspace is the repo root (`sysmantic.toml` there), so VS Code,
agents, the model site and the model check all share one Sysmantic server.

## Layers

| Folder | Contents |
|---|---|
| `method/` | NASA SE Handbook concepts (Need, Goal, Objective, Function, LogicalElement, ProductElement, KPP, Decision, Risk, Discrepancy, …), each annotated with its SE process and handbook section |
| `tailoring/` | ADD kinds, each specializing one method concept (e.g. `ElementClass → LogicalElement`, `DataGap → Risk`), with their attributes |
| `content/` | The ADD itself: objectives, use cases, functions, elements, per-phase allocations, gaps, KPPs, decisions; the discrepancies found in the sources (`Discrepancies`), and the links they do not state (`Judgments`) |
| `content/` (read from the prose) | `Strategy`, `OperationalVision`, `Campaigns`, `Glossary`, `Environment` and `Notes` (statements about several elements): what the volumes state in lists and prose; `DocumentScope`, what the ADD says of itself (its volumes, supplements and limitations) (see [tools/extracted](../tools/extracted/README.md)), each element with its source section and quote |

## How elements are named

Each content element's ADD ID is its short name and its ADD title is its name:
`part def <'HLS'> 'Human Landing System' :> Element, 'EC-CRT'`. An element with no title is named by
its ID (`<'FN-T-101 L'> 'FN-T-101 L'`). References use the ID (`'HLS'`). Queries find an element by
its ID with `kerml:declaredShortName` and read its title with `kerml:declaredName`. The method and
tailoring definitions, and the Moon Base (`individual part def 'Moon Base'` and its
`individual part moonBase`), have names only.

Where an element comes from is its `@Source` metadata: the documents, by their titles (`ADD Volume 02 - Moon
Base`, `Lunar Objective Decomposition (2026)`), and the section; what was read from the prose also carries a
short verbatim `quote`. Records the model build makes (discrepancies, judgments) have no source document.

Where the ADD gives an element no ID (a strategic consideration, a domain consideration, a vignette step),
the model gives it one with a prefix of its kind (`SC-`, `DC-`, `VS-`; see
[tools/extracted](../tools/extracted/README.md)); those IDs are the model's, not the ADD's. A phase objective's
strategic considerations and an operational domain's considerations are concerns framed where they belong:
inside the objective, and inside the domain view's viewpoint.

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
- Links the ADD does not state are not in the architecture: each such modeling judgment (a modeler's, one inferred
  from other information, or a reader's) is a `ModelingJudgment` record in `content/Judgments.sysml`, naming what it
  would link and why, for the ADD's owners to confirm or reject.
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

- The ADD defines no TPMs, and states few requirements (those of the Mars decisions). Its KPPs state quantities
  in their sentences; each KPP declares them as its `#mop` attributes and constrains them. The ADD ties each KPP to
  an operational domain, not to an element, so the element class a KPP is about is a modeling judgment, recorded
  in `content/Judgments.sysml`. Three KPPs state no quantity.
- Technology gaps have empty `stateOfTheArt`/`performanceTarget` attributes: the spreadsheet with them is not in the sources (see [docs/README.md](../docs/README.md)).
- Sysmantic's `eval:value` returns strings with their quotes and lists as text; the documents' queries strip
  the quotes and match list items as text.
