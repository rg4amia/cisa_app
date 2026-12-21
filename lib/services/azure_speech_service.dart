import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:just_audio/just_audio.dart';

class AzureSpeechConfig {
  const AzureSpeechConfig({
    required this.key,
    required this.url,
    required this.voice,
    required this.format,
  });

  final String key;
  final String url;
  final String voice;
  final String format;

  bool get isValid => key.isNotEmpty && url.isNotEmpty && voice.isNotEmpty && format.isNotEmpty;
}

AzureSpeechConfig get azureSpeechConfig {
  String envValue(String key) {
    try {
      return (dotenv.env[key] ?? '').trim();
    } catch (_) {
      return '';
    }
  }

  return AzureSpeechConfig(
    key: envValue('AZURE_SPEECH_KEY'),
    url: envValue('AZURE_SPEECH_URL'),
    voice: envValue('AZURE_SPEECH_VOIX'),
    format: envValue('AZURE_SPEECH_FORMAT'),
  );
}

class AzureSpeechService {
  AzureSpeechService._();

  static final AzureSpeechService instance = AzureSpeechService._();

  final AudioPlayer _player = AudioPlayer();
  Future<void> _sequence = Future.value();
  String? _currentText;

  bool get isSpeaking => _player.playing;

  Future<void> dispose() async {
    await stop();
    await _player.dispose();
  }

  Future<void> stop() async {
    _currentText = null;
    await _player.stop();
  }

  Future<bool> toggleSpeak({required String text, required String label}) {
    if (_currentText == text && _player.playing) {
      return stop().then((_) => false);
    }
    return speak(text: text, label: label).then((_) => true);
  }

  Future<void> speak({required String text, required String label}) {
    final config = azureSpeechConfig;
    if (!config.isValid) {
      return Future.error(StateError('Azure Speech non configuré (.env).'));
    }
    _currentText = text;
    _sequence = _sequence.then((_) => _speakOnce(config, text, label));
    return _sequence;
  }

  Future<void> _speakOnce(AzureSpeechConfig config, String text, String label) async {
    try {
      var uri = Uri.parse(config.url);
      if (uri.path.isEmpty || uri.path == '/') {
        uri = uri.replace(path: '/cognitiveservices/v1');
      }
      final request = http.Request('POST', uri)
        ..headers.addAll({
          'Ocp-Apim-Subscription-Key': config.key,
          'X-Microsoft-OutputFormat': config.format,
          'Content-Type': 'application/ssml+xml',
          'User-Agent': 'my_cisa',
        })
        ..body = _ssml(config.voice, text);

      final response = await http.Client().send(request);
      final bytes = await response.stream.toBytes();
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw StateError('Azure Speech ${response.statusCode}: ${utf8.decode(bytes, allowMalformed: true)}');
      }
      final mime = _mimeFor(config.format);
      final audioUri = Uri.dataFromBytes(bytes, mimeType: mime);
      await _player.setAudioSource(AudioSource.uri(audioUri));
      await _player.play();
    } catch (error) {
      debugPrint('[AzureSpeech] $label: $error');
      rethrow;
    }
  }

  String _ssml(String voice, String text) => '''
<speak version="1.0" xml:lang="fr-FR" xmlns="http://www.w3.org/2001/10/synthesis">
  <voice name="$voice">
    ${_escape(text)}
  </voice>
</speak>
''';

  String _escape(String input) => input
      .replaceAll('&', '&amp;')
      .replaceAll('<', '&lt;')
      .replaceAll('>', '&gt;')
      .replaceAll('"', '&quot;')
      .replaceAll("'", '&apos;');

  String _mimeFor(String format) {
    final f = format.toLowerCase();
    if (f.contains('ogg')) return 'audio/ogg';
    if (f.contains('webm')) return 'audio/webm';
    if (f.contains('pcm')) return 'audio/wav';
    return 'audio/mpeg';
  }
}

