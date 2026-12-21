import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../services/reminder_service.dart';
import '../activity/activity_controller.dart';

class SettingsController extends GetxController {
  static const _themeKey = 'app_theme_mode';
  static const _daysKey = 'study_weekdays';
  static const _fontKey = 'app_font';
  static const _scaleKey = 'app_text_scale';
  static const _localeKey = 'app_locale';
  static const _reminderOnKey = 'reminder_enabled';
  static const _reminderTimeKey = 'reminder_minutes';

  /// Font choices: label -> Google Fonts family name.
  static const fonts = <String, String>{
    'Figtree': 'Figtree',
    'Outfit': 'Outfit',
    'Inter': 'Inter',
    'Nunito': 'Nunito',
    'Sora': 'Sora',
    'Manrope': 'Manrope',
    'Lora (serif)': 'Lora',
    'Merriweather (serif)': 'Merriweather',
    'Atkinson (lisibilité)': 'Atkinson Hyperlegible',
    'Fira Code (mono)': 'Fira Code',
    'JetBrains Mono (mono)': 'JetBrains Mono',
  };

  final themeMode = ThemeMode.system.obs;
  final studyDays = <int>{1, 2, 3, 4, 5}.obs;
  final fontFamily = 'Figtree'.obs;
  final textScale = 1.0.obs;
  final locale = const Locale('fr', 'FR').obs;
  final reminderEnabled = false.obs;
  final reminderTime = const TimeOfDay(hour: 19, minute: 0).obs;
  final ready = false.obs;

  int get studyDaysPerWeek => studyDays.length;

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

  Future<void> _save(Future<void> Function(SharedPreferences p) fn) async {
    try {
      await fn(await SharedPreferences.getInstance());
    } catch (_) {
      // Value still applies for this session.
    }
  }

  Future<void> setThemeMode(ThemeMode value) async {
    themeMode.value = value;
    await _save((p) => p.setString(_themeKey, value.name));
  }

  Future<void> setFont(String family) async {
    fontFamily.value = family;
    await _save((p) => p.setString(_fontKey, family));
  }

  Future<void> setTextScale(double value) async {
    textScale.value = value;
    await _save((p) => p.setDouble(_scaleKey, value));
  }

  Future<void> setLocale(Locale value) async {
    locale.value = value;
    Get.updateLocale(value);
    await _save((p) => p.setString(_localeKey, '${value.languageCode}_${value.countryCode ?? ''}'));
  }

  Future<void> toggleDay(int day) async {
    final next = {...studyDays};
    if (!next.remove(day)) next.add(day);
    if (next.isEmpty) return;
    studyDays.assignAll(next);
    await _save(
      (p) => p.setStringList(
        _daysKey,
        (next.toList()..sort()).map((e) => '$e').toList(),
      ),
    );
    await _reschedule();
  }

  /// Replaces the study days at once (used by the presets).
  Future<void> setDays(Set<int> days) async {
    final next = days.where((d) => d >= 1 && d <= 7).toSet();
    if (next.isEmpty ||
        (next.length == studyDays.length && next.containsAll(studyDays))) {
      return;
    }
    studyDays.assignAll(next);
    await _save(
      (p) => p.setStringList(
        _daysKey,
        (next.toList()..sort()).map((e) => '$e').toList(),
      ),
    );
    await _reschedule();
  }

  /// Returns false when the OS notification permission is refused.
  Future<bool> setReminderEnabled(bool value) async {
    if (value && !await ReminderService.instance.requestPermission()) {
      reminderEnabled.value = false;
      return false;
    }
    reminderEnabled.value = value;
    await _save((p) => p.setBool(_reminderOnKey, value));
    await _reschedule();
    await _refreshEveningReminder();
    return true;
  }

  Future<void> setReminderTime(TimeOfDay t) async {
    reminderTime.value = t;
    await _save((p) => p.setInt(_reminderTimeKey, t.hour * 60 + t.minute));
    await _reschedule();
    await _refreshEveningReminder();
  }

