---
description: Read-only diff review for correctness, complexity, and test quality
agent: reviewer
---

Perform a strict **Read-Only Review** of this branch against `origin/main`. Treat `$ARGUMENTS` only as optional path prefixes used to filter findings; do not accept revision ranges or interpolate `$ARGUMENTS` into shell commands. **DO NOT modify any files, caches, or lockfiles.**

Run non-mutating, cache-disabled static checks in the existing environment and report their status alongside the review:
- `uv run --no-sync ruff check --no-cache --no-fix`
- `uv run --no-sync ruff format --check --no-cache`
- macOS/Linux: `uv run --no-sync mypy --config-file= --no-incremental --cache-dir=/dev/null --strict src`
- Windows: `uv run --no-sync mypy --config-file= --no-incremental --cache-dir=nul --strict src`

MyPy intentionally ignores checkout configuration to avoid loading plugins; this supplemental strict check does not replace CI's project-configured MyPy gate. Do **not** run `pytest` or `uv run just verify` during a read-only review; explicitly note that tests were not re-executed here (covered by build/CI).

## Review Lenses
1. **Correctness & Contracts:** Find real bugs, broken invariants, swallowed errors, and missing behavioral tests for changed logic.
2. **Consolidation & Boundary Leaks:** Look for duplicated logic, architecture or layer-boundary violations defined in `AGENTS.md` or `docs/structure.md`, read paths instantiating write stacks, dead/single-use abstractions, unnecessary parallel paths, or spikes/unnecessary dependencies.
3. **Test Hygiene:** Check for tests without meaningful assertions, leaked filesystem or external state, over-mocking, and unnecessary shared test fixtures.

## Output

- Ignore formatting, naming, and micro-nitpicks under ~15 LOC unless they cause a bug or boundary leak.
- Report at most **7 findings** grouped by severity (`blocker` / `warning` / `simplify`), each with `file:line` and a concrete fix or deletion target.
- If the diff is clean and minimal, state: `Verdict: Approve — no material issues or unnecessary complexity.`
- End with a one-line verdict (`Approve` / `Needs Changes`) and stop.
