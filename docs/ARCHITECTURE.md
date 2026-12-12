# Architecture

Czech wedding site for Miška a Pepa on GitHub Pages.

## Directory layout
```
index.html             the whole site: one page, Czech, sections with nav anchors
style.css              minimalist black/white look, serif caps + script accents
script.js              countdown to the wedding date
tests/site.sh          offline checks per task: `bash tests/site.sh <name>`
CLAUDE.md, docs/, .claude/, scripts/   agent workflow (template)
```

## Core components
- index.html: all section content.
- style.css: layout, typography, mobile first.
- script.js: countdown from `data-date`, ticks every second.
- tests/site.sh: grep checks per section.

## Data flow
browser -> index.html -> style.css + script.js -> rendered page.
RSVP later: link to Google Form -> Sheet guest list.

## Constraints
- Bash and git only; no other dependencies.
- Git 2.5+ (worktrees).
- Task IDs are `T<n>`; branches are `task/T<n>`; worktrees live in `../wt/`.
- Task lines read `- [ ] T<n>: <task> | files: <paths> | verify: `<cmd>` -> <expected>`; `wt-done.sh` finds them by `T<n>:`.
- Git `user.name` and `user.email` must be set (`wt-done.sh` makes a merge commit).
- Tasks whose `files:` lists overlap never run in parallel.
- docs/TASKS.md is edited only on main.
- Implementers never edit verify commands or their tests unless the task says so.
- Site is plain HTML, CSS and JS: no build step, no framework, no npm.
- All visible text is Czech; `<html lang="cs">`.
- Only external resource: Google Fonts.
- No photos yet; the hero shows names only.
