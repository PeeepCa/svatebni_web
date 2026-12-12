const odpocet = document.getElementById('odpocet');
const cil = new Date(odpocet.dataset.date + 'T00:00:00');
function tik() {
  const s = Math.max(0, Math.floor((cil - new Date()) / 1000));
  const hodnoty = {
    dny: Math.floor(s / 86400),
    hodiny: String(Math.floor(s / 3600) % 24).padStart(2, '0'),
    minuty: String(Math.floor(s / 60) % 60).padStart(2, '0'),
    sekundy: String(s % 60).padStart(2, '0')
  };
  for (const u in hodnoty) odpocet.querySelector('[data-unit="' + u + '"]').textContent = hodnoty[u];
}
tik();
setInterval(tik, 1000);

const rsvpForm = document.getElementById('rsvp-form');
const rsvpChyba = document.getElementById('rsvp-chyba');
rsvpForm.addEventListener('submit', (e) => {
  e.preventDefault();
  rsvpChyba.hidden = true;
  if (!rsvpForm.dataset.endpoint) {
    rsvpChyba.textContent = 'Formulář zatím není napojený, zkuste to prosím později.';
    rsvpChyba.hidden = false;
    return;
  }
  const tlacitko = rsvpForm.querySelector('button');
  tlacitko.disabled = true;
  // Google Apps Script web apps nevrací CORS hlavičky, proto no-cors.
  fetch(rsvpForm.dataset.endpoint, { method: 'POST', mode: 'no-cors', body: new URLSearchParams(new FormData(rsvpForm)) })
    .then(() => {
      rsvpForm.hidden = true;
      document.getElementById('rsvp-dekujeme').hidden = false;
    })
    .catch(() => {
      rsvpChyba.textContent = 'Odeslání se nepovedlo, zkuste to prosím znovu.';
      rsvpChyba.hidden = false;
      tlacitko.disabled = false;
    });
});

// Rukopisná slova se při zobrazení "napíšou" zleva doprava.
if (!window.matchMedia('(prefers-reduced-motion: reduce)').matches) {
  const pozorovatel = new IntersectionObserver((zaznamy) => {
    zaznamy.forEach((z) => {
      if (z.isIntersecting) {
        z.target.querySelectorAll('.script').forEach((s) => s.classList.add('kresli'));
        pozorovatel.unobserve(z.target);
      }
    });
  }, { rootMargin: '0px 0px -15% 0px' });
  document.querySelectorAll('.script').forEach((el) => {
    el.classList.add('ceka');
    pozorovatel.observe(el.parentElement);
  });
}
