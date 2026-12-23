# AGENTS.md — AI Agent Instructions

Reusable conventions for this Python project template. AI agents (OpenCode, and any
other tool reading this file) must follow these rules. Sections are ordered by importance:
behavioral rules first (they apply to every task), then code conventions, then optional
patterns. Downstream projects: extend the **Project-Specific Rules** section at the bottom
instead of editing the generic rules.

Project overview, tech stack, and layout live in [README.md](README.md) — do not
duplicate that content here.

## AI Collaboration & Git Rules

- **Directness:** Skip pleasantries and apologies. Jump straight into the solution. Do not explain basic Python concepts.
- **Read-first strategy:** Gather full context using read-only tools (`read`, `glob`, `grep`, `ls`, `git status/diff/log`) before proposing or executing any file edits or write commands. Exhaust read-only investigation before asking for write permissions.
- **Fail-fast on tools & auth:** If an external CLI, login, or platform command (e.g., `gh`, git remote, cloud auth) fails or hangs, retry at most **once**. If it still fails, stop immediately and ask the user for help instead of looping.
- **Clean bash commands:** The bash tool already runs in the repository root — never prepend `cd <path> &&` to commands. Run allowlisted commands directly (for example, `uv run just verify`) without chaining (`&&`, `;`) or piping through `tail`/`head`.
- **Git hygiene:**
  - Always use **Conventional Commits** (`feat:`, `fix:`, `chore:`, `docs:`, `refactor:`, `test:`).
  - **Never commit directly to `main`.** All work happens on a branch named `<type>/<nr>-<slug>` using `feat/`, `fix/`, or `chore/` and lands via a Pull Request — this includes plan files in `docs/work/plans/`; there is no exception for committing plans to `main`.
  - **Start implementations with `just new-branch <type>/<nr>-<slug>`:** the wrapper delegates to `devkit new-branch <name>`, which requires a clean working tree including untracked files, validates the Git ref, and rejects names that already exist locally or on `origin`. It fetches `origin/main`, creates and checks out the branch from it, then **immediately creates the remote branch** with `git push -u origin <name>`. OpenCode requires confirmation before running the wrapper. Never branch from a stale local `main` or another feature branch.
  - **Stay on the existing branch for follow-ups:** PR review feedback and follow-up fixes for an open PR/issue go on the existing feature branch and are pushed there — never open a second branch for them.
  - Never run blind `git add .` or `git add -A`. Stage modified files explicitly (`git add <file>`).
  - **Never stage or modify** files inside `docs/work/ideas/` unless the user explicitly asks you to.
- **Verify before finishing:** Always run `uv run just verify` after code changes and fix any failures before handing over or opening a PR.

## Core Engineering Conventions

### 1. Polars & Data
- **Mode:** Use **eager execution** (`DataFrame`) by default for readability. Use `LazyFrame` only for `scan_parquet` or heavy aggregations.
- **Style:** Strictly use **method chaining**.
- **Pandas:** Only allowed at the I/O boundary. Convert to Polars immediately.

### 2. Configuration
- Use **pydantic-settings** (`BaseSettings`) in the project-declared settings module (`src/settings.py` by default); downstream repos may replace it with their declared settings module.

### 3. Logging
- Use **loguru**, **initialized once** at the application entrypoint (`src/main.py` / app start script). Import and use the logger everywhere — never reconfigure it inside modules.

### 4. File I/O
- **Atomic writes:** Always write to a `.tmp` file and rename it to the target path.
- **Paths:** Use `pathlib.Path`.

### 5. Documentation
- Keep the project overview, architecture, and setup instructions in **README.md** (single doc source). Reference it from instruction files instead of duplicating content. Living architecture docs live in `docs/` (see `docs/README.md`).

### 6. Code Quality
- **Typing:** Strict type hints everywhere (MyPy `strict = true`).
- **Docstrings (Boy-Scout Rule):** Short docstrings explaining only the *why* and non-obvious edge cases — never redundantly restate input/return types. For non-trivial modules and large test files, include a brief **module-level docstring** (3–5 lines) stating its purpose, key invariants, and main entry point. Apply the **Boy-Scout Rule**: when touching an existing non-trivial file in a PR, add or update its module docstring if missing or stale; do not run standalone repo-wide docstring sweeps.
- **Style:** Keep functions pure where possible; prefer a functional style.
- **KISS & YAGNI:** Don't overengineer. Keep solutions as simple as possible and build only what is actually needed — avoid excessive try/catch blocks and defensive checks; let errors surface. Strive for readability over precautions.
- **Suggest refactorings:** When extending a file makes it noticeably more complex, or functionality gets duplicated, proactively **suggest a refactoring** (extract a function, module, or page) instead of piling on more code.

For optional Streamlit MVC conventions, follow `.opencode/skills/streamlit-mvc/SKILL.md`.

---

## Project-Specific Rules

> **Placeholder for downstream repos.** Add project-specific context here (domain model,
> goal, non-obvious constraints, team conventions). Keep it short — the generic rules above
> stay unchanged. Delete this note once filled in.
