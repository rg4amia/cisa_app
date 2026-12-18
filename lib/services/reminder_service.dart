import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show TimeOfDay;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import 'daily_goal_service.dart';
import '../modules/activity/activity_controller.dart';

/// Weekly study reminders (one notification per selected weekday).
class ReminderService {
  ReminderService._();
  static final instance = ReminderService._();

  final _plugin = FlutterLocalNotificationsPlugin();
  bool _ready = false;

  static bool get supported =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.macOS);

  Future<void> _init() async {
    if (_ready || !supported) return;
    tzdata.initializeTimeZones();
    try {
      final info = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(info.identifier));
    } catch (_) {}
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
        macOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
    );
    _ready = true;
  }

  Future<bool> requestPermission() async {
    if (!supported) return false;
    await _init();
    final android = _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    if (android != null) return await android.requestNotificationsPermission() ?? false;
    final ios = _plugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
    if (ios != null) return await ios.requestPermissions(alert: true, badge: true, sound: true) ?? false;
    final mac = _plugin.resolvePlatformSpecificImplementation<MacOSFlutterLocalNotificationsPlugin>();
    return await mac?.requestPermissions(alert: true, badge: true, sound: true) ?? false;
  }

  /// [days] uses DateTime weekday numbers (1 = Monday … 7 = Sunday).
  Future<void> schedule({required bool enabled, required TimeOfDay time, required Set<int> days}) async {
    if (!supported) return;
    try {
      await _init();
      await _plugin.cancelAll();
      if (!enabled) return;
      final now = tz.TZDateTime.now(tz.local);
      for (final day in days) {
        var at = tz.TZDateTime(tz.local, now.year, now.month, now.day, time.hour, time.minute);
        while (at.weekday != day || !at.isAfter(now)) {
          at = at.add(const Duration(days: 1));
        }
        await _schedule(
          id: day,
          scheduledDate: at,
          title: 'C’est l’heure de réviser le CISA',
          body: 'Une courte session aujourd’hui garde ton rythme.',
          matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
        );
      }
    } catch (e) {
      debugPrint('Reminder schedule failed: $e');
    }
  }

  /// Schedules an evening reminder only when today's goal is not reached yet.
  Future<void> scheduleEveningConditionally({
    required bool enabled,
    required TimeOfDay time,
    required bool goalReached,
  }) async {
    if (!supported) return;
    try {
      await _init();
      await _plugin.cancel(id: _eveningReminderId);
      if (!enabled || goalReached) return;
      final now = tz.TZDateTime.now(tz.local);
      var at = tz.TZDateTime(tz.local, now.year, now.month, now.day, time.hour, time.minute);
      if (!at.isAfter(now)) at = at.add(const Duration(days: 1));
      await _schedule(
        id: _eveningReminderId,
        scheduledDate: at,
        title: 'Ton objectif du jour n’est pas encore atteint',
        body: 'Une courte session ce soir permet de garder le rythme.',
      );
    } catch (e) {
      debugPrint('Evening reminder schedule failed: $e');
    }
  }

  Future<void> refreshEveningReminder({
    required bool enabled,
    required TimeOfDay time,
    required DayStats? stats,
    required int questionGoal,
    required int minuteGoal,
  }) {
    final reached = stats != null && !DailyGoalService.needsReminder(stats, questionGoal: questionGoal, minuteGoal: minuteGoal);
    return scheduleEveningConditionally(enabled: enabled, time: time, goalReached: reached);
  }

  Future<void> _schedule({
    required int id,
    required tz.TZDateTime scheduledDate,
    required String title,
    required String body,
    DateTimeComponents? matchDateTimeComponents,
  }) async {
    await _plugin.zonedSchedule(
      id: id,
      title: title,
      body: body,
      scheduledDate: scheduledDate,
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'study_reminder',
          'Rappels de révision',
          channelDescription: 'Rappel pour tes sessions de préparation CISA',
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(),
        macOS: DarwinNotificationDetails(),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: matchDateTimeComponents,
    );
  }

  static const int _eveningReminderId = 1000;
}
