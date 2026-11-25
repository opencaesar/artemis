# Artemis Architecture Model

A SysML v2 model of the Architecture Definition Document (ADD) of NASA's Artemis program, organized by the
NASA Systems Engineering Handbook. Notebooks query the model with SPARQL through [Sysmantic](https://github.com/modelware/sysmantic),
and the results are published as HTML.

```
docs/ ──▶ model/ (SysML) ──▶ notebooks/ (SPARQL) ──▶ dashboard/ (HTML)
```

## Quick start

Prerequisites:
- [VS Code](https://code.visualstudio.com) with the Sysmantic extension. If it isn't installed, follow
  [Sysmantic's install instructions](https://github.com/modelware/sysmantic#vs-code-extension).
- Python 3.13

Open this repo in VS Code, then in its terminal:

```sh
python3 -m venv .venv
.venv/bin/pip install -r tools/requirements.txt
.venv/bin/python tools/build.py
open dashboard/index.html
```

## Where things are

| Folder | What it holds | Details |
|---|---|---|
| `docs/` | The source documents: ADD volumes, workbooks, the SE Handbook | [docs/README.md](docs/README.md) |
| `model/` | The SysML model and its SPARQL queries | [model/README.md](model/README.md) |
| `notebooks/` | Analysis notebooks, one per SE process | [notebooks/README.md](notebooks/README.md) |
| `tools/` | The build, the dashboard app, and the one-time docs import | [tools/README.md](tools/README.md) |
| `dashboard/` | Build output (not committed) | |

The model is the source of truth. Change it only with Sysmantic's `update` tool; see
[model/README.md](model/README.md#changing-the-model).
