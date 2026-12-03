---
name: teach
description: Stateful multi-session study tutor for technical study repos (interview prep, DSA, system design, languages). Invoke explicitly to run a study session, generate a focused lesson or drill, or update study progress.
disable-model-invocation: true
argument-hint: "What topic or interview area do you want to study?"
---

# Teach

Run a stateful, multi-session technical study workflow inside a dedicated study repo (e.g. interview prep, algorithms, system design, or a new stack).

Before creating any files, check whether the current directory looks like a study repo (existing `MISSION.md`/`PROGRESS.md`, or clearly a study/prep repo). If it looks like a production code repo, confirm with the user before scaffolding.

## Workspace Layout (create lazily)

Keep the footprint minimal:

- `MISSION.md` — Target bar, timeline, scope, and current focus. If missing, ask a few sharp questions to define it before teaching.
- `PROGRESS.md` — Single running log with three compact sections: **Covered**, **Weak Spots / Mistakes**, and **Review Queue** (for spaced repetition). Update after each session.
- `lessons/NNNN-<slug>.html` — Short interactive HTML lessons/drills (one tightly-scoped concept or pattern per file, clean readable layout, optional shared `./assets/style.css`).
- `reference/<topic>.md` — Compressed cheat sheets (patterns, complexity tables, templates, common traps) designed for fast review.

## Teaching Loop

1. **Orient:** Read `MISSION.md` and `PROGRESS.md`. Pick the next concept in the user's zone of proximal development — either what they asked for, a weak spot due for review, or the next gap toward the mission.
2. **Teach tightly:** Give only the explanation needed to apply the concept. Avoid walls of theory; use concrete examples, invariants, and trade-offs. Verify version-specific or non-obvious facts against primary docs, but don't stall on settled CS fundamentals.
3. **Drill for retention (storage strength > fluency):**
   - Favor active recall (predict output, spot the bug, derive complexity, choose the pattern, write the core logic) over passive reading.
   - Interleave related patterns once basics are covered (e.g. mixing sliding window, two pointers, and monotonic stack) so the user practices *recognition*, not just execution.
   - Give immediate, concrete feedback on why an answer works or fails.
   - For multiple-choice checks in HTML lessons, keep options roughly similar in length and specificity and vary the correct position so formatting doesn't leak the answer.
4. **Compress & log:**
   - Add reusable patterns/templates/traps to `reference/<topic>.md` when a lesson yields something worth reviewing later.
   - Update `PROGRESS.md` with what was covered, any misconceptions or slow spots, and what to revisit next session.

## Rules

- Keep each lesson short and focused on one tangible win.
- If creating an HTML lesson, make it clean and self-contained (or link a single shared `../assets/style.css` once multiple lessons exist) and open it if appropriate, or give the file path.
- Confirm with the user before changing `MISSION.md`.
