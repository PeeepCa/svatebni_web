# Nastavení potvrzení účasti (RSVP)

Odpovědi hostů se ukládají jako řádky do Google tabulky.

1. V Google Drive vytvořte novou Google tabulku s názvem „Svatba – hosté“.
2. V tabulce zvolte **Rozšíření → Apps Script**.
3. Smažte výchozí kód a vložte obsah souboru `apps-script/Code.gs`. Uložte.
4. Klikněte na **Nasadit (Deploy) → Nové nasazení**.
5. Jako typ zvolte **Webová aplikace**. Nastavte **Spustit jako: Já** a **Kdo má přístup: Kdokoli (Anyone)**.
6. Klikněte na Nasadit a povolte oprávnění (přihlášení k účtu, Rozšířené → Přejít na projekt → Povolit).
7. Zkopírujte **URL webové aplikace**.
8. V `index.html` vložte URL do atributu `data-endpoint="..."` u `<form id="rsvp-form">` a změnu commitněte.
9. Vyzkoušejte: odešlete formulář na webu jednou a zkontrolujte, že se v tabulce objevil nový řádek.

## Poznámky

- URL bude veřejně vidět v index.html (repozitář je veřejný), takže na ni může kdokoli něco poslat. Tabulka ale zůstává soukromá: skript běží pod vaším účtem a jen do ní připisuje řádky. Hodnoty začínající na =, +, - nebo @ skript uloží jako text, aby z nich nevznikl vzorec.
- Když skript změníte, použijte **Nasadit → Spravovat nasazení** → upravit (ikona tužky) → **Nová verze**. URL zůstane stejná.
- Tabulka zůstává soukromá, sdílená jen s Miškou a Pepou.
