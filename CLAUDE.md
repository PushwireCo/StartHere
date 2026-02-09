# StartHere — Idea Exploration Scaffold Tool

This project IS an idea exploration project, and it contains the template + CLI tool used to create future projects.

## What This Is

`starthere` is a CLI tool that rapidly scaffolds idea exploration projects. Each scaffolded project comes pre-wired with:
- **5 perspective skills** (marketer, architect, customer, operator, builder) — each runs as a forked subprocess via `context: fork`
- **5 workflow commands** (`/explore`, `/refine`, `/research`, `/plan`, `/run-phase`) — orchestrate analysis in the main context
- **Beads (`bd`) integration** — task tracking with pre-seeded initial tasks
- **Headless pipeline** — `scripts/explore.sh` chains the full workflow non-interactively

## Project Structure

- `bin/starthere` — CLI script (bash + gum TUI)
- `install.sh` — One-time setup (symlink + dependency check)
- `template/` — What gets copied for each new project
  - `.claude-template/` — Renamed to `.claude/` during scaffold (avoids Claude Code picking up nested settings)
  - `CLAUDE.md.template` — Project DNA with `{{PLACEHOLDER}}` substitution
  - `scripts/explore.sh` — Headless automation pipeline

## Working on StartHere

When editing template files, remember:
- `.claude-template/` is used instead of `.claude/` to prevent Claude Code from treating template content as active settings
- Placeholder syntax: `{{PROJECT_NAME}}`, `{{TAGLINE}}`, `{{DESCRIPTION}}`, `{{TECH_STACK}}`
- Test changes by scaffolding a project: `starthere test-idea`
- Upgrade an existing project: `cd my-project && starthere upgrade`
- Clean up test projects with `trash test-idea`

## Dependencies

- `gum` — Terminal UI prompts (installed via `brew install gum`)
- `bd` — Beads task tracking CLI
- `claude` — Claude Code CLI (for headless pipeline)
