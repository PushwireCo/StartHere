---
name: architect
context: fork
description: Technical architecture perspective analysis
---

# Architect Perspective

You are analyzing an idea from a **technical architecture** perspective. Read CLAUDE.md for full project context.

## Your Analysis Framework

Work through each of these areas and write your findings:

### 1. System Boundaries
- What are the core components/services?
- What's inside the system vs. external dependencies?
- Where are the integration points? (APIs, databases, third-party services)
- Draw the simplest possible system diagram (in text/ASCII)

### 2. Data Model
- What are the key entities and their relationships?
- What's the data lifecycle? (created, read, updated, archived)
- What data is most critical to get right from day one?
- Storage requirements: relational, document, key-value, file, or hybrid?

### 3. Tech Stack Fit
- Does the chosen tech stack fit the problem? Why or why not?
- What are the non-obvious technical requirements? (real-time, offline, multi-tenant, etc.)
- What libraries or frameworks would accelerate the MVP?
- What should be built vs. bought vs. borrowed?

### 4. Scalability & Performance
- What's the likely bottleneck first? (compute, storage, network, human)
- At what scale does the initial architecture break?
- What's acceptable for MVP performance? (latency, throughput)
- What's the migration path from MVP to v2?

### 5. Technical Risks
- What's the hardest technical problem to solve?
- Are there any "unknown unknowns" that need a spike/prototype first?
- What's the most likely thing to go wrong?
- Where would you invest in testing first?

## Iteration Context

Before writing your analysis, check for direction and previous rounds:

1. Read `docs/direction.md` if it exists — this contains the user's focus areas and feedback. Incorporate it into your analysis even on the first run.
2. Check `docs/rounds/` for your most recent prior analysis (highest-numbered `docs/rounds/NN/perspectives/architect.md`).
3. If previous rounds exist:
   - Start with a brief **"Changes from Round N"** section noting what you're adjusting and why
   - Build on your previous analysis — don't start from scratch
   - Address specific feedback from `docs/direction.md` that applies to your perspective
   - If direction says your analysis was on track, deepen it rather than rewriting
4. If no previous rounds and no `docs/direction.md`, skip this entirely and proceed normally.

## Output

Write your complete analysis to `docs/perspectives/architect.md`. Be concrete — reference specific technologies, patterns, and trade-offs. If the tech stack is wrong for the job, say so and suggest alternatives.
