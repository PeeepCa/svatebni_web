function doPost(e) {
  var lock = LockService.getScriptLock();
  lock.waitLock(10000);
  var sheet = SpreadsheetApp.getActiveSpreadsheet().getSheets()[0];
  if (sheet.getLastRow() === 0) {
    sheet.appendRow(['Čas', 'Jméno', 'Účast', 'Počet osob', 'Strava a alergie', 'Poznámka']);
  }
  var hodnoty = ['jmeno', 'ucast', 'pocet', 'strava', 'poznamka'].map(function (k) {
    var v = String(e.parameter[k] || '');
    return /^[=+\-@]/.test(v) ? "'" + v : v;
  });
  sheet.appendRow([new Date()].concat(hodnoty));
  lock.releaseLock();
  return ContentService.createTextOutput('ok');
}
