---
name: code-review
description: "Multi-axis code review of a branch, PR, commit range, or uncommitted WIP across Correctness & Risk, Standards & Design, and Spec Fidelity. Use when the user asks to review changes, a branch, a PR, or uncommitted work."
---

# Code Review

Review a diff along three separate axes so one cannot mask another:

1. **Correctness & Risk** — Logic bugs, edge cases, error handling, concurrency/state issues, security/data-loss hazards, and missing test coverage for non-trivial behavior.
2. **Standards & Design** — Conformance to repo conventions (`AGENTS.md`, `CLAUDE.md`, `GLOSSARY.md`, `GLOSSARY-MAP.md`, `CONTRIBUTING.md`, `CODING_STANDARDS.md`) plus the Fowler code-smell baseline below.
3. **Spec Fidelity** *(when a spec/issue exists)* — Missing requirements, scope creep, or behavior diverging from the spec.

Run the active axes in **parallel sub-agents** with fresh contexts so findings don't bleed across axes. For tiny diffs (under ~50 changed lines), evaluate the axes directly in the current thread instead of spawning sub-agents.

## Process

### 1. Resolve the diff target

Determine what to review from the user's request:

- **Explicit ref/range** ("review since `X`"): `git diff <ref>...HEAD` + `git log <ref>..HEAD --oneline`.
- **Feature branch / PR** (no ref given, on a non-default branch with commits): `git diff <default-branch>...HEAD` + `git log <default-branch>..HEAD --oneline`. Include uncommitted changes if present and note that you did.
- **Uncommitted WIP** (explicitly requested, or no branch commits ahead of default branch): `git diff HEAD` (covers staged + unstaged) plus any new untracked source files.

Verify the ref resolves and the diff is non-empty before proceeding.

### 2. Locate the spec (if any)

Check in order:
1. A spec file, PR description, or prompt passed by the user.
2. Issue references in commit messages or branch name (`#123`, `Closes #45`), fetched via `read_issue` or `gh issue view` if available.
3. A matching spec file under `docs/` or `specs/`.

If none exists, skip the **Spec Fidelity** axis and note `No spec provided` in the final report. Do not block on asking unless the user explicitly asked for a spec review.

### 3. Gather repo standards

Find any repo-level standards files (`AGENTS.md`, `CLAUDE.md`, `GLOSSARY.md`, `GLOSSARY-MAP.md`, `CODING_STANDARDS.md`, `CONTRIBUTING.md`).

Always pair them with the **smell baseline** below:
- **Repo overrides:** Documented repo standards always win over the baseline.
- **Judgement calls:** Baseline smells are labelled heuristics ("possible Feature Envy"), never hard violations. Skip anything linters/formatters/typecheckers already enforce.

Smell baseline:
- **Mysterious Name**: identifier doesn't reveal what it does or holds.
- **Duplicated Code**: same logic shape repeated across hunks/files in the change.
- **Feature Envy**: method reaches into another object's data more than its own.
- **Data Clumps**: same fields/params repeatedly passed together (should be one type).
- **Primitive Obsession**: raw string/number standing in for a domain concept.
- **Repeated Switches**: same type/tag dispatch duplicated across sites.
- **Shotgun Surgery**: one logical change forces scattered edits across many files.
- **Divergent Change**: one file/module modified for unrelated reasons.
- **Speculative Generality**: abstractions, flags, or hooks added with no current caller.
- **Message Chains**: deep `a.b().c().d()` traversal leaking internal structure.
- **Middle Man**: wrapper/class that only delegates onward.
- **Refused Bequest**: subclass/implementer ignoring most of what it inherits.

### 4. Run active axes in parallel

Give each sub-agent a fresh context with the exact diff command, commit list, and a strict `<400 words` cap:

- **Correctness & Risk sub-agent:**
  "Inspect the diff (and surrounding code as needed) for: (a) logic bugs, off-by-one/null/boundary edge cases, broken invariants; (b) unhandled errors, partial failures, race conditions, or resource leaks; (c) security, auth, injection, or data-loss risks; (d) non-trivial new behavior lacking tests. Cite `file:line` and classify each finding as **Blocker** or **Risk**. Skip style nitpicks. Under 400 words."

- **Standards & Design sub-agent:**
  Include the standards file paths from Step 3 and paste the full smell baseline.
  "Report per `file:line`: (a) violations of documented repo standards (cite file + rule); (b) baseline smells spotted (name the smell and quote the hunk). Distinguish **Violation** (documented rule) from **Judgement call** (baseline smell). Repo standards override the baseline; skip anything tooling enforces. Under 400 words."

- **Spec Fidelity sub-agent** *(only if a spec was found)*:
  Include the spec path or contents.
  "Report: (a) required items missing or partial; (b) behavior added that wasn't asked for (scope creep); (c) implemented items that diverge from the spec. Quote the spec line and cite `file:line` for each finding. Under 400 words."

### 5. Aggregate

Present each axis under its own heading (`## Correctness & Risk`, `## Standards & Design`, `## Spec Fidelity`) without merging or reranking across axes.

End with a one-line summary giving total findings per axis and the most important issue within each axis (if any).
