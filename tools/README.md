# Tools

| File | Purpose |
|---|---|
| `build.py` | Builds `dashboard/` from the model |
| `dashboard_app/` | The dashboard app (HTML, CSS, JavaScript, bundled ECharts) |
| `requirements.txt` | Python packages for the build and the notebooks |
| `import_docs.py` | One-time import of `docs/` into the model, with `docx_reader.py` and `sysml_writer.py` |

## The build

```sh
.venv/bin/python tools/build.py
```

1. Runs `sysmantic check` on the workspace (the repo root, i.e. `model/`) and stops on any error or warning.
2. Executes every notebook and exports each to `dashboard/notebooks/<name>.html`. `09_Dashboard` also writes
   the query answers to `dashboard/data.js`.
3. Copies `dashboard_app/` into `dashboard/`, after checking that every query the app reads by name is in
   `data.js`.

`dashboard/` then depends on nothing outside it.

## The dashboard app

The app renders only the query answers in `data.js`. Its pages follow the SE Handbook's SE engine:

| Page | Views |
|---|---|
| Overview | SE engine populated by the model, traceability health, method coverage |
| Stakeholder Expectations (4.1) | Stakeholders and concerns, NGO hierarchy, mission success criteria, ConOps |
| Technical Requirements (4.2) | Measures chain (MOE → KPP → MOP → TPM → requirement), KPPs by domain and phase |
| Logical Decomposition (4.3) | Functional decomposition, FFBD, trace flow, phase need, requirements allocation sheet |
| Design Solution (4.4) | Product breakdown structure, element presence by phase, allocation to elements, N² interfaces |
| Technical Assessment (App. G) | Technology gaps by priority, technology readiness, information needs |
| Technical Risk (6.4) | Risk matrix, need drivers, risk register |
| Decision Analysis (6.8) | Decision records against Table 6.8-1, decision log |
| Traceability & Quality (6.2, 6.5) | Model validation, traceability checks, allocation coverage, source discrepancies |
| Trace Explorer | Any element's traces up to the need and down to the elements |
| Query Library | Every SPARQL query, with its description and text |

Every card can switch between chart and table, export CSV, and show its SPARQL. **⌘K** searches the model.

`app.js` reads queries by name (`R('…')`, `Q('…')`, `query: '…'`) and uses their columns. The build catches a
missing query name, but not a renamed column.

## Publishing

`.github/workflows/pages.yml` runs `build.py` on every push to `main` and keeps the built `dashboard/` as a
downloadable artifact of the run. Publishing it to GitHub Pages is commented out for now, because the repo is
private; uncomment the lines marked `# Pages` in the workflow to turn it back on.

## The docs import

`import_docs.py --overwrite` regenerates `model/` from `docs/`. It was used once to create the model; rerunning
it discards every change made to the model since, so it refuses to run without `--overwrite`.
