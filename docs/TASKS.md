# Tasks

- [ ] T1: page skeleton (`lang="cs"`, UTF-8, viewport, links style.css and script.js) and tests/site.sh harness with a `skeleton` check | files: index.html, style.css, script.js, tests/site.sh | verify: `bash tests/site.sh skeleton` -> prints PASS, exit 0
- [ ] T2: hero with nav anchors to every section, names "Miška" and "Pepa", "se berou", the wedding date; fonts and black/white palette | files: index.html, style.css, tests/site.sh | verify: `bash tests/site.sh hero` -> prints PASS, exit 0
- [ ] T3: countdown "Do svatby zbývá" with dní/hodin/minut/sekund, date read from `data-date` | files: index.html, style.css, script.js, tests/site.sh | verify: `bash tests/site.sh countdown` -> prints PASS, exit 0
- [ ] T4: section `#detaily`: date, venue and address, day program (harmonogram) | files: index.html, style.css, tests/site.sh | verify: `bash tests/site.sh detaily` -> prints PASS, exit 0
- [ ] T5: sections `#pribeh` (náš příběh) and `#dress-code` | files: index.html, style.css, tests/site.sh | verify: `bash tests/site.sh pribeh` -> prints PASS, exit 0
- [ ] T6: sections `#faq` (časté dotazy) and `#kontakt` | files: index.html, style.css, tests/site.sh | verify: `bash tests/site.sh faq` -> prints PASS, exit 0
- [ ] T7: section `#rsvp` with deadline text and a button linking to an external form URL (placeholder until the form exists) | files: index.html, style.css, tests/site.sh | verify: `bash tests/site.sh rsvp` -> prints PASS, exit 0
- [ ] T8: deploy: enable GitHub Pages from `main` root and check the site answers | files: none | verify: `curl -fsS https://peeepca.github.io/svatebni_web/ | grep -q Miška` -> exit 0