  Future<void> applySnapshot(Map<String, dynamic> snapshot) async {
    final savedTheme = snapshot['themeMode'] as String?;
    if (savedTheme != null) {
      themeMode.value = ThemeMode.values.firstWhere(
        (m) => m.name == savedTheme,
        orElse: () => ThemeMode.system,
      );
    }
    final savedFont = snapshot['fontFamily'] as String?;
    if (savedFont != null && fonts.containsValue(savedFont)) {
      fontFamily.value = savedFont;
    }
    final savedScale = snapshot['textScale'];
    if (savedScale is num) {
      textScale.value = savedScale.toDouble().clamp(0.8, 1.5);
    }
    if (snapshot['studyDays'] is List) {
      final savedDays = (snapshot['studyDays'] as List<dynamic>)
          .whereType<num>()
          .map((e) => e.toInt())
          .where((d) => d >= 1 && d <= 7)
          .toSet();
      studyDays.assignAll(savedDays);
    }
    final reminderOn = snapshot['reminderEnabled'];
    if (reminderOn is bool) reminderEnabled.value = reminderOn;
    final reminderMinutes = snapshot['reminderMinutes'];
    if (reminderMinutes is num) {
      final m = reminderMinutes.toInt().clamp(0, 1439);
      reminderTime.value = TimeOfDay(hour: m ~/ 60, minute: m % 60);
    }

    await _save((p) async {
      await p.setString(_themeKey, themeMode.value.name);
      await p.setStringList(
        _daysKey,
        (studyDays.toList()..sort()).map((e) => '$e').toList(),
      );
      await p.setString(_fontKey, fontFamily.value);
      await p.setDouble(_scaleKey, textScale.value);
      await p.setBool(_reminderOnKey, reminderEnabled.value);
      await p.setInt(
        _reminderTimeKey,
        reminderTime.value.hour * 60 + reminderTime.value.minute,
      );
    });
    if (reminderEnabled.value) {
      await _reschedule();
      await _refreshEveningReminder();
    }
  }

  Future<void> _reschedule() => ReminderService.instance.schedule(
    enabled: reminderEnabled.value,
    time: reminderTime.value,
    days: studyDays.toSet(),
  );

  Future<void> _refreshEveningReminder() async {
    if (!Get.isRegistered<ActivityController>()) return;
    final activity = Get.find<ActivityController>();
    await ReminderService.instance.refreshEveningReminder(
      enabled: reminderEnabled.value,
      time: reminderTime.value,
      stats: activity.todayStats,
      questionGoal: activity.questionGoal.value,
      minuteGoal: activity.minuteGoal.value,
    );
  }

  Future<void> _load() async {
    try {
      final p = await SharedPreferences.getInstance();
      final saved = p.getString(_themeKey);
      themeMode.value = ThemeMode.values.firstWhere(
        (m) => m.name == saved,
        orElse: () => ThemeMode.system,
      );
      final days = p
          .getStringList(_daysKey)
          ?.map(int.tryParse)
          .whereType<int>()
          .where((d) => d >= 1 && d <= 7)
          .toSet();
      if (days != null && days.isNotEmpty) studyDays.assignAll(days);
      final font = p.getString(_fontKey);
      if (font != null && fonts.containsValue(font)) fontFamily.value = font;
      textScale.value = (p.getDouble(_scaleKey) ?? 1.0).clamp(0.8, 1.5);
      final savedLocale = p.getString(_localeKey);
      if (savedLocale != null) {
        final parts = savedLocale.split('_');
        if (parts.isNotEmpty && parts.first.isNotEmpty) {
          locale.value = Locale(parts.first, parts.length > 1 && parts[1].isNotEmpty ? parts[1] : null);
        }
      }
      reminderEnabled.value = p.getBool(_reminderOnKey) ?? false;
      final m = p.getInt(_reminderTimeKey);
      if (m != null) {
        reminderTime.value = TimeOfDay(hour: m ~/ 60, minute: m % 60);
      }
    } catch (_) {
      themeMode.value = ThemeMode.system;
      locale.value = const Locale('fr', 'FR');
    } finally {
      ready.value = true;
    }
    if (reminderEnabled.value) {
      await _reschedule();
      await _refreshEveningReminder();
    }
  }
}
