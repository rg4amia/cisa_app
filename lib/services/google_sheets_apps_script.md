# Google Sheets Apps Script

## Web app attendu

Crée un projet Apps Script lié à ton Google Sheet, puis publie-le comme **Web app**.
L’application Flutter enverra des requêtes JSON à l’URL de déploiement.

### Variables à renseigner dans l’app Flutter
- `webAppUrl` : URL `/exec` du web app Apps Script
- `apiKey` : clé secrète partagée entre Flutter et Apps Script

## Schéma recommandé de la feuille

Crée trois onglets :
- `progression`
- `annotations`
- `settings`

### Onglet `progression`
| module | done_at_utc |
|---|---|
| 1 | 2026-12-18T19:30:00Z |

### Onglet `annotations`
| id | module | anchor | quote | tags | note | updated_at_utc |
|---|---|---|---|---|---|---|

### Onglet `settings`
| key | value |
|---|---|
| themeMode | system |
| fontFamily | Figtree |
| textScale | 1.0 |
| studyDays | [1,2,3,4,5] |

## Code Apps Script

```javascript
const API_KEY = 'A_REMPLACER_PAR_TA_CLE';

function doGet(e) {
  return handleRequest('GET', e, null);
}

function doPost(e) {
  const body = e && e.postData && e.postData.contents ? JSON.parse(e.postData.contents) : {};
  return handleRequest('POST', e, body);
}

function handleRequest(method, e, body) {
  const action = (method === 'GET' ? e.parameter.action : body.action) || '';
  const apiKey = (method === 'GET' ? e.parameter.apiKey : body.apiKey) || '';
  if (apiKey !== API_KEY) {
    return json_({ ok: false, error: 'forbidden' });
  }

  const ss = SpreadsheetApp.getActiveSpreadsheet();
  if (action === 'pull') {
    return json_({ ok: true, snapshot: readSnapshot_(ss) });
  }
  if (action === 'push') {
    writeSnapshot_(ss, body.payload || {});
    return json_({ ok: true });
  }
  return json_({ ok: false, error: 'unknown_action' });
}

function readSnapshot_(ss) {
  return {
    progression: readProgression_(ss),
    annotations: readAnnotations_(ss),
    settings: readSettings_(ss),
  };
}

function writeSnapshot_(ss, payload) {
  writeProgression_(ss, payload.progression || []);
  writeAnnotations_(ss, payload.annotations || []);
  writeSettings_(ss, payload.settings || {});
}

function readProgression_(ss) {
  const sh = ss.getSheetByName('progression');
  if (!sh) return [];
  const values = sh.getDataRange().getValues();
  return values.slice(1).filter(row => row[0]).map(row => Number(row[0]));
}

function writeProgression_(ss, progression) {
  const sh = ensureSheet_(ss, 'progression', ['module', 'done_at_utc']);
  sh.clearContents();
  sh.getRange(1, 1, 1, 2).setValues([['module', 'done_at_utc']]);
  progression.forEach((module, index) => {
    sh.getRange(index + 2, 1, 1, 2).setValues([[module, new Date().toISOString()]]);
  });
}

function readAnnotations_(ss) {
  const sh = ss.getSheetByName('annotations');
  if (!sh) return [];
  const values = sh.getDataRange().getValues();
  return values.slice(1).filter(row => row[0]).map(row => ({
    id: row[0],
    module: Number(row[1]),
    anchor: row[2],
    quote: row[3],
    tags: row[4] ? String(row[4]).split('|') : [],
    note: row[5] || '',
    updated_at_utc: row[6] || '',
  }));
}

function writeAnnotations_(ss, annotations) {
  const sh = ensureSheet_(ss, 'annotations', ['id', 'module', 'anchor', 'quote', 'tags', 'note', 'updated_at_utc']);
  sh.clearContents();
  sh.getRange(1, 1, 1, 7).setValues([['id', 'module', 'anchor', 'quote', 'tags', 'note', 'updated_at_utc']]);
  annotations.forEach((item, index) => {
    sh.getRange(index + 2, 1, 1, 7).setValues([[
      item.id || '',
      item.module || '',
      item.anchor || '',
      item.quote || '',
      (item.tags || []).join('|'),
      item.note || '',
      new Date().toISOString(),
    ]]);
  });
}

function readSettings_(ss) {
  const sh = ss.getSheetByName('settings');
  if (!sh) return {};
  const values = sh.getDataRange().getValues();
  return values.slice(1).reduce((acc, row) => {
    if (row[0]) {
      acc[row[0]] = parseValue_(row[1]);
    }
    return acc;
  }, {});
}

function parseValue_(value) {
  if (typeof value !== 'string') return value;
  try {
    return JSON.parse(value);
  } catch (_) {
    return value;
  }
}

function writeSettings_(ss, settings) {
  const sh = ensureSheet_(ss, 'settings', ['key', 'value']);
  sh.clearContents();
  sh.getRange(1, 1, 1, 2).setValues([['key', 'value']]);
  Object.keys(settings).forEach((key, index) => {
    sh.getRange(index + 2, 1, 1, 2).setValues([[key, JSON.stringify(settings[key])]]);
  });
}

function ensureSheet_(ss, name, headers) {
  let sh = ss.getSheetByName(name);
  if (!sh) sh = ss.insertSheet(name);
  if (sh.getLastRow() === 0) sh.getRange(1, 1, 1, headers.length).setValues([headers]);
  return sh;
}

function json_(data) {
  return ContentService.createTextOutput(JSON.stringify(data)).setMimeType(ContentService.MimeType.JSON);
}
```

## Procédure
1. Crée le Google Sheet.
2. Ouvre Apps Script, colle le code.
3. Remplace `API_KEY` par une clé secrète de ton choix.
4. Déploie en Web app.
5. Copie l’URL `/exec` dans l’écran de connexion de l’app.
6. Renseigne la même clé secrète dans l’app.

## Règles de synchro
- L’app reste utilisable hors ligne.
- La synchro pousse d’abord l’état local, puis peut importer la dernière sauvegarde du sheet.
- La restauration doit toujours être confirmée par l’utilisateur avant de remplacer l’état local.
