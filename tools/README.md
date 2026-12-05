# Tools

| File | Purpose |
|---|---|
| `build.py` | Validates the model: `sysmantic check`, failing on any error or warning |
| `import_docs.py` | One-time import of `docs/` into the model, with `docx_reader.py` and `sysml_writer.py` |
| `requirements.txt` | Python packages for the docs import |

## The model check

```sh
python3 tools/build.py
```

It runs `sysmantic check` on the workspace (the repo root; the model is in `model/`) and fails on any error or
warning. `.github/workflows/check.yml` runs it on every push to `main`.

## The docs import

`import_docs.py --overwrite` regenerates `model/` from `docs/`. It was used once to create the model; rerunning
it discards every change made to the model since, so it refuses to run without `--overwrite`. It needs the
packages in `requirements.txt`:

```sh
python3 -m venv .venv
.venv/bin/pip install -r tools/requirements.txt
.venv/bin/python tools/import_docs.py --overwrite
```
