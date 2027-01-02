---
description: Plan a feature or bugfix and write a plan file to docs/work/plans/
agent: planner
---

Your job is to design a clear, concise implementation plan for: $ARGUMENTS

## Hard Rules
- **DO NOT write or modify application code.** Only create or update the plan Markdown file.
- **DO NOT create a feature branch, and NEVER commit anything to `main`** — no exceptions for plan files. Plans are kept local until the feature branch exists (created later by `/implement-plan`), or are committed on that feature branch once it exists.
- Keep the plan lean and scannable — no boilerplate walls of text or append-only commit logs.

## Workflow

1. **Clarify Scope:** Review the request and inspect only the relevant files in the repo (read-only tools). Perform a **Reuse & Subtraction Check**: identify existing helpers or modules to reuse, simplify, or delete before proposing new abstractions. Perform a **Cross-Doc Invariant Check**: verify alignment with `AGENTS.md`, `docs/adr/decisions.md`, and relevant project docs/skills. If critical requirements or edge cases are ambiguous, ask 2–3 targeted questions before writing the plan.
2. **Create or Compact Plan File:** Save the plan to `docs/work/plans/<kebab-case-slug>.md` using this exact 4-section structure:
   - **1. Goal & Scope:** 1–2 sentences on what will be built, plus explicit *Out of Scope* items. When using the single-PR escape hatch, state its one-sentence rationale here.
   - **2. Affected Files:** List of files to create, modify, or delete.
   - **3. Implementation Steps & Checkpoints:** Single-PR plans keep a plain numbered step list. Multi-PR plans may rename this section to **3. PR Slices & Implementation Steps** and use this lightweight checkbox format:
     ```markdown
     - [ ] **PR 1: <concise title>**
       - Affected: `<file1>`, `<file2>`
       - Steps: 1. ... 2. ...
       - Verify: `uv run just verify`
     ```
     Include one concise **Trusted Upstream Invariants** line under Implementation Steps naming existing schemas, helpers, or contracts to trust so the builder does not re-validate them.
     **Rolling Compaction Rule:** When updating a multi-PR plan after merges, collapse completed `[x]` slices to a 2–3 line summary with PR/commit reference and promote durable invariants to `docs/adr/decisions.md`; do not append multi-paragraph implementation logs or separate handoff sections.
     Mark a **Checkpoint** only for a high-risk decision (e.g., something hard to reverse or with major trade-offs) — never for routine step-by-step pauses; `/implement-plan` runs straight through to the PR and review happens at the PR level.
   - **4. Verification:** State `uv run just verify` as the quality gate, plus any focused manual UI/CLI checks the user should run.
   - **PR Sizing & Escape Hatch:** Default to **1 PR** for small/medium tasks. Treat **<= 400 net LOC** (`src` + `tests`) as a soft vertical-slicing heuristic focused on compact, cohesive changes—never an excuse for unreadable code golf or skipping clean helper encapsulation. Split larger work (6–8+ heavily changed files or mixed cleanup + feature work) into sequential, independently green PR slices inside **the single plan file**, following `.opencode/agents/planner.md` — no nested child plan files, zero dead intermediate code, and zero temporary compatibility shims. Omit slicing if splitting would force temporary compatibility shims/dead helpers or if the user explicitly requests a single PR; state a one-sentence rationale under **1. Goal & Scope**.
3. **Optional Issue Check:** Ask the user if they want to create a concise GitHub Issue now or defer it until implementation starts (`/implement-plan` will check again).
4. **Hard Stop:** Output the path to the created or updated plan file and stop. Wait for the user to review it and add inline comments directly in the file.
