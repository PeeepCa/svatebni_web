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
  hero)
    check "index.html links Google Fonts Cormorant Garamond" grep -q 'fonts.googleapis.com[^"]*Cormorant+Garamond' index.html
    check "index.html links Google Fonts Pinyon Script" grep -q 'fonts.googleapis.com[^"]*Pinyon+Script' index.html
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
  *)
    echo "Unknown check: $1" >&2
    exit 2
    ;;
esac
