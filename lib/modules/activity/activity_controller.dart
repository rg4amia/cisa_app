import 'dart:convert';

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../services/reminder_service.dart';
import '../revision/srs_controller.dart' show dayNumber;
import '../settings/settings_controller.dart';

/// What the learner did on one calendar day.
class DayStats {
  const DayStats({this.answered = 0, this.correct = 0, this.seconds = 0, this.modules = 0});

  factory DayStats.fromJson(Map<String, dynamic> j) => DayStats(
        answered: (j['a'] as num?)?.toInt() ?? 0,
        correct: (j['c'] as num?)?.toInt() ?? 0,
        seconds: (j['s'] as num?)?.toInt() ?? 0,
        modules: (j['m'] as num?)?.toInt() ?? 0,
      );

  final int answered;
  final int correct;
  final int seconds;
  final int modules;

  int get minutes => seconds ~/ 60;

  /// A day counts for the streak as soon as something real was studied.
  bool get isActive => answered > 0 || modules > 0 || seconds >= 300;

  DayStats copyWith({int? answered, int? correct, int? seconds, int? modules}) => DayStats(
        answered: answered ?? this.answered,
        correct: correct ?? this.correct,
        seconds: seconds ?? this.seconds,
        modules: modules ?? this.modules,
      );

  Map<String, dynamic> toJson() => {'a': answered, 'c': correct, 's': seconds, 'm': modules};
}

/// Streak maths (pure, no storage).
class Streak {
  const Streak._();

  /// Consecutive active days ending today. Today not being active yet does not
  /// break the streak: it stays alive until the end of the day.
  static int current(Set<int> activeDays, int today) {
    var d = activeDays.contains(today) ? today : today - 1;
    var n = 0;
    while (activeDays.contains(d)) {
      n++;
      d--;
    }
    return n;
  }

  /// Longest run of consecutive active days ever recorded.
  static int best(Set<int> activeDays) {
    final days = activeDays.toList()..sort();
    var best = 0, run = 0;
    int? prev;
    for (final d in days) {
      run = prev != null && d == prev + 1 ? run + 1 : 1;
      if (run > best) best = run;
      prev = d;
    }
    return best;
  }
}

/// Daily activity log, streak and daily goals (stored locally).
class ActivityController extends GetxController {
  static const _logKey = 'activity_log';
  static const _qGoalKey = 'goal_questions';
  static const _minGoalKey = 'goal_minutes';
  static const keepDays = 180;

  static const questionGoals = [10, 20, 30, 50];
  static const minuteGoals = [15, 30, 45, 60, 90];

  final log = <int, DayStats>{}.obs;
  final questionGoal = 20.obs;
  final minuteGoal = 30.obs;

  @override
  void onInit() {
    super.onInit();
    _load();
  }

  int get today => dayNumber(DateTime.now());

  DayStats get todayStats => log[today] ?? const DayStats();

  DayStats statsOf(int day) => log[day] ?? const DayStats();

  Set<int> get _activeDays => {
        for (final e in log.entries)
          if (e.value.isActive) e.key,
      };

  int get streak => Streak.current(_activeDays, today);

  int get bestStreak => Streak.best(_activeDays);

  bool get activeToday => todayStats.isActive;

  /// Last 7 days, oldest first, ending today.
  List<int> get lastWeek => [for (var i = 6; i >= 0; i--) today - i];

  int get weekAnswered => lastWeek.fold(0, (a, d) => a + statsOf(d).answered);

  int get weekMinutes => lastWeek.fold(0, (a, d) => a + statsOf(d).minutes);

  /// Success rate over the last 7 days, or null without answers.
  int? get weekAccuracy {
    final answered = weekAnswered;
    if (answered == 0) return null;
    final correct = lastWeek.fold(0, (a, d) => a + statsOf(d).correct);
    return (correct * 100 / answered).round();
  }

  void logAnswer({required bool correct}) => _update((s) => s.copyWith(
        answered: s.answered + 1,
        correct: s.correct + (correct ? 1 : 0),
      ));

  void logSeconds(int seconds) {
    if (seconds > 0) _update((s) => s.copyWith(seconds: s.seconds + seconds));
  }

  void logModuleDone() => _update((s) => s.copyWith(modules: s.modules + 1));

  Future<void> setQuestionGoal(int v) async {
    questionGoal.value = v;
    await _prefs((p) => p.setInt(_qGoalKey, v));
    _refreshEveningReminder();
  }

  Future<void> setMinuteGoal(int v) async {
    minuteGoal.value = v;
    await _prefs((p) => p.setInt(_minGoalKey, v));
    _refreshEveningReminder();
  }

  void _update(DayStats Function(DayStats) fn) {
    final d = today;
    log[d] = fn(log[d] ?? const DayStats());
    _save();
    _refreshEveningReminder();
  }

  Future<void> _refreshEveningReminder() async {
    final settings = Get.isRegistered<SettingsController>() ? Get.find<SettingsController>() : null;
    if (settings == null || !settings.reminderEnabled.value) return;
    await ReminderService.instance.scheduleEveningConditionally(
      enabled: true,
      time: settings.reminderTime.value,
      goalReached: todayStats.answered >= questionGoal.value && todayStats.minutes >= minuteGoal.value,
    );
  }

  Future<void> _prefs(Future<void> Function(SharedPreferences p) fn) async {
    try {
      await fn(await SharedPreferences.getInstance());
    } catch (_) {}
  }

  Future<void> _save() async {
    final cutoff = today - keepDays;
    log.removeWhere((d, _) => d < cutoff);
    await _prefs((p) => p.setString(_logKey, jsonEncode(log.map((k, v) => MapEntry('$k', v.toJson())))));
  }

  Future<void> _load() async {
    await _prefs((p) async {
      questionGoal.value = p.getInt(_qGoalKey) ?? 20;
      minuteGoal.value = p.getInt(_minGoalKey) ?? 30;
      final raw = p.getString(_logKey);
      if (raw == null) return;
      (jsonDecode(raw) as Map<String, dynamic>).forEach((k, v) {
        final day = int.tryParse(k);
        // Answers logged before the load finished are kept, not overwritten.
        if (day != null && !log.containsKey(day)) log[day] = DayStats.fromJson(v as Map<String, dynamic>);
      });
    });
  }
}
