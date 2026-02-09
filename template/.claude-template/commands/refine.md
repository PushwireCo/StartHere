---
name: refine
description: Iterate on exploration with feedback — archive, redirect, re-analyze
---

# /refine — Iterate on Exploration

Read CLAUDE.md for the project idea context.

> **This command iterates on a previous `/explore` run.** If you haven't run `/explore` yet, do that first.

## Step 1: Prerequisite Check

Verify `docs/synthesis.md` exists and has content. If not, tell the user:

> "No previous exploration found. Run `/explore` first to generate an initial analysis, then use `/refine` to iterate on it."

Stop here if the prerequisite is not met.

## Step 2: Archive Current Round

1. Determine the next round number by checking `docs/rounds/`. If the directory doesn't exist, this is round 1 — the next archive goes to `docs/rounds/01/`.
2. Create `docs/rounds/NN/` (zero-padded, e.g., `01`, `02`, `03`).
3. Copy `docs/synthesis.md` into `docs/rounds/NN/synthesis.md`.
4. Copy the entire `docs/perspectives/` directory into `docs/rounds/NN/perspectives/`.

## Step 3: Capture Direction

The user's feedback drives the iteration. Determine direction from one of these sources (in priority order):

1. **Command arguments** — if the user wrote `/refine this is B2B not B2C, focus on enterprise`, use that as the direction.
2. **Existing `docs/direction.md`** — if it already exists, read it and confirm with the user whether to keep, append, or replace.
3. **Ask the user** — if no direction was provided, ask: "What feedback do you have on the current analysis? What should change?"

Write the direction to `docs/direction.md`. Also copy it into `docs/rounds/NN/direction.md` (this records what feedback triggered the *next* round).

## Step 4: Determine Which Perspectives to Re-run

Parse the direction for explicit perspective names. Examples:
- "re-run marketer and builder" → run only `/marketer` and `/builder`
- "the architect analysis was wrong" → run only `/architect`
- "everything needs to shift to B2B" → run all 5

**Default: re-run all 5 perspectives** if no specific ones are mentioned.

## Step 5: Re-run Selected Perspectives

Invoke only the selected perspective skills. They will detect `docs/direction.md` and `docs/rounds/` automatically and adjust their analysis accordingly (each skill has built-in iteration context handling).

Wait for all selected perspectives to complete before proceeding.

## Step 6: Re-synthesize

Read all current perspective outputs from `docs/perspectives/`, `docs/research.md`, and the previous synthesis from `docs/rounds/NN/synthesis.md`.

Write a new `docs/synthesis.md` with the standard synthesis sections, but add an **Iteration Delta** section at the top:

### Iteration Delta (Round N → N+1)
- **Round:** N+1
- **Direction:** One-sentence summary of the user's feedback
- **What Changed:** Key shifts in the analysis — what moved, what's new
- **What Held:** Conclusions that survived the iteration — these are getting more confident
- **Remaining Concerns:** Open questions or tensions that still need resolution

Then include the full synthesis sections (Overall Assessment, Key Insights, Tensions & Contradictions, Critical Questions, Recommended Next Steps, Risk Summary) — updated to reflect the new direction.

## Step 7: Summary

Print a concise summary:

- Which perspectives were re-run
- The round number (e.g., "Round 2 complete")
- Whether the overall verdict changed (Go/Pivot/Kill)
- Suggest next step: `/refine` again if more iteration needed, or `/plan` if ready to move forward

## Output

Write the updated synthesis to `docs/synthesis.md`. The canonical paths always hold the latest — `/plan` and `/run-phase` will pick it up automatically.
