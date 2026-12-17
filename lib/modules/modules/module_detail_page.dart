import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/app_components.dart';
import '../progress/progress_controller.dart';
import '../quiz/quiz_controller.dart';
import '../quiz/quiz_session_page.dart';
import 'cisa_domains.dart';
import 'cisa_tags.dart';
import 'cisa_modules.dart';
import 'module_content_view.dart';

class ModuleDetailPage extends StatefulWidget {
  const ModuleDetailPage({super.key, required this.module});

  final CisaModuleContent module;

  /// Opens a module with a slide + fade transition.
  static void open(CisaModuleContent module) {
    Get.to<void>(
      () => ModuleDetailPage(module: module),
      transition: Transition.rightToLeftWithFade,
      duration: const Duration(milliseconds: 350),
    );
  }

  @override
  State<ModuleDetailPage> createState() => _ModuleDetailPageState();
}

class _ModuleDetailPageState extends State<ModuleDetailPage> {
  double _scale = 1.0;

  void _zoom(double delta) => setState(() => _scale = (_scale + delta).clamp(0.9, 1.4));

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final module = widget.module;
    final domain = CisaDomain.forModule(module.module);
    final progress = Get.find<ProgressController>();

    return Scaffold(
      body: SafeArea(
        child: AppGridBackground(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: SelectionArea(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 48),
                  children: [
                    Row(
                      children: [
                        IconButton.filledTonal(
                          onPressed: Get.back,
                          icon: const Icon(Icons.arrow_back_rounded),
                        ),
                        const Spacer(),
                        _ZoomButton(icon: Icons.text_decrease_rounded, onTap: () => _zoom(-0.1), enabled: _scale > 0.95),
                        const SizedBox(width: 8),
                        _ZoomButton(icon: Icons.text_increase_rounded, onTap: () => _zoom(0.1), enabled: _scale < 1.35),
                      ],
                    ),
                    const SizedBox(height: 14),
                    FadeSlideIn(child: _Hero(module: module, domain: domain)),
                    const SizedBox(height: 20),
                    MediaQuery(
                      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(_scale)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          FadeSlideIn(
                            delay: const Duration(milliseconds: 80),
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: CourseSection(
                                title: 'Aperçu du module',
                                icon: Icons.flag_rounded,
                                accent: domain.color,
                                initiallyExpanded: true,
                                child: _Overview(module: module),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(4, 8, 4, 12),
                            child: Text('COURS COMPLET', style: theme.textTheme.labelMedium?.copyWith(letterSpacing: 0.6)),
                          ),
                          ModuleContentView(module: module.module, accent: domain.color),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    _QuizButton(module: module.module),
                    const SizedBox(height: 10),
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 200),
                      child: Obx(() {
                        final done = progress.isDone(module.module);
                        return AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          transitionBuilder: (child, anim) => ScaleTransition(
                            scale: CurvedAnimation(parent: anim, curve: Curves.easeOutBack),
                            child: FadeTransition(opacity: anim, child: child),
                          ),
                          child: FilledButton.icon(
                            key: ValueKey(done),
                            style: done
                                ? FilledButton.styleFrom(
                                    backgroundColor: AppTints.green,
                                    foregroundColor: theme.colorScheme.primary,
                                  )
                                : null,
                            onPressed: () => progress.toggle(module.module),
                            icon: Icon(done ? Icons.check_circle_rounded : Icons.check_rounded),
                            label: Text(done ? 'Module terminé' : 'Marquer comme terminé'),
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ZoomButton extends StatelessWidget {
  const _ZoomButton({required this.icon, required this.onTap, required this.enabled});

  final IconData icon;
  final VoidCallback onTap;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return IconButton.filledTonal(onPressed: enabled ? onTap : null, icon: Icon(icon), tooltip: 'Taille du texte');
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.module, required this.domain});

  final CisaModuleContent module;
  final CisaDomain domain;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: domain.color, borderRadius: BorderRadius.circular(28)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'SEMAINE ${module.week} · MODULE ${module.module}',
            style: theme.textTheme.labelMedium?.copyWith(letterSpacing: 0.8, color: theme.colorScheme.primary),
          ),
          const SizedBox(height: 8),
          Text(module.title, style: theme.textTheme.headlineMedium?.copyWith(height: 1.15)),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _Pill(
                icon: Icons.layers_rounded,
                label: domain.weight == null ? domain.short : '${domain.short} · ${domain.weight}',
              ),
              if (module.module > 1) const _Pill(icon: Icons.schedule_rounded, label: '10 h'),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [for (final t in tagsOf(module.module)) _Pill(label: '#$t')],
          ),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({this.icon, required this.label});

  final IconData? icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.65), borderRadius: BorderRadius.circular(999)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 16, color: theme.colorScheme.primary),
            const SizedBox(width: 6),
          ],
          Text(label, style: theme.textTheme.labelMedium?.copyWith(color: theme.colorScheme.primary)),
        ],
      ),
    );
  }
}

class _Overview extends StatelessWidget {
  const _Overview({required this.module});

  final CisaModuleContent module;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    Widget label(String t) => Padding(
          padding: const EdgeInsets.only(top: 6, bottom: 10),
          child: Text(t, style: theme.textTheme.labelMedium?.copyWith(letterSpacing: 0.6)),
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        label('OBJECTIFS'),
        ...module.goals.map((g) => AppBullet(text: g)),
        label('POINTS CLÉS'),
        ...module.keyPoints.map((p) => AppBullet(text: p)),
        label('RÉSUMÉ'),
        Text(module.summary, style: theme.textTheme.bodyLarge?.copyWith(height: 1.6)),
      ],
    );
  }
}

class _QuizButton extends StatelessWidget {
  const _QuizButton({required this.module});

  final int module;

  @override
  Widget build(BuildContext context) {
    final quiz = Get.find<QuizController>();
    return Obx(() {
      if (!quiz.ready.value) return const SizedBox.shrink();
      final r = quiz.resultFor(module);
      final e = quiz.evalResultFor(module);
      return Column(
        children: [
          OutlinedButton.icon(
            onPressed: () => QuizSessionPage.open(
              title: 'Module $module · QCM',
              questions: quiz.questionsFor(module),
              resultKey: 'm$module',
            ),
            icon: const Icon(Icons.quiz_rounded),
            label: Text(r == null
                ? 'S’entraîner : QCM (${quiz.countFor(module)} questions)'
                : 'Refaire le QCM · meilleur ${r.best} %'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () => QuizSessionPage.open(
              title: 'Module $module · Évaluation',
              questions: quiz.evalFor(module),
              resultKey: 'e$module',
            ),
            icon: const Icon(Icons.assignment_turned_in_outlined),
            label: Text(e == null
                ? 'Évaluation de fin de module (${quiz.evalCountFor(module)} questions)'
                : 'Refaire l’évaluation · meilleur ${e.best} %'),
          ),
        ],
      );
    });
  }
}
