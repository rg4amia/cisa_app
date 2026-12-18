import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../services/google_sheets_sync_service.dart';
import '../modules/module_annotations.dart';
import '../progress/progress_controller.dart';
import '../settings/settings_controller.dart';

class SyncController extends GetxController {
  static const _urlKey = 'google_sheets_webapp_url';
  static const _apiKeyKey = 'google_sheets_api_key';

  final webAppUrl = ''.obs;
  final apiKey = ''.obs;
  final isConnected = false.obs;
  final isSyncing = false.obs;
  final lastError = RxnString();
  final lastSyncedAt = Rxn<DateTime>();

  @override
  void onInit() {
    super.onInit();
    _load();
  }

  Future<void> configure({required String webAppUrl, required String apiKey}) async {
    this.webAppUrl.value = webAppUrl.trim();
    this.apiKey.value = apiKey.trim();
    isConnected.value = this.webAppUrl.value.isNotEmpty && this.apiKey.value.isNotEmpty;
    GoogleSheetsSyncService.instance.setConfig(
      isConnected.value
          ? GoogleSheetsSyncConfig(webAppUrl: this.webAppUrl.value, apiKey: this.apiKey.value)
          : null,
    );
    await _save();
  }

  Future<void> disconnect() async {
    webAppUrl.value = '';
    apiKey.value = '';
    isConnected.value = false;
    GoogleSheetsSyncService.instance.setConfig(null);
    await _save();
  }

  Future<void> syncNow() async {
    if (!isConnected.value) {
      lastError.value = 'Connecte d’abord le web app Apps Script.';
      return;
    }
    isSyncing.value = true;
    lastError.value = null;
    try {
      final progress = Get.find<ProgressController>();
      final annotations = Get.find<ModuleAnnotationController>();
      final settings = Get.find<SettingsController>();
      await GoogleSheetsSyncService.instance.push(
        GoogleSheetsSyncPayload(
          progression: progress.completed.toList()..sort(),
          annotations: annotations.annotations.toList(),
          settings: {
            'themeMode': settings.themeMode.value.name,
            'fontFamily': settings.fontFamily.value,
            'textScale': settings.textScale.value,
            'studyDays': settings.studyDays.toList()..sort(),
            'reminderEnabled': settings.reminderEnabled.value,
            'reminderMinutes': settings.reminderTime.value.hour * 60 + settings.reminderTime.value.minute,
          },
        ),
      );
      lastSyncedAt.value = DateTime.now().toUtc();
    } catch (e) {
      lastError.value = e.toString();
    } finally {
      isSyncing.value = false;
    }
  }

  Future<void> importSnapshot() async {
    if (!isConnected.value) {
      lastError.value = 'Connecte d’abord le web app Apps Script.';
      return;
    }
    isSyncing.value = true;
    lastError.value = null;
    try {
      final response = await GoogleSheetsSyncService.instance.pull();
      if (response == null) throw Exception('Réponse invalide du serveur.');
      if (response['ok'] == false || response['error'] != null) {
        throw Exception('Import refusé : ${response['error'] ?? 'erreur serveur'}');
      }
      final payload = response['snapshot'];
      if (payload is! Map) throw Exception('Aucune sauvegarde trouvée sur le serveur.');
      final data = Map<String, dynamic>.from(payload);

      // Parse everything first so a bad row cannot leave data half-replaced.
      List<int>? newProgress;
      if (data['progression'] is List) {
        newProgress = (data['progression'] as List).whereType<num>().map((e) => e.toInt()).toList();
      }
      List<LearnerAnnotation>? newAnnotations;
      if (data['annotations'] is List) {
        newAnnotations = (data['annotations'] as List)
            .whereType<Map>()
            .map((item) => LearnerAnnotation.fromJson(Map<String, dynamic>.from(item)))
            .toList();
      }
      final newSettings = data['settings'] is Map ? Map<String, dynamic>.from(data['settings'] as Map) : null;
      if (newProgress == null && newAnnotations == null && newSettings == null) {
        throw Exception('La sauvegarde est vide, import annulé.');
      }

      final progress = Get.find<ProgressController>();
      final annotations = Get.find<ModuleAnnotationController>();
      final settings = Get.find<SettingsController>();
      if (newProgress != null) await progress.replaceAll(newProgress);
      if (newAnnotations != null) await annotations.replaceAll(newAnnotations);
      if (newSettings != null) await settings.applySnapshot(newSettings);
      lastSyncedAt.value = DateTime.now().toUtc();
    } catch (e) {
      lastError.value = e.toString();
    } finally {
      isSyncing.value = false;
    }
  }

  Future<void> _save() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_urlKey, webAppUrl.value);
      await prefs.setString(_apiKeyKey, apiKey.value);
    } catch (_) {}
  }

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final envUrl = dotenv.env['GOOGLE_SHEETS_WEBAPP_URL'] ?? '';
      final envKey = dotenv.env['GOOGLE_SHEETS_API_KEY'] ?? '';
      final savedUrl = prefs.getString(_urlKey) ?? '';
      final savedKey = prefs.getString(_apiKeyKey) ?? '';
      final effectiveUrl = savedUrl.isNotEmpty ? savedUrl : envUrl;
      final effectiveKey = savedKey.isNotEmpty ? savedKey : envKey;
      webAppUrl.value = effectiveUrl;
      apiKey.value = effectiveKey;
      isConnected.value = effectiveUrl.isNotEmpty && effectiveKey.isNotEmpty;
      GoogleSheetsSyncService.instance.setConfig(
        isConnected.value ? GoogleSheetsSyncConfig(webAppUrl: effectiveUrl, apiKey: effectiveKey) : null,
      );
    } catch (_) {
      final envUrl = dotenv.env['GOOGLE_SHEETS_WEBAPP_URL'] ?? '';
      final envKey = dotenv.env['GOOGLE_SHEETS_API_KEY'] ?? '';
      webAppUrl.value = envUrl;
      apiKey.value = envKey;
      isConnected.value = envUrl.isNotEmpty && envKey.isNotEmpty;
      GoogleSheetsSyncService.instance.setConfig(
        isConnected.value ? GoogleSheetsSyncConfig(webAppUrl: envUrl, apiKey: envKey) : null,
      );
    }
  }
}
