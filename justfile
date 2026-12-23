set dotenv-load := true
set windows-shell := ["powershell.exe", "-NoLogo", "-Command"]

# Show available commands
default:
    @just --list

# Validate, create from the latest origin/main, and immediately push a new branch
# POSIX sh only; this recipe is incompatible with the Windows PowerShell shell.
new-branch $name:
    #!/bin/sh
    set -eu

    if [ -z "$name" ]; then
        echo "error: branch name must not be empty" >&2
        exit 1
    fi

    set +e
    git check-ref-format --branch "$name"
    status=$?
    set -e
    if [ "$status" -ne 0 ]; then
        echo "error: invalid branch name '$name' (git check-ref-format exited $status)" >&2
        exit "$status"
    fi

    status_output=$(git status --porcelain)
    if [ -n "$status_output" ]; then
        echo "error: working tree must be clean, including untracked files" >&2
        exit 1
    fi

    set +e
    git show-ref --verify --quiet "refs/heads/$name"
    status=$?
    set -e
    case "$status" in
        0)
            echo "error: branch '$name' already exists locally" >&2
            exit 1
            ;;
        1)
            ;;
        *)
            echo "error: failed to check local branch '$name' (git show-ref exited $status)" >&2
            exit "$status"
            ;;
    esac

    set +e
    git ls-remote --exit-code --heads origin "refs/heads/$name" >/dev/null
    status=$?
    set -e
    case "$status" in
        0)
            echo "error: branch '$name' already exists on origin" >&2
            exit 1
            ;;
        2)
            ;;
        *)
            echo "error: failed to check remote branch '$name' (git ls-remote exited $status)" >&2
            exit "$status"
            ;;
    esac

    git fetch origin main
    git checkout -b "$name" origin/main
    git push -u origin "$name"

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
