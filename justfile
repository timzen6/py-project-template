set dotenv-load := true
set windows-shell := ["powershell.exe", "-NoLogo", "-Command"]

# Show available commands
default:
    @just --list

# Create and push a new branch from the latest origin/main via devkit
new-branch name:
    devkit new-branch {{name}}

# Run the complete quality gate
verify:
    uv run ruff check .
    uv run ruff format --check .
    uv run mypy --strict src
    uv run pytest -q --tb=short

# Run pre-commit locally on all files
pc:
    uv run pre-commit run --all-files

# Run focused tests (e.g. just test -k foo)
test *args:
    uv run pytest -q --tb=short {{args}}

# Launch the Streamlit app
app:
    uv run streamlit run src/app/00_Startpage.py
