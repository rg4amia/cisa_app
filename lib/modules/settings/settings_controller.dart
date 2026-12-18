import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../services/daily_goal_service.dart';
import '../../services/reminder_service.dart';
import '../activity/activity_controller.dart';

class SettingsController extends GetxController {
  static const _themeKey = 'app_theme_mode';
  static const _daysKey = 'study_weekdays';
  static const _fontKey = 'app_font';
  static const _scaleKey = 'app_text_scale';
  static const _reminderOnKey = 'reminder_enabled';
  static const _reminderTimeKey = 'reminder_minutes';

  /// Font choices: label -> Google Fonts family name.
  static const fonts = <String, String>{
    'Figtree': 'Figtree',
    'Inter': 'Inter',
    'Lora (serif)': 'Lora',
    'Atkinson (lisibilité)': 'Atkinson Hyperlegible',
    'Merriweather (serif)': 'Merriweather',
  };

  final themeMode = ThemeMode.system.obs;
  final studyDays = <int>{1, 2, 3, 4, 5}.obs;
  final fontFamily = 'Figtree'.obs;
  final textScale = 1.0.obs;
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

  Future<void> toggleDay(int day) async {
    final next = {...studyDays};
    if (!next.remove(day)) next.add(day);
    if (next.isEmpty) return;
    studyDays.assignAll(next);
    await _save((p) => p.setStringList(_daysKey, (next.toList()..sort()).map((e) => '$e').toList()));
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

  Future<void> _reschedule() => ReminderService.instance.schedule(
        enabled: reminderEnabled.value,
        time: reminderTime.value,
        days: studyDays.toSet(),
      );

  Future<void> _refreshEveningReminder() async {
    if (!Get.isRegistered<ActivityController>()) return;
    final activity = Get.find<ActivityController>();
    final goalReached = !DailyGoalService.needsReminder(
      activity.todayStats,
      questionGoal: activity.questionGoal.value,
      minuteGoal: activity.minuteGoal.value,
    );
    await ReminderService.instance.scheduleEveningConditionally(
      enabled: reminderEnabled.value,
      time: reminderTime.value,
      goalReached: goalReached,
    );
  }

  Future<void> _load() async {
    try {
      final p = await SharedPreferences.getInstance();
      final saved = p.getString(_themeKey);
      themeMode.value = ThemeMode.values.firstWhere((m) => m.name == saved, orElse: () => ThemeMode.system);
      final days = p.getStringList(_daysKey)?.map(int.tryParse).whereType<int>().where((d) => d >= 1 && d <= 7).toSet();
      if (days != null && days.isNotEmpty) studyDays.assignAll(days);
      final font = p.getString(_fontKey);
      if (font != null && fonts.containsValue(font)) fontFamily.value = font;
      textScale.value = (p.getDouble(_scaleKey) ?? 1.0).clamp(0.8, 1.5);
      reminderEnabled.value = p.getBool(_reminderOnKey) ?? false;
      final m = p.getInt(_reminderTimeKey);
      if (m != null) reminderTime.value = TimeOfDay(hour: m ~/ 60, minute: m % 60);
    } catch (_) {
      themeMode.value = ThemeMode.system;
    } finally {
      ready.value = true;
    }
    if (reminderEnabled.value) {
      await _reschedule();
      await _refreshEveningReminder();
    }
  }
}
