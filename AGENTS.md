# AGENTS.md — AI Agent Instructions

Reusable conventions for this Python project template. AI agents must follow these rules.
Downstream projects: extend **Project-Specific Rules** at the bottom instead of editing
generic rules.

Project overview, tech stack, and layout live in [README.md](README.md) — do not duplicate
that content here.

## AI Collaboration & Git Rules

- **Directness:** Skip pleasantries and apologies; jump straight into the solution.
- **Read first:** Exhaust read-only inspection (`read`, `glob`, `grep`, `ls`, `git status/diff/log`) before proposing or executing writes.
- **Fail fast:** If an external CLI or authentication command fails or hangs, retry at most once, then stop and ask the user for help.
- **Clean shell commands:** Run commands from the repository root. Follow tool permission rules and avoid unnecessary chaining or output-piping.
- **Git hygiene:**
  - Use **Conventional Commits** (`feat:`, `fix:`, `chore:`, `docs:`, `refactor:`, `test:`); do not commit directly to `main`.
  - Create branches from fresh `origin/main` with `just new-branch <name>` (the recipe fetches, creates, and pushes the branch via `devkit`). Keep follow-up work on the existing branch and use pull requests.
  - Stage files explicitly; never use `git add .` or `git add -A`.
- **Verify before finishing:** Run `uv run just verify` after code changes and resolve failures before handing over or opening a PR.

## Core Engineering Conventions

### 1. Polars & Data
- **Mode:** Prefer eager `DataFrame` for readability; use `LazyFrame` for scans or heavy aggregations.
- **Style:** Use method chaining.
- **Pandas:** Use only at I/O boundaries and convert to Polars immediately.

### 2. Configuration
- Use **pydantic-settings** (`BaseSettings`) in the project-declared settings module (`src/settings.py` by default); downstream repos may replace it with their declared settings module.

### 3. Logging
- Use **loguru**, **initialized once** at the application entrypoint (`src/main.py` / app start script). Import and use the logger everywhere — never reconfigure it inside modules.

### 4. File I/O
- **Atomic writes:** Always write to a `.tmp` file and rename it to the target path.
- **Paths:** Use `pathlib.Path`.

### 5. Documentation
- Keep the project overview, architecture, and setup instructions in **README.md** (single doc source). Reference it from instruction files instead of duplicating content. Living architecture docs live in `docs/` (see `docs/README.md`).

### 6. Code Quality & Anti-Creep
- **Typing:** Use strict type hints (`mypy --strict`). Keep type-only imports under `if TYPE_CHECKING:`.
- **Docstrings:** Explain only why or non-obvious invariants; do not restate types. Add or update module docstrings when touching non-trivial files, without repo-wide sweeps.
- **Subtraction first:** Before adding code, look for an existing path to reuse or simplify. Prefer deleting or consolidating code over adding wrappers, flags, or parallel abstractions. Avoid overengineering and swallowed errors.
- **Minimal, isolated tests:** Test observable behavior with explicit assertions. Isolate filesystem effects with temporary paths; keep single-use fixtures local rather than growing shared test setup.
- **Documentation:** Keep project overview and setup in [README.md](README.md); put living architecture docs in `docs/`.

For optional Streamlit MVC conventions, follow `.opencode/skills/streamlit-mvc/SKILL.md`.

---

## Project-Specific Rules

> **Placeholder for downstream repos.** Add project-specific context here (domain model,
> goal, non-obvious constraints, team conventions). Keep it short — the generic rules above
> stay unchanged. Delete this note once filled in.
