# Artemis Architecture Model

A SysML v2 model of the Architecture Definition Document (ADD) of NASA's Artemis program, organized by the
NASA Systems Engineering Handbook. Its documents, one Markdown page per SE process, query the model live
with SPARQL through [Sysmantic](https://github.com/modelware/sysmantic); the model site shows them with the model.
The site is published at **[opencaesar.io/artemis](https://opencaesar.io/artemis/)** on every push to `main`.

```
docs/ ──▶ model/ (SysML) ──▶ documents/ (pages with SPARQL queries) ──▶ the model site
```

## Quick start

Prerequisites: [VS Code](https://code.visualstudio.com) with the Sysmantic extension, or the `sysmantic`
command (see [Sysmantic's install instructions](https://github.com/modelware/sysmantic)).

In the repo:

```sh
sysmantic site     # opens the model site on the documents
sysmantic check    # validates the model
```

## Where things are

| Folder | What it holds | Details |
|---|---|---|
| `docs/` | The source documents: ADD volumes, workbooks, the SE Handbook (private, not in the repo) | |
| `model/` | The SysML model | [model/README.md](model/README.md) |
| `documents/` | The documents: a page per SE process, with its SPARQL queries | [documents/README.md](documents/README.md) |
| `tools/` | The model check, and the one-time docs import | [tools/README.md](tools/README.md) |

The model is the source of truth. Change it only with Sysmantic's `update` tool; see
[model/README.md](model/README.md#changing-the-model).
