function doPost(e) {
  var lock = LockService.getScriptLock();
  lock.waitLock(10000);
  var sheet = SpreadsheetApp.getActiveSpreadsheet().getSheets()[0];
  if (sheet.getLastRow() === 0) {
    sheet.appendRow(['Čas', 'Jméno', 'Účast', 'Počet osob', 'Strava a alergie', 'Poznámka']);
  }
  sheet.appendRow([new Date(), e.parameter.jmeno, e.parameter.ucast, e.parameter.pocet, e.parameter.strava, e.parameter.poznamka]);
  lock.releaseLock();
  return ContentService.createTextOutput('ok');
}
