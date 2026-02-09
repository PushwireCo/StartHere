---
name: run-phase
description: Execute ready tasks from a specific phase
---

# /run-phase — Execute Ready Tasks

Read CLAUDE.md for project context.

## Usage

`/run-phase` or `/run-phase P0` — Specify a phase to filter, or run all ready tasks.

## Process

### 1. Check What's Ready
Run `bd ready` to see available tasks. If a phase was specified (e.g., P0), filter to tasks matching that phase.

### 2. Pick the Next Task
Choose the highest-priority ready task (not blocked by unfinished dependencies). Claim it with `bd claim <id>`.

### 3. Execute
- Read the task description carefully
- Read any referenced docs or code
- Implement the task
- Test your work (run relevant tests, verify output, check behavior)

### 4. Complete
- Close the task with `bd close <id>`
- If the task revealed new work, add it with `bd add`
- If you learned something that changes the plan, note it

### 5. Repeat
Check `bd ready` again. If there are more tasks in the target phase, continue. Stop when:
- No more ready tasks in the phase
- You hit a decision point that needs human input
- The phase is complete

## Guidelines

- One task at a time. Finish what you start.
- If a task is unclear, check `docs/` for context before asking.
- If a task turns out to be much larger than expected, break it into subtasks.
- Commit after each completed task.
- If something goes wrong, update the bead with what you learned before moving on.
