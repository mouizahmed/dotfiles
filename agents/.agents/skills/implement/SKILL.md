---
name: implement
description: "End-to-end implementation workflow for a spec, issue, or feature request: load context, implement with tight verification, checkpoint commits on feature branches, and run the code-review skill before handing back."
disable-model-invocation: true
argument-hint: "Spec path, issue ref, or feature description"
---

# Implement

Execute a spec, issue, or feature end-to-end with verification and self-review.

## Process

### 1. Orient & branch check
- If a spec file path is given, read it in full; if an issue reference is given, fetch it (via `read_issue` or `gh issue view`) and confirm its title/scope before coding. If ambiguous, ask.
- Read the repo's `AGENTS.md` and `GLOSSARY.md` / `GLOSSARY-MAP.md` (if present).
- Check the current git branch. Per global git rules, only auto-commit on feature branches or worktrees — never commit directly to `main`/`master` without asking.

### 2. Implement with tight feedback
- Design around clean seams and interfaces (follow `codebase-design` principles for non-trivial modules).
- Prefer writing or updating tests alongside the code at the right interface seam rather than afterthought unit tests.
- Run typechecking, linting, and targeted tests after each meaningful step — don't wait until the end to discover breakage.
- On feature branches/worktrees, make atomic single-line checkpoint commits after each verified milestone.

### 3. Full verification
- Run the repo's full relevant test suite, typecheck, and build/lint commands before moving to review.

### 4. Self-review with `code-review`
- Load and run the `code-review` skill against the changes (passing the spec/issue if one exists).
- Fix all **Blockers** and clear **Violations** found by the review, re-run verification, and commit the fixes on top (if on a feature branch/worktree).
- Surface any remaining judgement calls or unresolved risks in your final summary.
