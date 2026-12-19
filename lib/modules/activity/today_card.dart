import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/app_components.dart';
import '../plan/plan_controller.dart';
import '../progress/progress_controller.dart';
import '../revision/srs_controller.dart';
import 'activity_controller.dart';
import 'focus_timer_page.dart';
import 'history_page.dart';

const _weekdayShort = ['L', 'M', 'M', 'J', 'V', 'S', 'D'];

/// Streak + last 7 days strip.
class StreakCard extends StatelessWidget {
  const StreakCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final a = Get.find<ActivityController>();
    return Obx(() {
      final streak = a.streak;
      final today = a.today;
      final message = streak == 0
          ? 'Lance ta série : une seule session suffit aujourd’hui.'
          : a.activeToday
              ? 'Série sauvée pour aujourd’hui. Record : ${a.bestStreak} j.'
              : 'Étudie aujourd’hui pour ne pas casser ta série !';
      return AppSurfaceCard(
        color: AppTints.blue,
        radius: 28,
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(streak > 0 ? '🔥' : '🌱', style: const TextStyle(fontSize: 34)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        streak == 0 ? 'Pas de série' : '$streak jour${streak > 1 ? 's' : ''} d’affilée',
                        style: theme.textTheme.titleLarge?.copyWith(color: readableOn(AppTints.blue)),
                      ),
                      Text(
                        message,
                        style: theme.textTheme.bodySmall?.copyWith(color: readableOn(AppTints.blue).withValues(alpha: 0.88)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (final d in a.lastWeek)
                  _DayDot(
                    label: _weekdayShort[DateTime.fromMillisecondsSinceEpoch(d * Duration.millisecondsPerDay, isUtc: true).weekday - 1],
                    active: a.statsOf(d).isActive,
                    isToday: d == today,
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              '7 derniers jours : ${a.weekAnswered} questions · ${a.weekMinutes} min'
              '${a.weekAccuracy == null ? '' : ' · ${a.weekAccuracy}% de réussite'}',
              style: theme.textTheme.bodySmall?.copyWith(color: readableOn(theme.colorScheme.surface).withValues(alpha: 0.82)),
            ),
          ],
        ),
      );
    });
  }
}

/// Weekly summary card reused on the home dashboard.
class WeeklySummaryCard extends StatelessWidget {
  const WeeklySummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final a = Get.find<ActivityController>();

    return Obx(() {
      final activeDays = a.lastWeek.where((d) => a.statsOf(d).isActive).length;
      final accuracy = a.weekAccuracy;
      return AppSurfaceCard(
        radius: 28,
        padding: const EdgeInsets.all(18),
        onTap: () => Get.to<void>(() => const HistoryPage(), transition: Transition.rightToLeftWithFade, duration: const Duration(milliseconds: 350)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.view_week_rounded, color: theme.colorScheme.primary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Cette semaine',
                    style: theme.textTheme.titleLarge?.copyWith(color: readableOn(AppTints.blue)),
                  ),
                ),
                const Icon(Icons.chevron_right_rounded),
              ],
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _WeekStat(label: 'Questions', value: '${a.weekAnswered}'),
                _WeekStat(label: 'Minutes', value: '${a.weekMinutes}'),
                _WeekStat(label: 'Précision', value: accuracy == null ? '—' : '$accuracy%'),
                _WeekStat(label: 'Jours actifs', value: '$activeDays / 7'),
              ],
            ),
          ],
        ),
      );
    });
  }
}

class _WeekStat extends StatelessWidget {
  const _WeekStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: 140,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value, style: theme.textTheme.titleLarge?.copyWith(color: readableOn(theme.colorScheme.surface))),
          const SizedBox(height: 4),
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(color: readableOn(theme.colorScheme.surface).withValues(alpha: 0.82)),
          ),
        ],
      ),
    );
  }
}

class _DayDot extends StatelessWidget {
  const _DayDot({required this.label, required this.active, required this.isToday});

  final String label;
  final bool active;
  final bool isToday;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: active ? theme.colorScheme.primary : theme.colorScheme.surface,
            border: isToday ? Border.all(color: theme.colorScheme.primary, width: 2) : null,
          ),
          child: active ? Icon(Icons.check_rounded, size: 18, color: theme.colorScheme.onPrimary) : null,
        ),
        const SizedBox(height: 4),
        Text(label, style: theme.textTheme.labelSmall?.copyWith(color: readableOn(theme.colorScheme.surface).withValues(alpha: 0.78))),
      ],
    );
  }
}

/// Today's checklist: the concrete things to do to keep the daily discipline.
class TodayChecklistCard extends StatelessWidget {
  const TodayChecklistCard({super.key, required this.onQuiz, required this.onRevision, required this.onModule});

