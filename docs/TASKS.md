# Tasks

- [ ] T1: page skeleton (`lang="cs"`, UTF-8, viewport, links style.css and script.js), palette as CSS variables, tests/site.sh harness with a `skeleton` check | files: index.html, style.css, script.js, tests/site.sh | verify: `bash tests/site.sh skeleton` -> prints PASS, exit 0
- [ ] T2: hero with nav anchors to every section, "Miška" and "Pepa", "se berou", "19. června 2027", "GASK Kutná Hora" | files: index.html, style.css, tests/site.sh | verify: `bash tests/site.sh hero` -> prints PASS, exit 0
- [ ] T3: countdown "Do svatby zbývá" with dní/hodin/minut/sekund, date read from `data-date="2027-06-19"` | files: index.html, style.css, script.js, tests/site.sh | verify: `bash tests/site.sh countdown` -> prints PASS, exit 0
- [ ] T4: section `#detaily`: GASK address with map link, day program (harmonogram, placeholder times), getting there and parking, accommodation in Kutná Hora | files: index.html, style.css, tests/site.sh | verify: `bash tests/site.sh detaily` -> prints PASS, exit 0
- [ ] T5: sections `#pribeh` (náš příběh, placeholder text) and `#dress-code` with the five palette swatches (vínová, švestková, olivová, hnědá, prašná modrá) and outfit tips | files: index.html, style.css, tests/site.sh | verify: `bash tests/site.sh dresscode` -> prints PASS, exit 0
- [ ] T6: sections `#faq` (časté dotazy), `#dary` (svatební dary) and `#kontakt` | files: index.html, style.css, tests/site.sh | verify: `bash tests/site.sh faq` -> prints PASS, exit 0
- [ ] T7: `#rsvp` form (jméno, účast ano/ne, počet osob, strava/alergie, poznámka) posting to the URL in `data-endpoint`; shows a thank-you on success | files: index.html, style.css, script.js, tests/site.sh | verify: `bash tests/site.sh rsvp` -> prints PASS, exit 0
- [ ] T8: Google Apps Script that appends each RSVP as a row in the guest Sheet, plus setup steps | files: apps-script/Code.gs, docs/RSVP.md, tests/site.sh | verify: `bash tests/site.sh appsscript` -> prints PASS, exit 0
- [ ] T9: deploy: enable GitHub Pages from `main` root and check the site answers | files: none | verify: `curl -fsS https://peeepca.github.io/svatebni_web/ | grep -q Miška` -> exit 0
