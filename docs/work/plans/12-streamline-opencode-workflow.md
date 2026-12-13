# Plan: Streamline OpenCode Agent Workflow (Issue #12)

## 1. Goal & Scope

Reduce process overhead in the OpenCode workflow so reviews happen at PR level: branch hygiene with auto-fetch, direct-to-PR execution in `/implement-plan` (plan embedded in the PR body, plan file deleted before opening the PR), permissive edit permissions for the `build` agent, and a new fast-track `/ship` slash command for small tasks.

**Out of Scope:**
- Application code (`src/`, `tests/`) — no changes needed.
- Changes to `main`-protection rulesets or GitHub repo settings (assumed already in place).
- Propagating to downstream repos (`devkit`, `depot-dashboard`) — that happens later via `/sync-template`.
- New bash allowlist entries beyond `git fetch origin main` (e.g. `gh issue create`, `gh pr create` stay `ask`-gated).

## 2. Affected Files

| File | Action |
| :--- | :--- |
| `AGENTS.md` | Modify — add branch-hygiene rules to *AI Collaboration & Git Rules* |
| `opencode.json` | Modify — add `"git fetch origin main": "allow"` to bash permissions; add per-agent `edit`/`write` allow for the `build` agent |
| `.opencode/commands/implement-plan.md` | Modify — run straight through without mid-flight checkpoints; delete plan file + embed plan in `<details>` block in PR body with `Closes #<nr>` |
| `.opencode/commands/plan-feature.md` | Modify — checkpoints only for high-risk decisions, not routine pauses |
| `.opencode/commands/ship.md` | **Create** — new `build`-agent slash command (issue nr or short description → issue → fresh branch from `origin/main` → implement → check/test → commit/push/PR) |
| `README.md` | Modify — list `/ship` alongside `/plan-feature`, `/implement-plan`, `/sync-template` (line 62) |
| `docs/structure.md` | Modify — add `ship` to the `.opencode/commands/` comment (line 14) |
| `docs/README.md` | Modify (consistency) — align plan-lifecycle wording with "delete plan file before opening the PR" (line 20) |

## 3. Implementation Steps & Checkpoints

1. **`AGENTS.md` — branch hygiene rules.** In *AI Collaboration & Git Rules*, add:
   - Always `git fetch origin main` and branch from `origin/main` (`git checkout -b <type>/<nr>-<slug> origin/main`), never from stale local `main` or another feature branch.
   - For PR review feedback / follow-ups on an open PR, stay on the existing feature branch — never open a second branch.
2. **`opencode.json` — permissions.**
   - Add `"git fetch origin main": "allow"` to the `bash` allowlist (near the other `git`/`gh` entries).
   - Add an `agent.build` section granting `edit` (and `write`) permission `"allow"`, so the `build` agent doesn't need per-edit approval; `plan` stays read-only. Validate the exact schema key (`agent` → `build` → `permission`) against the OpenCode config docs, since `python3 -m json.tool` only checks JSON syntax, not schema.
3. **`.opencode/commands/implement-plan.md` — direct-to-PR.** Rewrite the workflow so it runs straight through steps + `uv run just check && uv run just test` and opens the PR without pausing (pause only on genuine blockers / ambiguous requirements / failing checks). In the PR step: delete the plan file from `docs/work/plans/` first (so the PR can be squash-merged immediately), and put the full plan inside a collapsible `<details><summary>Implementation Plan</summary>…</details>` block in the PR body alongside `Closes #<nr>`.
4. **`.opencode/commands/plan-feature.md` — checkpoint policy.** Adjust the plan-structure guidance so **Checkpoints** are only marked for high-risk decisions, not routine step-by-step pauses.
5. **`.opencode/commands/ship.md` — new command.** Create with frontmatter `agent: build` and a description like "Ship a small, well-scoped task end-to-end (docs, minor fix, small refactor)". Body steps: (1) ensure a GitHub Issue exists — use the given `#nr` or `gh issue create` a concise one; (2) `git fetch origin main` + fresh branch from `origin/main`; (3) implement directly, no plan file; (4) `uv run just check && uv run just test`, fix failures; (5) Conventional-Commit with explicit `git add <file>`, push, open PR with `Closes #<nr>` and a brief summary in the body.
6. **Docs mentions.** Add `/ship` to `README.md` (line 62) and `docs/structure.md` (line 14) command lists; update `docs/README.md` line 20 so the plan lifecycle says the plan file is deleted *before* the PR is opened (not in the final PR commit).
7. **Consistency pass.** Re-read all five workflow files end-to-end to confirm they don't contradict each other (branch rules, checkpoint policy, plan deletion timing, permission model).

**Checkpoint:** After steps 1–6, pause for the user to review the diff of the workflow files (especially the new `ship.md` and the `opencode.json` agent-permission schema) before running verification.

## 4. Verification

- `python3 -m json.tool opencode.json > /dev/null` — `opencode.json` is valid JSON.
- `uv run just check` — Ruff + MyPy pass (should be unaffected; docs/config-only change).
- `uv run just test` — test suite passes.
- Manual: open OpenCode and confirm `/ship` appears in the slash-command list next to `/plan-feature`, `/implement-plan`, `/sync-template`.
- Manual: confirm the `build` agent can edit a file without an approval prompt, and that `git fetch origin main` runs without a prompt (while other bash commands still ask).
- Ready for downstream propagation via `/sync-template` to `devkit` and `depot-dashboard`.
