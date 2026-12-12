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
