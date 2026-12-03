---
name: cold-email
description: "Write concise, high-signal cold emails and follow-ups for job search, recruiters, hiring managers, and engineers without AI tells or template fluff."
disable-model-invocation: true
argument-hint: "Who you're emailing (recruiter / hiring manager / engineer), company/role, and any context"
---

# Cold Email (Job Search & Technical Outreach)

Write outreach that reads like a sharp engineer reaching out to a peer — never a mass-mailed template or AI-generated pitch.

## Gather Context First

If a resume or portfolio file is present in the workspace (or provided by the user), read it so claims and numbers are exact — never invent metrics or experience.

Identify (use what's given; only ask if critical context is missing):
1. **Recipient & audience:** Recruiter, hiring manager, or IC engineer?
2. **Target:** Company, team, and specific role (or req ID / posting).
3. **Hook:** Why *them* specifically (team's product, tech stack, engineering post, recent launch, open role).
4. **Proof:** 1–2 concrete shipped projects, systems, or outcomes directly relevant to their stack/problem.
5. **Ask:** Referral, quick 10-min chat, or getting your resume in front of the hiring manager.

## Core Writing Rules

- **Peer voice, zero flattery:** Write like a capable colleague, not a supplicant. Skip "I'm a huge fan", "passionate self-starter", and "dream company".
- **Ruthlessly short:** Target **60–110 words** (3–5 short sentences). Every sentence must earn its place.
- **Personalization must connect:** If you can delete the first sentence and the email still makes sense, the personalization is decorative. Tie what you noticed about their team directly to what you've built.
- **Concrete proof over adjectives:** Replace "strong systems background" with one specific artifact ("built X in Go/Rust handling Y"). Link to GitHub, live demo, or resume cleanly.
- **One low-friction CTA:** Make saying yes a 5-second reply ("Open to a quick 10-min chat next week?", "Happy to send my resume if you're the right person for this role?"). Never ask two things at once.
- **No AI tells:** Ban "I hope this email finds you well", "I came across your profile", "delve", "leverage", "synergy", "excited to", "thrilled to", and "it's not X, it's Y".

## Calibrate by Recipient

- **Recruiter:** Lead with the exact role/req ID, 1–2 bullet-tight proof points matching their stated requirements, resume/link, and a direct ask on whether the role is still active / next steps.
- **Hiring Manager:** Lead with a specific observation about their team's problem or product, 1 concrete thing you've shipped that maps to it, and a low-friction ask to connect or share your resume.
- **IC Engineer (networking / referral):** Lead with something genuinely specific they built, wrote, or work on; 1 sentence on your relevant background; ask a focused question or whether they're open to referring if it looks like a fit (zero pressure).

## Subject Lines

- 2–5 words, plain lowercase or sentence case, zero hype or clickbait.
- Good shapes: `<Role> — <Your Name>`, `Quick question on <Team/Project>`, `<Specific stack/project> + <Role>`.

## Follow-Ups

- Wait 4–7 business days; cap at 1–2 follow-ups.
- Keep to 2–3 lines in the same thread. Add one new detail (a recent commit/project/link) or give a clean, zero-guilt out.

## Output

Provide:
1. **Subject** + **Email body** (ready to send, no placeholder brackets left unfilled unless the user didn't supply that fact).
2. If the user asks for options or the hook is uncertain, give at most 2 distinct angles (e.g., direct role pitch vs technical hook) and state which is stronger.
