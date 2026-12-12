# py-project-template

A Python project template built around [`uv`](https://docs.astral.sh/uv/), Python 3.12,
Ruff, MyPy, Pytest, and an optional Streamlit UI.

## Stack

- **Package & dependency management:** `uv` (`pyproject.toml` + `uv.lock`)
- **Python:** 3.12 (see `.python-version`)
- **Lint & format:** Ruff (`line-length = 100`, rules `E, W, F, I, B, UP, N`)
- **Type checking:** MyPy (`strict = true`)
- **Tests:** Pytest (`tests/`)
- **Task runner:** `just` (see `justfile`)
- **Optional UI:** Streamlit + Plotly (`--extra ui`), MVC skeleton in `src/app/`

## Quickstart

```bash
# Install dependencies (including the optional Streamlit UI)
uv sync --extra ui

# Lint, format check, and type-check
uv run just check

# Run the test suite
uv run just test

# Launch the Streamlit app
uv run just app
```

## Layout

- `src/` — package source (`src.main` CLI entrypoint, `src/app/` Streamlit MVC skeleton: thin page entrypoints like `00_Startpage.py`, pure-Python `logic/`, rendering `views/`, extra pages in `pages/`)
- `tests/` — Pytest suite
- `.github/workflows/ci.yml` — CI quality gate (lint + type-check + tests)