  final VoidCallback onQuiz;
  final VoidCallback onRevision;
  final void Function(int module) onModule;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final a = Get.find<ActivityController>();
    final progress = Get.find<ProgressController>();
    final srs = Get.find<SrsController>();
    final plan = Get.find<PlanController>();

    return Obx(() {
      final s = a.todayStats;
      final due = srs.dueCount;
      // Module of the day: the plan's one if an exam date is set, else the next not done.
      final planned = plan.plan.where((p) => p.day == plan.today && p.modules.isNotEmpty);
      final module = planned.isNotEmpty ? planned.first.modules.first : progress.nextModule;

      final items = <_Item>[
        if (module != null)
          _Item(
            icon: Icons.menu_book_rounded,
            title: 'Étudier le module $module',
            subtitle: s.modules > 0 ? 'Module terminé aujourd’hui' : 'Lecture + marquer comme terminé',
            done: s.modules > 0,
            onTap: () => onModule(module),
          ),
        _Item(
          icon: Icons.quiz_rounded,
          title: '${a.questionGoal.value} questions',
          subtitle: '${s.answered} / ${a.questionGoal.value} répondues',
          done: s.answered >= a.questionGoal.value,
          onTap: onQuiz,
        ),
        _Item(
          icon: Icons.refresh_rounded,
          title: due == 0 ? 'Révisions à jour' : '$due question${due > 1 ? 's' : ''} à revoir',
          subtitle: due == 0 ? 'Rien d’urgent aujourd’hui' : 'Répétition espacée',
          done: due == 0,
          onTap: onRevision,
        ),
        _Item(
          icon: Icons.timer_outlined,
          title: '${a.minuteGoal.value} min de concentration',
          subtitle: '${s.minutes} / ${a.minuteGoal.value} min',
          done: s.minutes >= a.minuteGoal.value,
          onTap: FocusTimerPage.open,
        ),
      ];
      final doneCount = items.where((i) => i.done).length;

      return AppSurfaceCard(
        radius: 28,
        padding: const EdgeInsets.fromLTRB(18, 18, 12, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Aujourd’hui',
                    style: theme.textTheme.titleLarge?.copyWith(color: readableOn(theme.colorScheme.surface)),
                  ),
                ),
                Text(
                  '$doneCount / ${items.length}',
                  style: theme.textTheme.titleSmall?.copyWith(color: readableOn(theme.colorScheme.surface)),
                ),
                IconButton(
                  tooltip: 'Objectifs',
                  onPressed: () => _goals(context, a),
                  icon: const Icon(Icons.tune_rounded),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(right: 6, bottom: 8),
              child: AppProgressBar(value: doneCount / items.length),
            ),
            for (final i in items) i.build(context),
            if (doneCount == items.length)
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 6, 6, 8),
                child: Text('Journée validée, bravo 🎉 Repose-toi ou continue si tu en as envie.',
                    style: theme.textTheme.bodyMedium?.copyWith(color: readableOn(theme.colorScheme.surface)),)
              ),
          ],
        ),
      );
    });
  }

  void _goals(BuildContext context, ActivityController a) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          child: Obx(() => Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Objectifs du jour', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 16),
                  const Text('Questions par jour'),
                  const SizedBox(height: 8),
                  Wrap(spacing: 8, children: [
                    for (final v in ActivityController.questionGoals)
                      AppPillChip(label: '$v', selected: a.questionGoal.value == v, onTap: () => a.setQuestionGoal(v)),
                  ]),
                  const SizedBox(height: 16),
                  const Text('Minutes de concentration par jour'),
                  const SizedBox(height: 8),
                  Wrap(spacing: 8, children: [
                    for (final v in ActivityController.minuteGoals)
                      AppPillChip(label: '$v', selected: a.minuteGoal.value == v, onTap: () => a.setMinuteGoal(v)),
                  ]),
                ],
              )),
        ),
      ),
    );
  }
}

class _Item {
  const _Item({required this.icon, required this.title, required this.subtitle, required this.done, required this.onTap});

  final IconData icon;
  final String title;
  final String subtitle;
  final bool done;
  final VoidCallback onTap;

  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      contentPadding: EdgeInsets.zero,
      dense: true,
      onTap: onTap,
      leading: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: Icon(
          done ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
          key: ValueKey(done),
          color: done ? theme.colorScheme.primary : theme.colorScheme.outline,
        ),
      ),
      title: Text(
        title,
        style: theme.textTheme.titleSmall?.copyWith(decoration: done ? TextDecoration.lineThrough : null),
      ),
      subtitle: Text(subtitle),
      trailing: Icon(icon, color: theme.colorScheme.primary),
    );
  }
}
