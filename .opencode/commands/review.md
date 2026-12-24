---
description: Read-only diff review for correctness, complexity, and test quality
agent: plan
---

Perform a strict **Read-Only Review** of this branch against `origin/main` (or only `$ARGUMENTS` if a path/range is provided; never interpolate `$ARGUMENTS` into shell commands). **DO NOT modify any files.**

Run `uv run just verify` and report its status alongside the review.

## Review Lenses
1. **Correctness & Contracts:** Find real bugs, broken invariants, swallowed errors, and missing behavioral tests for changed logic.
2. **Consolidation & Boundary Leaks:** Look for duplicated logic, leaky module or layer boundaries, dead abstractions, and unnecessary parallel paths.
3. **Test Hygiene:** Check for tests without meaningful assertions, leaked filesystem or external state, over-mocking, and unnecessary shared test fixtures.

## Output

- Ignore formatting, naming, and micro-nitpicks under ~15 LOC unless they cause a bug or boundary leak.
- Report at most **7 findings** grouped by severity (`blocker` / `warning` / `simplify`), each with `file:line` and a concrete fix or deletion target.
- If the diff is clean and minimal, state: `Verdict: Approve — no material issues or unnecessary complexity.`
- End with a one-line verdict (`Approve` / `Needs Changes`) and stop.
