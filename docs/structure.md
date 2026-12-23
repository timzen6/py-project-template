# Project Architecture & Structure

This document records stable directory responsibilities and dependency direction.
Project setup, stack, and detailed layout belong in the root `README.md`.

## Top-level responsibilities

- `src/` contains application code.
- `tests/` verifies application behavior and depends on `src/`; application code does not depend on tests.
- `data/` holds local project data and is not an application-code dependency.
- `docs/` records rationale, directory responsibilities, and dependency direction.
- `.opencode/` contains reusable agent commands and configuration.
- `.github/` contains repository automation and collaboration configuration.

## Dependency direction

Keep dependencies flowing from entrypoints and presentation toward application logic. Core logic
must not depend on presentation frameworks, and tests exercise application code without becoming
runtime dependencies.
