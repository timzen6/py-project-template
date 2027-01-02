set dotenv-load := true
set windows-shell := ["powershell.exe", "-NoLogo", "-Command"]

# Show available commands
default:
    @just --list

# Create and push from origin/main via devkit; export the name rather than interpolating it into shell source.
new-branch $name:
    {{ if os_family() == "windows" { "devkit new-branch \"$env:name\" --base origin/main" } else { "devkit new-branch \"$name\" --base origin/main" } }}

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

# Bundle agent instructions and OpenCode files into a Markdown payload (global devkit CLI)
agent-context:
    devkit context --files AGENTS.md opencode.jsonc .opencode/commands/* .opencode/skills/*/* pyproject.toml .opencode/agents/*

# Launch the Streamlit app
app:
    uv run streamlit run src/app/00_Startpage.py
