# StartHere Project Memory

## Project Overview
- CLI tool (`bin/starthere`) that scaffolds idea exploration projects
- Template files live in `template/` — `.claude-template/` avoids Claude Code picking up nested settings
- 5 perspective skills (marketer, architect, customer, operator, builder) — all use `context: fork`
- 4 workflow commands (explore, research, plan, run-phase) + now `/refine`
- Placeholder syntax: `{{PROJECT_NAME}}`, `{{TAGLINE}}`, etc.

## Key Patterns
- Skills have frontmatter (name, context, description) then markdown body
- Each skill writes to `docs/perspectives/<name>.md`
- Commands are in `.claude-template/commands/`
- Skills are in `.claude-template/skills/<name>/SKILL.md`
- CLAUDE.md.template has Quick Start section with command listing

## Completed Work
- 2026-02-08: Added `/refine` iteration command (see sessions/2026-02-08.md)
