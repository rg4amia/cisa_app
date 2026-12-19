import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/app_components.dart';
import '../exam/mock_exam_page.dart';
import '../home/home_controller.dart';
import '../modules/cisa_modules.dart';
import '../quiz/quiz_session_page.dart';
import '../revision/srs_controller.dart';
import 'plan_controller.dart';
import 'study_plan.dart';

const _weekdays = ['lun.', 'mar.', 'mer.', 'jeu.', 'ven.', 'sam.', 'dim.'];
const _months = ['janv.', 'févr.', 'mars', 'avr.', 'mai', 'juin', 'juil.', 'août', 'sept.', 'oct.', 'nov.', 'déc.'];

String _dayLabel(int day, int today) {
  if (day == today) return 'Aujourd’hui';
  if (day == today + 1) return 'Demain';
  final d = StudyPlan.dateOf(day);
  return '${_weekdays[d.weekday - 1]} ${d.day} ${_months[d.month - 1]}';
}

/// Countdown to the exam, today's tasks and the upcoming schedule.
class StudyPlanPage extends StatefulWidget {
  const StudyPlanPage({super.key});

  static void open() => Get.to<void>(
        () => const StudyPlanPage(),
        transition: Transition.rightToLeftWithFade,
        duration: const Duration(milliseconds: 350),
      );

  @override
  State<StudyPlanPage> createState() => _StudyPlanPageState();
}

class _StudyPlanPageState extends State<StudyPlanPage> {
  bool _showAll = false;

  Future<void> _pickDate(PlanController plan) async {
    final now = DateTime.now();
    final current = plan.examDay.value == null ? null : StudyPlan.dateOf(plan.examDay.value!);
    final first = DateTime(now.year, now.month, now.day).add(const Duration(days: 1));
    final picked = await showDatePicker(
      context: context,
      helpText: 'Date de ton examen CISA',
      initialDate: current != null && !current.isBefore(first) ? DateTime(current.year, current.month, current.day) : first.add(const Duration(days: 60)),
      firstDate: first,
      lastDate: first.add(const Duration(days: 730)),
    );
    if (picked != null) await plan.setExamDate(picked);
  }

  @override
  Widget build(BuildContext context) {
    final plan = Get.find<PlanController>();
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: AppGridBackground(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Obx(() {
                final left = plan.daysLeft;
                final days = plan.plan;
                final today = plan.today;
                return ListView(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: IconButton.filledTonal(onPressed: Get.back, icon: const Icon(Icons.arrow_back_rounded)),
                    ),
                    const SizedBox(height: 8),
                    const AppPageHeader(
                      title: 'Plan d’examen',
                      subtitle: 'Un programme jusqu’au jour J, recalculé selon ton avancement et ton rythme.',
                    ),
                    const SizedBox(height: 16),
                    if (left == null)
                      _EmptyState(onPick: () => _pickDate(plan))
                    else if (left <= 0)
                      Builder(builder: (context) {
                        final card = context.tint(AppTints.blue);
                        final onCard = readableOn(card);
                        return AppSurfaceCard(
                          color: card,
                          radius: 28,
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(left == 0 ? 'C’est aujourd’hui, bon courage !' : 'La date d’examen est passée',
                                  style: theme.textTheme.titleLarge?.copyWith(color: onCard)),
                              const SizedBox(height: 12),
                              FilledButton(onPressed: () => _pickDate(plan), child: const Text('Choisir une nouvelle date')),
                            ],
                          ),
                        );
                      })
                    else ...[
                      _Countdown(
                        daysLeft: left,
                        date: StudyPlan.dateOf(plan.examDay.value!),
                        onChange: () => _pickDate(plan),
                        onClear: () => plan.setExamDate(null),
                      ),
                      const SizedBox(height: 16),
                      _TodayCard(entry: days.where((d) => d.day == today).firstOrNull),
                      const SizedBox(height: 16),
                      _PaceNote(plan: days),
                      const SizedBox(height: 20),
                      AppSectionTitle(
                        title: 'PROGRAMME',
                        trailing: days.length > 8
                            ? TextButton(
                                onPressed: () => setState(() => _showAll = !_showAll),
                                child: Text(_showAll ? 'Réduire' : 'Tout afficher'),
                              )
                            : null,
                      ),
                      const SizedBox(height: 10),
                      for (final d in (_showAll ? days : days.take(8))) _PlanRow(entry: d, today: today),
                    ],
                  ],
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.onPick});

  final VoidCallback onPick;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final card = context.tint(AppTints.blue);
    final onCard = readableOn(card);
    return AppSurfaceCard(
      color: card,
      radius: 28,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.event_available_rounded, size: 36, color: onCard),
          const SizedBox(height: 12),
          Text('Quelle est ta date d’examen ?', style: theme.textTheme.titleLarge?.copyWith(color: onCard)),
          const SizedBox(height: 6),
          Text(
            'Avec la date, l’app répartit les modules restants sur tes jours d’étude, '
            'garde les derniers jours pour les examens blancs et la révision espacée, puis ajuste le plan chaque jour.',
            style: theme.textTheme.bodyMedium?.copyWith(color: onCard.withValues(alpha: 0.88)),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(onPressed: onPick, icon: const Icon(Icons.calendar_month_rounded), label: const Text('Choisir la date')),
        ],
      ),
    );
  }
}

class _Countdown extends StatelessWidget {
  const _Countdown({required this.daysLeft, required this.date, required this.onChange, required this.onClear});

