# Google Sheets Apps Script

## Web app attendu

Crée un projet Apps Script lié à ton Google Sheet, puis publie-le comme **Web app**.
L’application Flutter enverra des requêtes JSON à l’URL de déploiement.

### Variables à renseigner dans l’app Flutter
- `webAppUrl` : URL `/exec` du web app Apps Script
- `apiKey` : clé secrète partagée entre Flutter et Apps Script

## Schéma de la feuille

Trois onglets, **une ligne par donnée et par utilisateur Clerk** (`user_id` en première colonne) :
- `progression` : `user_id | email | module | done_at_utc`
- `annotations` : `user_id | email | id | module | anchor | quote | tags | note | updated_at_utc`
- `settings` : `user_id | email | key | value`

Les onglets sont créés automatiquement au premier push.

## Code Apps Script

```javascript
const API_KEY = 'A_REMPLACER_PAR_TA_CLE';

const TABS = {
  progression: ['user_id', 'email', 'module', 'done_at_utc'],
  annotations: ['user_id', 'email', 'id', 'module', 'anchor', 'quote', 'tags', 'note', 'updated_at_utc'],
  settings: ['user_id', 'email', 'key', 'value'],
};

function doPost(e) {
  const body = e && e.postData && e.postData.contents ? JSON.parse(e.postData.contents) : {};
  if (body.apiKey !== API_KEY) return json_({ ok: false, error: 'forbidden' });
  const user = body.user || {};
  if (!user.id) return json_({ ok: false, error: 'missing_user' });

  const ss = SpreadsheetApp.getActiveSpreadsheet();
  if (body.action === 'pull') return json_({ ok: true, snapshot: readSnapshot_(ss, user.id) });
  if (body.action === 'push') {
    writeSnapshot_(ss, user, body.payload || {});
    return json_({ ok: true });
  }
  return json_({ ok: false, error: 'unknown_action' });
}

function readSnapshot_(ss, userId) {
  const progression = rows_(ss, 'progression', userId).map(r => Number(r[2]));
  const annotations = rows_(ss, 'annotations', userId).map(r => ({
    id: r[2], module: Number(r[3]), anchor: r[4], quote: r[5],
    tags: r[6] ? String(r[6]).split('|') : [], note: r[7] || '', updated_at_utc: r[8] || '',
  }));
  const settings = {};
  rows_(ss, 'settings', userId).forEach(r => { settings[r[2]] = parseValue_(r[3]); });
  return { progression, annotations, settings };
}

function writeSnapshot_(ss, user, payload) {
  const now = new Date().toISOString();
  const u = [user.id, user.email || ''];
  replaceRows_(ss, 'progression', user.id,
    (payload.progression || []).map(m => u.concat([m, now])));
  replaceRows_(ss, 'annotations', user.id,
    (payload.annotations || []).map(a => u.concat([
      a.id || '', a.module || '', a.anchor || '', a.quote || '',
      (a.tags || []).join('|'), a.note || '', now])));
  const settings = payload.settings || {};
  replaceRows_(ss, 'settings', user.id,
    Object.keys(settings).map(k => u.concat([k, JSON.stringify(settings[k])])));
}

// Lignes de l’utilisateur (sans l’en-tête).
function rows_(ss, name, userId) {
  const sh = ss.getSheetByName(name);
  if (!sh || sh.getLastRow() < 2) return [];
  return sh.getDataRange().getValues().slice(1).filter(r => String(r[0]) === String(userId));
}

// Remplace uniquement les lignes de cet utilisateur, sans toucher aux autres.
function replaceRows_(ss, name, userId, newRows) {
  const headers = TABS[name];
  let sh = ss.getSheetByName(name) || ss.insertSheet(name);
  if (sh.getLastRow() === 0) sh.getRange(1, 1, 1, headers.length).setValues([headers]);
  const others = sh.getLastRow() < 2 ? [] :
    sh.getDataRange().getValues().slice(1).filter(r => String(r[0]) !== String(userId));
  const all = others.concat(newRows);
  sh.clearContents();
  sh.getRange(1, 1, 1, headers.length).setValues([headers]);
  if (all.length) sh.getRange(2, 1, all.length, headers.length).setValues(all);
}

function parseValue_(value) {
  if (typeof value !== 'string') return value;
  try { return JSON.parse(value); } catch (_) { return value; }
}

function json_(data) {
  return ContentService.createTextOutput(JSON.stringify(data)).setMimeType(ContentService.MimeType.JSON);
}
```

## Procédure
1. Crée le Google Sheet, ouvre Apps Script et colle le code.
2. Remplace `API_KEY` par une clé secrète de ton choix, puis déploie en Web app.
3. Dans le `.env` de l’app : `GOOGLE_SHEETS_WEBAPP_URL` (URL `/exec`) et `GOOGLE_SHEETS_API_KEY` (même clé). Il n’y a plus de champs de saisie dans l’app.
4. Dans le `.env` : `CLERK_PUBLISHABLE_KEY` (clé `pk_...`).

> L’identifiant Clerk envoyé par l’app range les données par utilisateur, mais ne les authentifie pas : la protection reste la clé partagée. Pour une vraie isolation, vérifie le JWT de session Clerk côté serveur.

## Règles de synchro
- L’app reste utilisable hors ligne.
- La synchro pousse d’abord l’état local, puis peut importer la dernière sauvegarde du sheet.
- La restauration doit toujours être confirmée par l’utilisateur avant de remplacer l’état local.
