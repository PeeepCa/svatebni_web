#!/usr/bin/env bash
# Usage: bash tests/site.sh <name>   (run from repo root)
fail=0
check() {
  local desc="$1"; shift
  if ! "$@" >/dev/null 2>&1; then
    echo "FAIL: $desc"
    fail=1
  fi
}
finish() {
  if [ "$fail" -eq 0 ]; then echo PASS; exit 0; fi
  exit 1
}

case "$1" in
  skeleton)
    check "index.html exists" test -f index.html
    check 'index.html has <html lang="cs">' grep -q '<html lang="cs">' index.html
    check "index.html has meta charset utf-8" grep -qi '<meta charset="utf-8">' index.html
    check "index.html has viewport meta" grep -q '<meta name="viewport"' index.html
    check "index.html links style.css" grep -q '<link rel="stylesheet" href="style.css">' index.html
    check "index.html loads script.js" grep -q '<script src="script.js"' index.html
    check "style.css exists" test -f style.css
    for v in krem vinova svestkova olivova hneda modra; do
      check "style.css defines --$v" grep -q -- "--$v:" style.css
    done
    check "script.js exists" test -f script.js
    finish
    ;;
  foto)
    check "foto.jpg exists" test -f foto.jpg
    check 'index.html has <img class="foto" src="foto.jpg"' grep -q '<img class="foto" src="foto.jpg" alt="[^"]\+"' index.html
    check "style.css lays out #uvod as a grid" grep -q 'grid-template-columns' style.css
    check "style.css styles .foto with object-fit" grep -q 'object-fit: cover' style.css
    finish
    ;;
  hero)
    check "index.html links Google Fonts Cormorant Garamond" grep -q 'fonts.googleapis.com[^"]*Cormorant+Garamond' index.html
    check "index.html links Google Fonts WindSong" grep -q 'fonts.googleapis.com[^"]*WindSong' index.html
    for sel in '^body' '^section' '^h2' '^\.script'; do
      check "style.css has rule $sel" grep -q "$sel" style.css
    done
    check 'index.html has id="uvod"' grep -q 'id="uvod"' index.html
    check "index.html has <nav>" grep -q '<nav' index.html
    for a in detaily pribeh dress-code faq dary rsvp kontakt; do
      check "index.html has href=\"#$a\"" grep -q "href=\"#$a\"" index.html
    done
    for t in "Miška" "Pepa" "se berou" "19. června 2027" "GASK Kutná Hora"; do
      check "index.html has text $t" grep -q "$t" index.html
    done
    finish
    ;;
  countdown)
    check 'index.html has id="odpocet"' grep -q 'id="odpocet"' index.html
    check 'index.html has data-date="2027-06-19"' grep -q 'data-date="2027-06-19"' index.html
    for t in "Do svatby zbývá" "dní" "hodin" "minut" "sekund"; do
      check "index.html has text $t" grep -q "$t" index.html
    done
    for u in dny hodiny minuty sekundy; do
      check "index.html has data-unit=\"$u\"" grep -q "data-unit=\"$u\"" index.html
    done
    check "script.js reads data-date" grep -qE 'data-date|dataset\.date' script.js
    check "script.js uses setInterval" grep -q 'setInterval' script.js
    finish
    ;;
  detaily)
    check 'index.html has id="detaily"' grep -q 'id="detaily"' index.html
    for t in "Barborská 51" "Kutná Hora" "Obřad" "Smíškova" "Kutná Hora město"; do
      check "index.html has text $t" grep -q "$t" index.html
    done
    check "index.html has map link" grep -qE 'mapy\.cz|google\.com/maps' index.html
    for i in program doprava ubytovani; do
      check "index.html has id=\"$i\"" grep -q "id=\"$i\"" index.html
    done
    check "index.html has at least 5 <li" test "$(grep -c '<li' index.html)" -ge 5
    finish
    ;;
  dresscode)
    check 'index.html has id="pribeh"' grep -q 'id="pribeh"' index.html
    check 'index.html has text Náš příběh' grep -q 'Náš příběh' index.html
    check 'index.html has id="dress-code"' grep -q 'id="dress-code"' index.html
    for t in "Vínová" "Švestková" "Olivová" "Hnědá" "Prašná modrá" "bílé"; do
      check "index.html has text $t" grep -q "$t" index.html
    done
    for v in vinova svestkova olivova hneda modra; do
      check "swatch uses var(--$v)" grep -qF "var(--$v)" index.html style.css
    done
    finish
    ;;
  faq)
    check 'index.html has id="faq"' grep -q 'id="faq"' index.html
    check "index.html has at least 4 <details" test "$(grep -c '<details' index.html)" -ge 4
    check 'index.html has id="dary"' grep -q 'id="dary"' index.html
    check "index.html has h2 with Dary/dary" grep -qE '<h2[^>]*>.*[Dd]ary' index.html
    check 'index.html has id="kontakt"' grep -q 'id="kontakt"' index.html
    check 'index.html has href="tel:' grep -q 'href="tel:' index.html
    check 'index.html has href="mailto:' grep -q 'href="mailto:' index.html
    finish
    ;;
  rsvp)
    check 'index.html has form id="rsvp-form"' grep -q '<form[^>]*id="rsvp-form"' index.html
    check "rsvp-form has data-endpoint" grep -q '<form[^>]*data-endpoint=' index.html
    check 'jmeno input is required' grep -qE '<input[^>]*name="jmeno"[^>]*required|<input[^>]*required[^>]*name="jmeno"' index.html
    for v in ano ne; do
      check "ucast radio value=$v" grep -qE "<input[^>]*type=\"radio\"[^>]*name=\"ucast\"[^>]*value=\"$v\"|<input[^>]*name=\"ucast\"[^>]*value=\"$v\"[^>]*type=\"radio\"|<input[^>]*value=\"$v\"[^>]*name=\"ucast\"" index.html
    done
    for n in pocet strava; do
      check "index.html has name=\"$n\"" grep -q "name=\"$n\"" index.html
    done
    check "poznamka is textarea" grep -qE '<textarea[^>]*name="poznamka"' index.html
    check 'rsvp-dekujeme exists and is hidden' grep -qE 'id="rsvp-dekujeme"[^>]*hidden|hidden[^>]*id="rsvp-dekujeme"' index.html
    check 'index.html has id="rsvp"' grep -q 'id="rsvp"' index.html
    r=$(grep -n 'id="rsvp"' index.html | head -1 | cut -d: -f1)
    k=$(grep -n 'id="kontakt"' index.html | head -1 | cut -d: -f1)
    check "#rsvp appears before #kontakt" test -n "$r" -a -n "$k" -a "${r:-0}" -lt "${k:-0}"
    for t in 'dataset.endpoint' 'fetch(' 'rsvp-dekujeme'; do
      check "script.js contains $t" grep -qF "$t" script.js
    done
    if command -v node >/dev/null 2>&1; then
      check "node --check script.js" node --check script.js
    fi
    finish
    ;;
  appsscript)
    check "apps-script/Code.gs exists" test -f apps-script/Code.gs
    check "Code.gs has doPost(e)" grep -qF 'function doPost(e)' apps-script/Code.gs
    check "Code.gs uses appendRow(" grep -qF 'appendRow(' apps-script/Code.gs
    for f in jmeno ucast pocet strava poznamka; do
      check "Code.gs has field $f" grep -q "$f" apps-script/Code.gs
    done
    check "Code.gs has no spreadsheet id url" bash -c '! grep -q "spreadsheets/d/" apps-script/Code.gs'
    check "docs/RSVP.md exists" test -f docs/RSVP.md
    check "RSVP.md mentions Nasadit or Deploy" grep -qE 'Nasadit|Deploy' docs/RSVP.md
    check "RSVP.md mentions data-endpoint" grep -q 'data-endpoint' docs/RSVP.md
    check "RSVP.md mentions Anyone or Kdokoli" grep -qE 'Anyone|Kdokoli' docs/RSVP.md
    check "Code.gs neutralises formulas (prefixes ' to values starting with = + - @)" grep -qF '/^[=+\-@]/' apps-script/Code.gs
    finish
    ;;
  fonts)
    check "fonts link has Bodoni+Moda" grep -q 'fonts.googleapis.com[^"]*Bodoni+Moda' index.html
    check "fonts link has WindSong" grep -q 'fonts.googleapis.com[^"]*WindSong' index.html
    check "index.html has no Pinyon" bash -c '! grep -q Pinyon index.html'
    check "style.css has no Pinyon" bash -c '! grep -q Pinyon style.css'
    check ".script uses WindSong" grep -qE "^\.script \{[^}]*WindSong" style.css
    check "h1, h2, h3 rule uses Bodoni Moda" bash -c "grep -E '^h1, h2, h3' style.css | grep -q 'Bodoni Moda'"
    finish
    ;;
  kontakt)
    check ".kontakty keeps auto side margins" grep -qE "^\.kontakty \{[^}]*margin: 1\.5rem auto;" style.css
    finish
    ;;
  animace)
    check "script.js uses IntersectionObserver" grep -q 'IntersectionObserver' script.js
    check "script.js selects .script words" grep -qE "querySelectorAll\(['\"]\.script['\"]\)" script.js
    check "style.css has prefers-reduced-motion" grep -q 'prefers-reduced-motion' style.css
    check "style.css uses -webkit-mask-image (Safari)" grep -q -- '-webkit-mask-image' style.css
    check "style.css uses unprefixed mask-image" grep -qE '(^|[^-])mask-image' style.css
    check "style.css transitions mask-position" grep -qE 'transition:[^;]*mask-position' style.css
    check "style.css no longer animates clip-path" bash -c '! grep -q "clip-path" style.css'
    if command -v node >/dev/null 2>&1; then
      check "script.js passes node --check" node --check script.js
    fi
    finish
    ;;
  cernobila)
    for v in "pozadi: #fff" "popredi: #111" "linka: #666" "pas: #f4f4f4"; do
      check "style.css defines --$v" grep -qiF -- "--$v" style.css
    done
    for v in krem text vinova svestkova; do
      check "style.css no longer uses var(--$v)" bash -c "! grep -q 'var(--$v)' style.css"
    done
    check "style.css no longer uses the cream band #E8DFD4" bash -c "! grep -qi 'E8DFD4' style.css"
    check "dress-code swatches still use the palette" grep -q 'var(--vinova)' index.html
    finish
    ;;
  *)
    echo "Unknown check: $1" >&2
    exit 2
    ;;
esac
