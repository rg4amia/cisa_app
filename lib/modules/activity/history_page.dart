import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/app_components.dart';
import '../revision/srs_controller.dart' show dayNumber;
import 'activity_controller.dart';

const _weekdays = ['L', 'M', 'M', 'J', 'V', 'S', 'D'];
const _months = ['janv.', 'févr.', 'mars', 'avr.', 'mai', 'juin', 'juil.', 'août', 'sept.', 'oct.', 'nov.', 'déc.'];

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  static void open() => Get.to<void>(
        () => const HistoryPage(),
        transition: Transition.rightToLeftWithFade,
        duration: const Duration(milliseconds: 350),
      );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final activity = Get.find<ActivityController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Historique')),
      body: AppGridBackground(
        child: SafeArea(
          child: Obx(() {
            final today = activity.today;
            final currentMonth = DateTime.now();
            final firstDay = DateTime(currentMonth.year, currentMonth.month, 1);
            final firstDayNumber = dayNumber(firstDay);
            final firstWeekdayOffset = firstDay.weekday - 1;
            final daysInMonth = DateTime(currentMonth.year, currentMonth.month + 1, 0).day;
            final gridStart = firstDayNumber - firstWeekdayOffset;
            final cells = List.generate(42, (index) => gridStart + index);

            return ListView(
              padding: const EdgeInsets.all(20),
              children: [
                AppPageHeader(
                  title: 'Historique de régularité',
                  subtitle: 'Vue mensuelle de ton activité, de ta série et de ton rythme.',
                ),
                const SizedBox(height: 16),
                AppSurfaceCard(
                  radius: 28,
                  padding: const EdgeInsets.all(18),
                  child: Row(
                    children: [
                      Expanded(
                        child: _Metric(
                          label: 'Série en cours',
                          value: '${activity.streak}',
                          icon: Icons.local_fire_department_rounded,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _Metric(
                          label: 'Meilleure série',
                          value: '${activity.bestStreak}',
                          icon: Icons.emoji_events_rounded,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                AppSurfaceCard(
                  radius: 28,
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.calendar_month_rounded, color: theme.colorScheme.primary),
                          const SizedBox(width: 10),
                          Text(
                            '${_months[currentMonth.month - 1]} ${currentMonth.year}',
                            style: theme.textTheme.titleLarge,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: _weekdays.map((d) => SizedBox(width: 36, child: Center(child: Text(d, style: theme.textTheme.labelMedium)))).toList(),
                      ),
                      const SizedBox(height: 12),
                      for (var row = 0; row < 6; row++)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              for (var col = 0; col < 7; col++)
                                _DayCell(
                                  day: cells[row * 7 + col],
                                  firstDayOfMonth: firstDayNumber,
                                  lastDayOfMonth: firstDayNumber + daysInMonth - 1,
                                  today: today,
                                  stats: activity.statsOf(cells[row * 7 + col]),
                                ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                AppSurfaceCard(
                  radius: 24,
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      _LegendDot(color: theme.colorScheme.primary, label: 'Actif'),
                      const SizedBox(width: 16),
                      _LegendDot(color: theme.colorScheme.tertiary, label: 'Aujourd’hui'),
                      const SizedBox(width: 16),
                      _LegendDot(color: theme.colorScheme.surfaceContainerHighest, label: 'Vide'),
                    ],
                  ),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.label, required this.value, required this.icon});

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: theme.colorScheme.primary),
          const SizedBox(height: 10),
          Text(value, style: theme.textTheme.headlineMedium),
          const SizedBox(height: 2),
          Text(label, style: theme.textTheme.bodySmall),
        ],
      ),
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.day,
    required this.firstDayOfMonth,
    required this.lastDayOfMonth,
    required this.today,
    required this.stats,
  });

  final int day;
  final int firstDayOfMonth;
  final int lastDayOfMonth;
  final int today;
  final DayStats stats;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final inMonth = day >= firstDayOfMonth && day <= lastDayOfMonth;
    final active = stats.isActive;
    final isToday = day == today;
    final background = !inMonth
        ? theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.18)
        : isToday
            ? theme.colorScheme.tertiaryContainer
            : active
                ? theme.colorScheme.primaryContainer
                : theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.28);
    final foreground = !inMonth
        ? theme.colorScheme.outline
        : isToday
            ? theme.colorScheme.onTertiaryContainer
            : active
                ? theme.colorScheme.onPrimaryContainer
                : theme.colorScheme.onSurfaceVariant;

    return SizedBox(
      width: 36,
      height: 36,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(12),
          border: isToday ? Border.all(color: theme.colorScheme.tertiary, width: 1.2) : null,
        ),
        child: Center(
          child: Text(
            inMonth ? '$day' : '',
            style: theme.textTheme.labelMedium?.copyWith(
              color: foreground,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 10, height: 10, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 6),
        Text(label, style: theme.textTheme.bodySmall),
      ],
    );
  }
}
