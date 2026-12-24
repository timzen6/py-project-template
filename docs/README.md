# Documentation

## Areas

| Path | Purpose | Committed? |
| :--- | :--- | :--- |
| `structure.md` | Living architecture & structure reference | ✅ Yes |
| `adr/decisions.md` | Architecture Decision Records (single-file log) | ✅ Yes |
| `work/plans/` | Active feature plans (transient working docs) | ✅ Yes (deleted before the implementing PR is opened) |
| `work/audits/` | Transient local codebase audit snapshots | ❌ No (gitignored) |
| `work/reviews/` | Temporary branch review notes; template sync reports are PR-only | ⚠️ Manual only |
| `work/ideas/` | Raw ideas & scratchpad | ⚠️ Manual only (never auto-staged) |

*Legend:* ✅ Committed by default · ⚠️ Not gitignored, but committed only manually by the user · ❌ Gitignored and local only.

---

## Lifecycle Rules & Conventions

- **Naming:** All Markdown files use `kebab-case` (e.g., `my-feature-plan.md`).
- **Plan lifecycle:** Feature plans in `work/plans/` are created via `/plan-feature` and implemented via `/implement-plan`. Small/medium work defaults to one feature on one branch with one draft PR. Larger work may be split into sequential, independently green PR slices within one plan file; implement one slice per branch and mark only that slice complete. Delete completed single-PR plans, or a multi-PR plan after its final slice, before opening the implementing PR; otherwise preserve the parent plan and remaining unchecked slices. Preserve multi-feature coordination plans until all their features are complete. Promote lasting architectural decisions to `adr/decisions.md`.
- **Audit reports:** `/audit-codebase` writes dated local snapshots to `work/audits/`; these reports are gitignored and must not be committed by agents.
- **Template drift reports:** `/sync-template` presents the Step 1 scan report in the conversation, not as a committed file. Before opening the sync PR, it deletes any existing `work/reviews/template-drift-*.md` file and embeds the full report in the PR body inside a collapsible section.
- **Ideas:** `work/ideas/` is a manual-only scratchpad — AI agents never stage or modify files there unless explicitly asked.
- **Single doc source:** Setup, stack, and layout are documented once in the root `README.md`; reference it instead of duplicating content here.
- **Documentation scope:** `docs/` documents only the *why*, top-level responsibilities, and dependency direction. Do not duplicate schemas or field names, or record fragile data paths that drift easily.