  final int daysLeft;
  final DateTime date;
  final VoidCallback onChange;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final card = context.tint(AppTints.blue);
    final onCard = readableOn(card);
    return AppSurfaceCard(
      color: card,
      radius: 28,
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Column(
            children: [
              Text('$daysLeft', style: theme.textTheme.displayMedium?.copyWith(color: onCard)),
              Text(daysLeft > 1 ? 'jours' : 'jour', style: theme.textTheme.labelLarge?.copyWith(color: onCard)),
            ],
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Examen le ${date.day} ${_months[date.month - 1]} ${date.year}',
                    style: theme.textTheme.titleMedium?.copyWith(color: onCard)),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 4,
                  children: [
                    TextButton(onPressed: onChange, child: const Text('Modifier')),
                    TextButton(onPressed: onClear, child: const Text('Retirer')),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TodayCard extends StatelessWidget {
  const _TodayCard({required this.entry});

  final PlanDay? entry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final srs = Get.find<SrsController>();
    final due = srs.dueCount;
    final e = entry;
    final modules = e == null ? const <CisaModuleContent>[] : [for (final m in e.modules) cisaModules.firstWhere((c) => c.module == m)];

    return AppSurfaceCard(
      radius: 28,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Aujourd’hui', style: theme.textTheme.titleLarge),
          const SizedBox(height: 10),
          if (e == null)
            Text('Jour libre dans ton rythme : rien d’obligatoire.', style: theme.textTheme.bodyMedium)
          else
            switch (e.kind) {
              PlanKind.learn => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final m in modules)
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: CircleAvatar(child: Text('${m.module}')),
                        title: Text(m.title, maxLines: 2, overflow: TextOverflow.ellipsis),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => Get.find<HomeController>().openModule(m),
                      ),
                  ],
                ),
              PlanKind.mock => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Examen blanc complet : 150 questions en 4 h, comme le jour J.', style: theme.textTheme.bodyMedium),
                    const SizedBox(height: 10),
                    FilledButton.icon(onPressed: MockExamPage.open, icon: const Icon(Icons.timer_rounded), label: const Text('Lancer l’examen blanc')),
                  ],
                ),
              PlanKind.review => Text('Révision espacée et QCM sur tes domaines les plus faibles.', style: theme.textTheme.bodyMedium),
              PlanKind.rest => Text('Veille d’examen : relecture légère, pas de nouvel examen, et dors bien.', style: theme.textTheme.bodyMedium),
              PlanKind.exam => Text('Jour J. Raisonne en auditeur, pas en technicien.', style: theme.textTheme.bodyMedium),
            },
          if (due > 0) ...[
            const Divider(height: 28),
            Row(
              children: [
                Icon(Icons.replay_circle_filled_rounded, color: theme.colorScheme.primary),
                const SizedBox(width: 10),
                Expanded(child: Text('$due question${due > 1 ? 's' : ''} à revoir', style: theme.textTheme.titleSmall)),
                FilledButton.tonal(
                  onPressed: () => QuizSessionPage.open(title: 'Révision du jour', questions: srs.dueQuestions()),
                  child: const Text('Réviser'),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _PaceNote extends StatelessWidget {
  const _PaceNote({required this.plan});

  final List<PlanDay> plan;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final heavy = StudyPlan.heaviestDay(plan);
    final remaining = plan.fold<int>(0, (a, p) => a + p.modules.length);
    final tight = heavy > 2;
    final card = tight ? theme.colorScheme.errorContainer : context.tint(AppTints.green);
    final onCard = tight ? theme.colorScheme.onErrorContainer : readableOn(card);
    return AppSurfaceCard(
      color: card,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Icon(tight ? Icons.warning_amber_rounded : Icons.check_circle_outline_rounded,
              color: tight ? theme.colorScheme.error : onCard),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              remaining == 0
                  ? 'Tous les modules sont terminés : le plan se concentre sur la révision et les examens blancs.'
                  : tight
                      ? '$remaining modules restants, jusqu’à $heavy le même jour : le rythme est serré. Ajoute des jours d’étude dans les réglages.'
                      : '$remaining module${remaining > 1 ? 's' : ''} restant${remaining > 1 ? 's' : ''}, au maximum $heavy par jour : le rythme est tenable.',
              style: theme.textTheme.bodyMedium?.copyWith(color: onCard.withValues(alpha: 0.9)),
            ),
          ),
        ],
      ),
    );
  }
}

class _PlanRow extends StatelessWidget {
  const _PlanRow({required this.entry, required this.today});

  final PlanDay entry;
  final int today;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final (icon, label) = switch (entry.kind) {
      PlanKind.learn => (Icons.menu_book_rounded, 'Module${entry.modules.length > 1 ? 's' : ''} ${entry.modules.join(', ')}'),
      PlanKind.review => (Icons.replay_rounded, 'Révision espacée + QCM faibles'),
      PlanKind.mock => (Icons.timer_rounded, 'Examen blanc complet'),
      PlanKind.rest => (Icons.self_improvement_rounded, 'Veille : relecture légère'),
      PlanKind.exam => (Icons.emoji_events_rounded, 'Examen CISA'),
    };
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: AppSurfaceCard(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        radius: 20,
        child: Row(
          children: [
            Icon(icon, color: theme.colorScheme.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_dayLabel(entry.day, today), style: theme.textTheme.labelMedium),
                  Text(label, style: theme.textTheme.titleSmall),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
