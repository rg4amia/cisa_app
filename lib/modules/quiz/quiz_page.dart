import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/app_components.dart';
import '../modules/cisa_domains.dart';
import '../modules/cisa_modules.dart';
import '../exam/mock_exam_page.dart';
import 'open_eval_page.dart';
import 'quiz_controller.dart';
import 'quiz_models.dart';
import 'quiz_session_page.dart';
import 'weak_points_card.dart';

class QuizPage extends StatelessWidget {
  const QuizPage({super.key});

  Future<void> _startExam(BuildContext context) async {
    final go = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Lancer l’examen blanc ?'),
        content: const Text(
          '150 questions, 4 heures. La correction n’apparaît qu’à la fin et le chronomètre ne s’arrête pas. '
          'Prévois une plage sans interruption.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Plus tard')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Commencer')),
        ],
      ),
    );
    if (go ?? false) MockExamPage.open();
  }

  @override
  Widget build(BuildContext context) {
    final quiz = Get.find<QuizController>();
    final theme = Theme.of(context);

    return Obx(() {
      if (!quiz.ready.value) return const Center(child: CircularProgressIndicator());
      final mock = quiz.results[QuizController.mockKey];
      final exam = quiz.results[MockExamPage.resultKey];

      return ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 110),
        children: [
          AppPageHeader(
            title: 'QCM',
            subtitle: '${quiz.totalQuestions} questions issues de tes modules, avec correction justifiée.',
          ),
          const SizedBox(height: 20),
          FadeSlideIn(
            child: Builder(
              builder: (context) {
                final card = context.tint(AppTints.blue);
                final onCard = readableOn(card);
                return AppSurfaceCard(
              color: card,
              radius: 28,
              padding: const EdgeInsets.all(20),
              onTap: () => _startExam(context),
              child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(child: Text('Examen blanc complet', style: theme.textTheme.titleLarge?.copyWith(color: onCard))),
                          Icon(Icons.timer_rounded, size: 32, color: onCard),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '150 questions en 4 h, réparties selon le poids des 4 domaines du cours. Score estimé sur 200-800.',
                        style: theme.textTheme.bodyMedium?.copyWith(color: onCard.withValues(alpha: 0.88)),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          _Chip(
                            exam == null ? 'Pas encore tenté' : 'Meilleur : ${exam.best} %',
                            icon: Icons.emoji_events_outlined,
                            foreground: onCard,
                          ),
                          if (exam != null) ...[
                            const SizedBox(width: 8),
                            _Chip('${exam.attempts} essai${exam.attempts > 1 ? 's' : ''}', foreground: onCard),
                          ],
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          FadeSlideIn(
            delay: const Duration(milliseconds: 60),
            child: Builder(
              builder: (context) {
                final card = context.tint(AppTints.green);
                final onCard = readableOn(card);
                return AppSurfaceCard(
              color: card,
              radius: 24,
              padding: const EdgeInsets.all(16),
              onTap: () => QuizSessionPage.open(
                title: 'Mini-examen',
                questions: quiz.mixed(count: 20),
                resultKey: QuizController.mockKey,
              ),
              child: Row(
                children: [
                  Icon(Icons.bolt_rounded, color: onCard),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Mini-examen', style: theme.textTheme.titleMedium?.copyWith(color: onCard)),
                        Text(
                          mock == null ? '20 questions, correction immédiate' : '20 questions · meilleur ${mock.best} %',
                          style: theme.textTheme.bodySmall?.copyWith(color: onCard.withValues(alpha: 0.82)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
              },
            ),
          ),
          const SizedBox(height: 16),
          const FadeSlideIn(delay: Duration(milliseconds: 100), child: WeakPointsCard()),
          const SizedBox(height: 24),
          const AppSectionTitle(title: 'PAR DOMAINE'),
          const SizedBox(height: 12),
          for (var i = 0; i < CisaDomain.all.length; i++)
            FadeSlideIn(
              delay: Duration(milliseconds: 80 * (i + 1)),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: _DomainBlock(domain: CisaDomain.all[i]),
              ),
            ),
        ],
      );
    });
  }
}

class _Chip extends StatelessWidget {
  const _Chip(this.label, {this.icon, this.foreground});

  final String label;
  final IconData? icon;
  final Color? foreground;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bg = theme.colorScheme.surfaceContainerHighest;
    final onBg = foreground ?? readableOn(bg);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(color: bg.withValues(alpha: 0.88), borderRadius: BorderRadius.circular(999)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[Icon(icon, size: 16, color: onBg), const SizedBox(width: 6)],
          Text(label, style: theme.textTheme.labelMedium?.copyWith(color: onBg)),
        ],
      ),
    );
  }
}

/// Domain header with its note (average QCM score) and the quizzes of its modules.
class _DomainBlock extends StatelessWidget {
  const _DomainBlock({required this.domain});

  final CisaDomain domain;

  @override
  Widget build(BuildContext context) {
    final quiz = Get.find<QuizController>();
    final theme = Theme.of(context);
    final modules = CisaDomain.modulesOf(domain.id);
    final score = quiz.domainScore(domain);
    final attempted = quiz.attemptedIn(domain);

    final card = context.tint(domain.color);
    final onCard = readableOn(card);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(color: card, borderRadius: BorderRadius.circular(28)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          domain.weight == null ? domain.short : '${domain.short} · ${domain.weight}',
                          style: theme.textTheme.labelMedium?.copyWith(color: onCard, letterSpacing: 0.6),
                        ),
                        const SizedBox(height: 2),
                        Text(domain.name, style: theme.textTheme.titleMedium?.copyWith(height: 1.25, color: onCard)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(score == null ? '—' : '$score %', style: theme.textTheme.headlineMedium?.copyWith(color: onCard)),
                      Text('note', style: theme.textTheme.labelMedium?.copyWith(color: onCard)),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TweenAnimationBuilder<double>(
                tween: Tween(end: (score ?? 0) / 100),
                duration: const Duration(milliseconds: 700),
                curve: Curves.easeOutCubic,
                builder: (_, v, _) => AppProgressBar(value: v, height: 8),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Text('$attempted / ${modules.length} modules testés',
                        style: theme.textTheme.bodyMedium?.copyWith(color: onCard.withValues(alpha: 0.86))),
                  ),
                  TextButton.icon(
                    onPressed: () => QuizSessionPage.open(
                      title: domain.short == 'Socle' ? 'Socle' : '${domain.short} · mix',
                      questions: quiz.mixed(count: 15, modules: modules),
                    ),
                    style: TextButton.styleFrom(foregroundColor: onCard),
                    icon: const Icon(Icons.shuffle_rounded, size: 18),
                    label: const Text('Mix 15'),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        for (final m in modules) _ModuleQuizRow(module: m, domain: domain),
      ],
    );
  }
}

class _ModuleQuizRow extends StatelessWidget {
  const _ModuleQuizRow({required this.module, required this.domain});

  final int module;
  final CisaDomain domain;

  @override
  Widget build(BuildContext context) {
    final quiz = Get.find<QuizController>();
    final theme = Theme.of(context);
    final title = cisaModules.firstWhere((c) => c.module == module).title;

    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Builder(builder: (context) {
                  final badge = context.tint(domain.color);
                  return Container(
                    width: 36,
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: badge, shape: BoxShape.circle),
                    child: Text('$module', style: theme.textTheme.titleMedium?.copyWith(color: readableOn(badge))),
                  );
                }),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(title, maxLines: 2, overflow: TextOverflow.ellipsis, style: theme.textTheme.labelLarge),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _QuizAction(
                    label: 'QCM · ${quiz.countFor(module)} q.',
                    result: quiz.resultFor(module),
                    onTap: () => QuizSessionPage.open(
                      title: 'Module $module · QCM',
                      questions: quiz.questionsFor(module),
                      resultKey: 'm$module',
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _QuizAction(
                    label: 'Évaluation · /100',
                    result: quiz.fullResultFor(module),
                    onTap: () => OpenEvalPage.startFull(module),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _QuizAction extends StatelessWidget {
  const _QuizAction({required this.label, required this.result, required this.onTap});

  final String label;
  final QuizResult? result;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final r = result;
    final passed = r != null && r.best >= QuizController.passPct;
    final fill = r == null ? theme.colorScheme.surface : (passed ? context.okFill : context.koFill);
    final fg = r == null ? theme.colorScheme.onSurface : (passed ? context.okLine : context.koLine);
    return Material(
      color: fill,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              Expanded(
                child: Text(label, style: theme.textTheme.labelMedium?.copyWith(color: fg), maxLines: 1, overflow: TextOverflow.ellipsis),
              ),
              if (r == null)
                Icon(Icons.play_arrow_rounded, size: 18, color: fg)
              else
                Text('${r.best} %', style: theme.textTheme.labelLarge?.copyWith(color: fg)),
            ],
          ),
        ),
      ),
    );
  }
}
