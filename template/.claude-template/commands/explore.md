---
name: explore
description: Full multi-perspective idea exploration and synthesis
---

# /explore — Full Idea Exploration

> If you've already run `/explore` and want to iterate, use `/refine` instead.

Read CLAUDE.md for the project idea context.

## Orchestration Plan

You are the orchestrator. Your job is to run research, invoke all 5 perspective analyses, then synthesize everything into a clear recommendation.

## Step 0: Capture Direction (if provided)

If the user provided arguments with the command (e.g., `/explore this is B2B SaaS for mid-market`), write those to `docs/direction.md`. This seeds the perspectives with focus areas from the start.

If no arguments were provided, skip this step — the perspectives will run without direction, which is fine for a first pass.

## Step 1: Research (if not already done)

Check if `docs/research.md` exists and has content. If not, run `/research` first to build the information foundation.

## Step 2: Run All Perspectives

Invoke each perspective skill. They will each write their analysis to `docs/perspectives/`:

1. `/marketer` — Target audience, positioning, value prop, growth
2. `/architect` — System boundaries, data model, tech stack, risks
3. `/customer` — Pain severity, adoption friction, aha moment, retention
4. `/operator` — Operational complexity, cost structure, sustainability
5. `/builder` — MVP definition, phases, sequencing, shortcuts

Wait for all perspectives to complete before proceeding.

## Step 3: Synthesize

Read all perspective outputs from `docs/perspectives/` and `docs/research.md`. Write a synthesis document to `docs/synthesis.md` that includes:

### Overall Assessment
- **Verdict:** Go / Pivot / Kill — with a one-sentence justification
- **Confidence Level:** How confident are you in this assessment? What would change it?

### Key Insights (Top 5)
The 5 most important things learned across all perspectives. These should be insights, not summaries.

### Tensions & Contradictions
Where do the perspectives disagree? (e.g., marketing says "easy sell" but customer says "high friction"). These tensions are often where the most important decisions hide.

### Critical Questions
3-5 questions that must be answered before committing to build. For each, suggest how to answer it (prototype, user interview, market test, etc.)

### Recommended Next Steps
An ordered list of what to do next, with the single most important action highlighted.

### Risk Summary
A 2x2 of risks: high/low likelihood vs high/low impact. Focus attention on high-likelihood, high-impact risks.

## Output

Write the synthesis to `docs/synthesis.md`. This is the most important document in the project — make it sharp, opinionated, and actionable.
