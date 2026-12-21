import 'dart:convert';

import 'package:http/http.dart' as http;

import '../modules/modules/module_annotations.dart';

class GoogleSheetsSyncConfig {
  const GoogleSheetsSyncConfig({required this.webAppUrl, required this.apiKey});

  final String webAppUrl;
  final String apiKey;

  Map<String, dynamic> toJson() => {
        'webAppUrl': webAppUrl,
        'apiKey': apiKey,
      };

  factory GoogleSheetsSyncConfig.fromJson(Map<String, dynamic> json) => GoogleSheetsSyncConfig(
        webAppUrl: (json['webAppUrl'] as String?)?.trim() ?? '',
        apiKey: (json['apiKey'] as String?)?.trim() ?? '',
      );
}

/// Compte Clerk qui identifie les données dans le sheet.
class SyncUser {
  const SyncUser({required this.id, this.email});

  final String id;
  final String? email;

  Map<String, dynamic> toJson() => {'id': id, 'email': email};
}

class GoogleSheetsSyncPayload {
  const GoogleSheetsSyncPayload({
    required this.progression,
    required this.annotations,
    required this.settings,
  });

  final List<int> progression;
  final List<LearnerAnnotation> annotations;
  final Map<String, dynamic> settings;

  Map<String, dynamic> toJson() => {
        'progression': progression,
        'annotations': annotations.map((a) => a.toJson()).toList(),
        'settings': settings,
      };
}

class GoogleSheetsSyncService {
  GoogleSheetsSyncService._();
  static final instance = GoogleSheetsSyncService._();

  GoogleSheetsSyncConfig? _config;
  bool _busy = false;

  bool get isConfigured => _config != null && _config!.webAppUrl.isNotEmpty && _config!.apiKey.isNotEmpty;

  GoogleSheetsSyncConfig? get config => _config;

  void setConfig(GoogleSheetsSyncConfig? config) {
    _config = config;
  }


  /// POSTs [body] as JSON. Apps Script answers a POST with a 302 to the
  /// result; `http.post` does not follow it, so we follow it with a GET.
  Future<http.Response> _post(Map<String, dynamic> body) async {
    final client = http.Client();
    try {
      var response = await client
          .post(
            Uri.parse(_config!.webAppUrl),
            headers: const {'Content-Type': 'application/json'},
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 15));
      var hops = 0;
      while ({301, 302, 303, 307, 308}.contains(response.statusCode) && hops < 5) {
        final location = response.headers['location'];
        if (location == null) break;
        response = await client.get(Uri.parse(location)).timeout(const Duration(seconds: 15));
        hops++;
      }
      if (response.statusCode < 200 || response.statusCode >= 300) {
        final body = response.body;
        final isHtml = body.trimLeft().toLowerCase().startsWith('<!doctype html') || body.contains('<html');
        if (isHtml) {
          throw Exception(
            'Sheets sync failed: ${response.statusCode}. Le web app Apps Script n’est pas accessible publiquement '
            '(Déployer > Gérer les déploiements > Qui a accès : Tout le monde) ou l’URL /exec est incorrecte.',
          );
        }
        final snippet = body.length > 300 ? '${body.substring(0, 300)}…' : body;
        throw Exception('Sheets sync failed: ${response.statusCode} body=$snippet');
      }
      return response;
    } finally {
      client.close();
    }
  }

  Future<void> push(GoogleSheetsSyncPayload payload, SyncUser user) async {
    if (_busy || !isConfigured) return;
    _busy = true;
    try {
      final response = await _post({
        'apiKey': _config!.apiKey,
        'action': 'push',
        'user': user.toJson(),
        'payload': payload.toJson(),
      });
      final decoded = _decode(response.body);
      if (decoded != null && decoded['ok'] == false) {
        throw Exception('Sheets sync refused: ${decoded['error'] ?? 'unknown'}');
      }
    } finally {
      _busy = false;
    }
  }

  /// Returns the server snapshot; the API key travels in the POST body.
  Future<Map<String, dynamic>?> pull(SyncUser user) async {
    if (_busy || !isConfigured) return null;
    _busy = true;
    try {
      final response = await _post({
        'apiKey': _config!.apiKey,
        'action': 'pull',
        'user': user.toJson(),
      });
      return _decode(response.body);
    } finally {
      _busy = false;
    }
  }

  Map<String, dynamic>? _decode(String body) {
    try {
      final decoded = jsonDecode(body);
      return decoded is Map<String, dynamic> ? decoded : null;
    } catch (_) {
      return null;
    }
  }
}
