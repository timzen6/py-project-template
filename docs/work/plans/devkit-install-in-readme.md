# Plan: devkit installation as README prerequisite instead of a justfile route

## 1. Goal & Scope

Ensure the template **justfile contains no `install-devkit` route** (devkit is installed once per machine, not once per project), and instead document the installation as a one-liner in `README.md`, directly next to the `gh repo create` command as a prerequisite.

**Out of Scope:**
- Any new route in the `justfile` (including hidden/optional ones).
- Changes to devkit itself or to `devkit repo-setup`.
- Changes to CI, `AGENTS.md`, or `.opencode/commands/`.

## 2. Affected Files

- `README.md` — **modify**: add the installation one-liner to the Quickstart section "Create a new project from this template".
- `justfile` — **no change needed** (verify only): no devkit route exists today; the plan only records as a checkpoint that none is added.

## 3. Implementation Steps & Checkpoints

1. In `README.md`, in the Quickstart block (`### Create a new project from this template`), add a short note above the `gh repo create` code block, e.g.:
   > Requires [devkit](https://github.com/timzen6/devkit) — install once per machine:
   > ```bash
   > uv tool install git+https://github.com/timzen6/devkit.git
   > ```
   Alternatively as the first command inside the same code block, before `gh repo create`.
2. Verify that the existing block with `gh repo create ... && devkit repo-setup` stays unchanged (the devkit call remains there; only the installation moves into the prerequisite).
3. **Checkpoint:** re-read `justfile` and confirm that no route for installing devkit exists or was added.
4. **Checkpoint:** read the rendered README Markdown and check that the code block and prose are formatted cleanly.

## 4. Verification

- `grep -n "devkit" justfile` → no matches (no installation route in the justfile).
- `grep -n "uv tool install" README.md` → exactly one match with `git+https://github.com/timzen6/devkit.git`.
- `uv run just check` passes (README/justfile are not code-relevant, but the check confirms nothing was touched accidentally).
- Manual: read the README rendered on GitHub — the prerequisite is visible directly above the `gh repo create` block.
