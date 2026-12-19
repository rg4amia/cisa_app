import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';

import '../../services/google_sheets_sync_service.dart';
import '../modules/module_annotations.dart';
import '../progress/progress_controller.dart';
import '../settings/settings_controller.dart';

class SyncController extends GetxController {
  final isConnected = false.obs;
  final isSyncing = false.obs;
  final lastError = RxnString();
  final lastSyncedAt = Rxn<DateTime>();

  /// Le web app Apps Script est configuré uniquement via `.env`.
  @override
  void onInit() {
    super.onInit();
    String envValue(String key) {
      try {
        return (dotenv.env[key] ?? '').trim();
      } catch (_) {
        return '';
      }
    }

    final url = envValue('GOOGLE_SHEETS_WEBAPP_URL');
    final key = envValue('GOOGLE_SHEETS_API_KEY');
    isConnected.value = url.isNotEmpty && key.isNotEmpty;
    GoogleSheetsSyncService.instance.setConfig(
      isConnected.value ? GoogleSheetsSyncConfig(webAppUrl: url, apiKey: key) : null,
    );
  }

  Future<void> syncNow(SyncUser user) async {
    if (!isConnected.value) {
      lastError.value = 'Synchro non configurée (.env).';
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
        user,
      );
      lastSyncedAt.value = DateTime.now().toUtc();
    } catch (e) {
      lastError.value = e.toString();
    } finally {
      isSyncing.value = false;
    }
  }

  Future<void> importSnapshot(SyncUser user) async {
    if (!isConnected.value) {
      lastError.value = 'Synchro non configurée (.env).';
      return;
    }
    isSyncing.value = true;
    lastError.value = null;
    try {
      final response = await GoogleSheetsSyncService.instance.pull(user);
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
}
