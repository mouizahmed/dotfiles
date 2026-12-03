---
name: to-spec
description: "Synthesize the current design conversation and codebase context into a concise, testable spec (saved to docs/specs/ or published as an issue if requested). No interview — just synthesis of what was already discussed."
disable-model-invocation: true
argument-hint: "Optional spec filename/slug or 'issue' to publish to the tracker"
---

# To Spec

Turn the current conversation context and codebase understanding into a clean spec. Do **not** re-interview the user; synthesize what is already decided and flag any genuine open questions briefly.

## Process

1. **Ground in the codebase:** Explore relevant modules if you haven't already. Use canonical terms from `GLOSSARY.md` / `GLOSSARY-MAP.md` (if present) and respect existing ADRs.
2. **Confirm test seams:** Propose the seams where the feature will be tested (prefer existing seams and the highest seam that covers the behavior; aim for as few seams as possible). Check briefly with the user if seam placement isn't already settled.
3. **Write the spec** using the template below:
   - Default output: write to `docs/specs/<slug>.md` (so `/implement` and `code-review` can auto-discover it).
   - If the user asked for an issue (or passed `issue`), publish it via `create_issue` or `gh issue create` instead.

## Template

```markdown
# <Feature Title>

## Problem
<1–3 sentences: what problem exists and for whom.>

## Solution
<1–3 sentences: what changes from the user's or caller's perspective.>

## Requirements
<Numbered, concrete, testable requirements and edge cases — phrased so `code-review` can verify each line against a diff.>

1. ...
2. ...

## Implementation Decisions
- Modules and interfaces to add or modify (avoid brittle file paths or full code snippets).
- Key schema, API contract, invariant, or architectural decisions already made.
- *Exception:* if a prototype produced a decision-rich snippet (state machine, reducer, schema, type shape), inline only the decision-rich core and note it came from a prototype.

## Testing Decisions
- Seams to test and what observable behavior makes a good test (external behavior, not internals).
- Prior art in the repo (similar test suites/patterns to follow).

## Out of Scope
- Explicit non-goals and deferred work.
```

Omit empty sections. If any critical ambiguity remains from the conversation, list it under `## Open Questions` at the bottom rather than guessing silently.
