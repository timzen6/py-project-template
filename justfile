set dotenv-load := true
set windows-shell := ["powershell.exe", "-NoLogo", "-Command"]

# Show available commands
default:
    @just --list

# Run the complete quality gate
verify:
    uv run pre-commit run --all-files
    uv run ruff check .
    uv run ruff format --check .
    uv run mypy --strict src
    uv run pytest

# Launch the Streamlit app
app:
    uv run streamlit run src/app/00_Startpage.py
