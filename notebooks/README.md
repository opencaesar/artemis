# Notebooks

Each notebook covers one SE Handbook process and builds its tables and charts from SPARQL queries in
`model/queries`, run through Sysmantic.

| Notebook | SE Handbook |
|---|---|
| `00_Overview` | 2.1: model overview, method coverage, traceability checks |
| `01_Stakeholder_Expectations` | 4.1: stakeholders, needs → goals → objectives, success criteria, ConOps |
| `02_Technical_Requirements` | 4.2: measures chain, KPPs |
| `03_Logical_Decomposition` | 4.3: functional decomposition, FFBD, requirements allocation sheet |
| `04_Design_Solution` | 4.4: product breakdown structure, element allocation, N² interfaces |
| `05_Technical_Assessment` | App. G, 6.7: technology gaps and readiness |
| `06_Technical_Risk` | 6.4: risk matrix and register |
| `07_Decision_Analysis` | 6.8: decision records |
| `08_Traceability` | 6.2, 6.5: traceability checks, source discrepancies |
| `09_Dashboard` | Runs every query and writes the answers to `dashboard/data.js` for the dashboard app |

## Running them

Open a notebook in VS Code and pick the `.venv` Python as its kernel (VS Code offers to install its Jupyter
extension if needed), or run `.venv/bin/jupyter lab notebooks/`.

Queries go to the repo's Sysmantic server: the one the VS Code extension started, if it is running. Otherwise
one starts automatically, using the `sysmantic` command on the PATH, else the copy carried by the Sysmantic
VS Code extension (set `SYSMANTIC` to use another).

`tools/build.py` runs every notebook and exports it to `dashboard/notebooks/<name>.html`; it does not save
outputs back into the notebooks.

## Writing a cell

```python
df = run('ngo-hierarchy')    # runs model/queries/ngo-hierarchy.rq, shows its description and SPARQL
table(df, narrative=['description'])
```

| Helper | Module | Purpose |
|---|---|---|
| `run(name)` | `admodel.py` | Run a named query and return a DataFrame, showing the query with it |
| `table(df, narrative=…)` | `admodel.py` | Render a table; narrative columns left-aligned, numbers right-aligned |
| `title(id)`, `text(id)`, `attr(id, name)` | `admodel.py` | Look up an element's title, documentation, or attribute |
| `sy.sparql(q)`, `sy.checks()` | `sysmantic_client.py` | Run any SPARQL text; run every traceability check |
