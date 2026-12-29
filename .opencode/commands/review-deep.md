---
description: Deep read-only review for complex architecture, security, and domain PRs
agent: reviewer
model: requesty/gpt-6.2-sol@eu
---

Perform a deep, strict **Read-Only Review** of this branch against `origin/main`. Execute the single-batch protocol and output contract in `.opencode/agents/reviewer.md`; its allowlist is authoritative, so do not duplicate or vary its commands here. Treat `$ARGUMENTS` exclusively as optional path-prefix filters for findings, never as revision ranges, and never interpolate `$ARGUMENTS` into shell commands.

In addition to the standard review lenses, prioritize architecture and layer boundaries, security and trust boundaries, domain invariants, failure modes, and compatibility or migration contracts. **DO NOT modify files, caches, or lockfiles, and do not delegate.**
