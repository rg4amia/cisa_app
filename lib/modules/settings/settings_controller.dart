import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsController extends GetxController {
  static const _themeKey = 'app_theme_mode';
  static const _studyDaysKey = 'study_days_per_week';

  final themeMode = ThemeMode.system.obs;
  final studyDaysPerWeek = 5.obs;
  final ready = false.obs;

  @override
  void onInit() {
    super.onInit();
    _load();
  }

  String get themeLabel => switch (themeMode.value) {
    ThemeMode.light => 'Clair',
    ThemeMode.dark => 'Sombre',
    ThemeMode.system => 'Automatique',
  };

  Future<void> setThemeMode(ThemeMode value) async {
    themeMode.value = value;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_themeKey, value.name);
    } catch (_) {
      // The selected mode still applies for this app session.
    }
  }

  Future<void> setStudyDaysPerWeek(int value) async {
    studyDaysPerWeek.value = value;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_studyDaysKey, value);
    } catch (_) {
      // Keep the selected goal for this app session.
    }
  }

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString(_themeKey);
      themeMode.value = ThemeMode.values.firstWhere(
        (mode) => mode.name == saved,
        orElse: () => ThemeMode.system,
      );
      studyDaysPerWeek.value = prefs.getInt(_studyDaysKey) ?? 5;
    } catch (_) {
      themeMode.value = ThemeMode.system;
    } finally {
      ready.value = true;
    }
  }
}
