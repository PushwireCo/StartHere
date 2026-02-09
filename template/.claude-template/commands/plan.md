---
name: plan
description: Convert exploration docs into a beads task plan
---

# /plan — Create Task Plan from Exploration

Read CLAUDE.md for project context.

## Your Task

Read the exploration documents and convert them into a concrete, phased task plan using beads (`bd`).

## Inputs

Read these documents (skip any that don't exist yet):
1. `docs/synthesis.md` — Overall assessment and recommendations
2. `docs/perspectives/builder.md` — Build phases and sequencing
3. `docs/perspectives/architect.md` — Technical architecture decisions
4. `docs/research.md` — Market context and competitive landscape

## Planning Rules

### Phase Structure
Create tasks in phases matching the builder's framework:
- **P0 (Validate):** Quick experiments to test critical assumptions. Should be completable in 1-3 days.
- **P1 (MVP):** Minimum shippable product. 1-2 weeks of work.
- **P2 (Grow):** Features that drive retention and growth.
- **P3 (Scale):** Rebuilds and optimizations for scale.

### Task Quality
Each bead should:
- Be completable in a single focused session (1-4 hours)
- Have a clear definition of done
- Specify any dependencies (what must be done first)
- Include enough context that someone (or Claude) can pick it up cold

### Task Format
Use `bd add` to create each task. The task description should include:
- What to build/do
- Why it matters (link to a specific insight from exploration)
- Definition of done
- Phase label (P0/P1/P2/P3)

## Process

1. Read all available docs
2. Identify the critical path from synthesis + builder perspective
3. Create P0 tasks first (highest priority, smallest scope)
4. Create P1 tasks with dependencies on relevant P0 tasks
5. Sketch P2/P3 tasks (less detail is fine — they'll be refined later)
6. Print a summary of all created tasks with `bd ls`

## Output

After creating all tasks, write a brief plan summary to `docs/plan.md` that shows:
- Total tasks by phase
- Critical path (the must-do sequence)
- Key decision points (where the plan might change based on what you learn)
