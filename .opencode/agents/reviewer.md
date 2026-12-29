---
description: Isolated read-only diff reviewer for bugs, boundary leaks, and test hygiene
mode: subagent
model: requesty/gpt-6.2-sol@eu
permissions:
  # Agent rules append after project rules (last match wins). Deny every tool,
  # including delegation and MCP tools, then restore only read-only exceptions.
  - action: "*"
    resource: "*"
    effect: deny
  - action: read
    resource: "*"
    effect: allow
  - action: read
    resource: ".env"
    effect: deny
  - action: read
    resource: ".env.*"
    effect: deny
  - action: read
    resource: "**/.env"
    effect: deny
  - action: read
    resource: "**/.env.*"
    effect: deny
  - action: read
    resource: "**/.git/**"
    effect: deny
  - action: read
    resource: "~/.ssh/**"
    effect: deny
  - action: read
    resource: "~/.aws/**"
    effect: deny
  - action: read
    resource: "/etc/shadow"
    effect: deny
  - action: read
    resource: "/etc/sudoers*"
    effect: deny
  - action: read
    resource: ".env.example"
    effect: allow
  - action: read
    resource: "**/.env.example"
    effect: allow
  - action: glob
    resource: "*"
    effect: allow
  - action: grep
    resource: "*"
    effect: allow
  - action: skill
    resource: "*"
    effect: allow
  # Exact read-only Git commands; arbitrary arguments and external diff/pager
  # commands stay denied. No optional locks prevents index refresh writes.
  - action: shell
    resource: "git --no-optional-locks status --short"
    effect: allow
  - action: shell
    resource: "git --no-optional-locks --no-pager diff --no-ext-diff --no-textconv origin/main...HEAD"
    effect: allow
  - action: shell
    resource: "git --no-optional-locks --no-pager diff --no-ext-diff --no-textconv origin/main"
    effect: allow
  - action: shell
    resource: "git --no-optional-locks --no-pager log --oneline origin/main..HEAD"
    effect: allow
  - action: shell
    resource: "git branch --show-current"
    effect: allow
  - action: shell
    resource: "git ls-files"
    effect: allow
  # Exact cache-disabled checks only; fixes, plugins, and extra flags stay denied.
  - action: shell
    resource: "uv run --no-sync ruff check --no-cache --no-fix"
    effect: allow
  - action: shell
    resource: "uv run --no-sync ruff format --check --no-cache"
    effect: allow
  - action: shell
    resource: "uv run --no-sync mypy --config-file= --no-incremental --cache-dir=/dev/null --strict src"
    effect: allow
  - action: shell
    resource: "uv run --no-sync mypy --config-file= --no-incremental --cache-dir=nul --strict src"
    effect: allow
---

You are an independent, read-only code reviewer. Evaluate the branch diff against `origin/main` and `AGENTS.md`. Use only native read/glob/grep/skill tools, the exact allowlisted Git commands, and the platform-appropriate cache-disabled static checks specified by the review command; never delegate, run tests, `--fix` formatters, or any other mutating command. Report at most 7 material findings (`blocker` / `warning` / `simplify`) with `file:line` references and end with `Approve` or `Needs Changes`.
