# Human Exploration Architecture Model

A SysML v2 model of NASA's Architecture Definition Document (ADD), layered on the NASA Systems Engineering
Handbook (SEHB, SP-2016-6105 Rev 2). It is explored through SPARQL queries run by
[Sysmantic](https://github.com/modelware/sysmantic), in analysis notebooks and in an interactive dashboard.

The SysML model is the single source of truth: the notebooks and the dashboard show only the answers to
queries run against it.

```
docs/ ──import_docs.py (once)──▶ model/sysml/*.sysml ──sysmantic check──▶ notebooks/*.ipynb ──▶ dashboard/ (HTML)
                                  ▲ edited with Sysmantic update        runs model/sysml/queries/*.rq
```

## Layout

| Path | Contents |
|---|---|
| `docs/` | Sources: ADD volumes 00–03, the decomposition and data-gap workbooks |
| `method/spec/` | The NASA Systems Engineering Handbook (PDF, and Markdown with images) |
| `model/sysml/` | The model (a Sysmantic workspace): `method/`, `tailoring/`, `domain/` libraries and `content/` |
| `model/sysml/queries/` | The SPARQL query library: analyses and `checks/` (traceability checks) |
| `notebooks/` | Analysis notebooks, one per SE process, plus `09_Dashboard` (writes the dashboard); `sysmantic_client.py` runs queries; `admodel.py` styles results |
| `dashboard_src/` | The dashboard app that `09_Dashboard` copies (HTML, CSS, JS, vendored ECharts) |
| `dashboard/` | Build output: `index.html` (dashboard) and `notebooks/*.html` (notebook exports) |
| `tools/` | `import_docs.py` (one-time docs → SysML import, with `docx_reader.py`, `sysml_writer.py`) and `build.py` (check → notebooks → HTML) |

## Model layers

- **Method**: SEHB concepts (Need, Goal, Objective, Scenario, Function, LogicalElement, ProductElement, KPP,
  Decision, Risk, Discrepancy, …), each annotated with its SE process and handbook section.
- **Tailoring**: ADD kinds, each specializing one method concept (e.g. `ElementClass → LogicalElement`,
  `TechnologyGap → TechnologyNeed`, `DataGap → Risk`), with their attributes.
- **Domain**: space-exploration vocabulary.
- **Content**: the ADD's objectives, use cases, functions, elements, per-phase allocations, gaps, KPPs,
  decisions, and the discrepancies found in the sources.

Relationships are dependencies tagged with a method relationship kind (`#Satisfies`, `#AllocatedTo`, …).
Links that are a modeling judgment, not stated in the ADD, carry `#ModelerAsserted` or `#Inferred`.
Phase-specific allocations live in one package per Moon Base phase (`'Allocations PH-1'`, …).

## Dashboard

Pages follow the SE engine (SEHB Fig 2.1-1) and use the Handbook's own artifacts:

| Page | Views |
|---|---|
| Overview | SE engine populated by the model, traceability health, method coverage |
| Stakeholder Expectations (4.1) | Stakeholders and concerns, NGO hierarchy, mission success criteria, ConOps |
| Technical Requirements (4.2) | Measures chain (MOE → KPP → MOP → TPM → requirement), KPPs by domain and phase |
| Logical Decomposition (4.3) | Functional decomposition, FFBD, trace flow, phase need, logical allocation, requirements allocation sheet |
| Design Solution (4.4) | Product breakdown structure, element presence by phase, allocation to elements, N² interfaces, unallocated functions |
| Technical Assessment (App. G) | Technology gaps by priority, technology readiness, information needs |
| Technical Risk (6.4) | Risk matrix, need drivers, risk register |
| Decision Analysis (6.8) | Decision records against Table 6.8-1, decision log, prioritization decision matrix |
| Traceability & Quality (6.2, 6.5) | Model validation, traceability checks, allocation coverage, source discrepancies |
| Trace Explorer | Any element's traces up to the need and down to the elements |
| Query Library | Every SPARQL query, with its description and text |

Every card has a chart/table toggle, CSV export, and a **SPARQL** button that shows the query behind it.
Press **⌘K** to search the model; click any element to open its details.

## Running

Requires Python 3 and the Sysmantic CLI (`curl -fsSL https://github.com/modelware/sysmantic/releases/latest/download/install.sh | sh`).

```sh
python3 -m venv .venv
.venv/bin/pip install -r requirements.txt
.venv/bin/python tools/build.py      # sysmantic check → execute notebooks → dashboard/ HTML
open dashboard/index.html
```

`build.py` stops if `sysmantic check` reports any error or warning (warnings include unresolved names).
To explore interactively, run `.venv/bin/jupyter lab notebooks/`; to run a query yourself,
`cd model/sysml && sysmantic query @queries/<name>.rq`.

The SysML model is the maintained source: change it only with Sysmantic's `update` tool (MCP), which edits
the files and reports the diagnostics it added and removed. `tools/import_docs.py --overwrite` re-imports the
model from `docs/` and discards those changes. Queries (`.rq`) and notebooks (`.ipynb`) are edited directly.

### Sysmantic for AI agents (MCP)

`.mcp.json` registers Sysmantic's MCP server on `model/sysml` for Claude Code: open the repo in Claude
Code and approve the `sysmantic` server when prompted. It runs `tools/sysmantic-mcp.sh`, which uses the
`sysmantic` command if you have it (on your PATH, in `~/.local/bin`, or carried by the Sysmantic VS Code
extension) and installs it otherwise (macOS and Linux; on Windows, install it yourself). In VS Code, the
Sysmantic extension gives its agents the same tools with no setup.

## Known limitations

- The technology-gap detail spreadsheet (state of the art, targets, priority scores, traces) is not in
  `docs/`; technology gaps carry only rank, bin and title, and their `trl`/`stateOfTheArt` attributes are empty.
- The ADD defines no interfaces, MOPs, TPMs or technical requirements, so those views are empty by design.
- Sysmantic (then Sysight) 0.1.8 notes: a dependency's `{ @Meta { … } }` body is dropped silently (hence the package-per-phase
  encoding); `eval:value` returns strings with their quotes and sequences as text (parsed in `sysmantic_client.py`).

## Publishing

`.github/workflows/pages.yml` runs on every push to `main`: it installs Sysmantic and the Python dependencies,
runs `tools/build.py`, and publishes `dashboard/` (the dashboard and the notebook exports) to GitHub Pages.
