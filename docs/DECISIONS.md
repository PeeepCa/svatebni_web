# Decisions

One line per architecture decision, newest last, written by the architect on main:

`- D<n> (<date>): <decision> | why: <reason> | tasks: T<n>, ...`
- D1 (2026-12-12): guest DB is a private Google Sheet fed by an Apps Script web app | why: repo is public, a static site can't write to GitHub safely | tasks: T7, T8
- D2 (2026-12-12): fonts Bodoni Moda (headings) + WindSong (script), body stays Cormorant Garamond | why: Josef's pick, closest to the inspiration and renders ř/ě | tasks: T11
- D3 (2026-12-12): handwritten words reveal left to right on scroll with CSS clip-path + IntersectionObserver, no library | why: matches the inspiration, plain JS constraint | tasks: T12
- D4 (2026-12-12): reveal uses an animated gradient mask (mask-position), not clip-path | why: clip-path transition didn't animate in Josef's Safari; -webkit-mask is long-supported there | tasks: T13
- D5 (2026-12-12): site is black and white; palette colours only in dress-code swatches | why: Josef's pick after a preview, closer to the inspiration | tasks: T14
