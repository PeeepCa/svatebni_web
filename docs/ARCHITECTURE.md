# Architecture

Czech wedding site for Miška a Pepa (19. 6. 2027, GASK Kutná Hora) on GitHub Pages.

## Directory layout
```
index.html             one Czech page, sections with nav anchors
style.css              minimalist look, wedding palette
script.js              countdown, RSVP form submit
apps-script/Code.gs    Google Apps Script: RSVP -> guest Sheet
tests/site.sh          grep checks: `bash tests/site.sh <name>`
docs/palette.jpg       dress-code palette reference
docs/, .claude/, scripts/   agent workflow
```

## Core components
- script.js: countdown from `data-date`; posts RSVP to `data-endpoint`.
- Guest Sheet (private): the guest database.

## Data flow
RSVP form -> Apps Script -> guest Sheet row.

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
- Palette: cream background, vínová accent; švestková, olivová, hnědá, prašná modrá.
- No guest data in this repo (it is public).
