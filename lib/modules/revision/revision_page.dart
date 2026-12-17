import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/app_components.dart';
import '../modules/cisa_domains.dart';
import '../modules/cisa_modules.dart';
import '../quiz/quiz_controller.dart';
import '../quiz/quiz_models.dart';
import '../quiz/quiz_session_page.dart';

class RevisionPage extends StatefulWidget {
  const RevisionPage({super.key});

  @override
  State<RevisionPage> createState() => _RevisionPageState();
}

class _RevisionPageState extends State<RevisionPage> {
  final _search = TextEditingController();
  bool _onlyToReview = false;
  int? _expandedModule;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final quiz = Get.find<QuizController>();
    final theme = Theme.of(context);

    return Obx(() {
      final attempted = cisaModules
          .where((m) => quiz.resultFor(m.module) != null)
          .length;
      final needsReview = cisaModules.where((m) {
        final result = quiz.resultFor(m.module);
        return result == null || result.best < QuizController.passPct;
      }).length;
      final query = _search.text.trim().toLowerCase();
      final modules = cisaModules.where((module) {
        final result = quiz.resultFor(module.module);
        final matchesReview =
            !_onlyToReview ||
            result == null ||
            result.best < QuizController.passPct;
        final searchable =
            '${module.module} ${module.title} ${module.summary} '
                    '${module.goals.join(' ')} ${module.keyPoints.join(' ')}'
                .toLowerCase();
        return matchesReview && (query.isEmpty || searchable.contains(query));
      }).toList();

      return ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 110),
        children: [
          AppPageHeader(
            title: 'Révision',
            subtitle:
                'Reprends les notions clés et entraîne-toi sur les modules à renforcer.',
          ),
          const SizedBox(height: 16),
          AppSurfaceCard(
            color: AppTints.blue,
            radius: 24,
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.auto_stories_rounded,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 10),
                    Text('Ton parcours', style: theme.textTheme.titleMedium),
                    const Spacer(),
                    Text(
                      '$attempted / 14 testés',
                      style: theme.textTheme.labelLarge,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                AppProgressBar(value: attempted / cisaModules.length),
                const SizedBox(height: 8),
                Text(
                  needsReview == 0
                      ? 'Tous les modules testés atteignent ${QuizController.passPct} %.'
                      : '$needsReview module${needsReview > 1 ? 's' : ''} à revoir ou à tester.',
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _search,
            onChanged: (_) => setState(() {}),
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: 'Rechercher une notion ou un module',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _search.text.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Effacer la recherche',
                      onPressed: () {
                        _search.clear();
                        setState(() {});
                      },
                      icon: const Icon(Icons.close_rounded),
                    ),
              filled: true,
              fillColor: theme.colorScheme.surface,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: FilterChip(
              selected: _onlyToReview,
              avatar: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('À revoir ou à tester'),
              onSelected: (selected) =>
                  setState(() => _onlyToReview = selected),
            ),
          ),
          const SizedBox(height: 10),
          if (modules.isEmpty)
            AppSurfaceCard(
              child: Text(
                'Aucun module ne correspond à cette recherche.',
                style: theme.textTheme.bodyLarge,
              ),
            )
          else
            for (final module in modules)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _RevisionModuleCard(
                  module: module,
                  result: quiz.resultFor(module.module),
                  expanded: _expandedModule == module.module,
                  onTap: () => setState(() {
                    _expandedModule = _expandedModule == module.module
                        ? null
                        : module.module;
                  }),
                  onStartQuiz: () => QuizSessionPage.open(
                    title: 'Module ${module.module}',
                    questions: quiz.questionsFor(module.module),
                    resultKey: 'm${module.module}',
                  ),
                  quizReady: quiz.ready.value,
                  questionCount: quiz.countFor(module.module),
                ),
              ),
        ],
      );
    });
  }
}

class _RevisionModuleCard extends StatelessWidget {
  const _RevisionModuleCard({
    required this.module,
    required this.result,
    required this.expanded,
    required this.onTap,
    required this.onStartQuiz,
    required this.quizReady,
    required this.questionCount,
  });

  final CisaModuleContent module;
  final QuizResult? result;
  final bool expanded;
  final VoidCallback onTap;
  final VoidCallback onStartQuiz;
  final bool quizReady;
  final int questionCount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final domain = CisaDomain.forModule(module.module);
    final passed = result != null && result!.best >= QuizController.passPct;

    return AppSurfaceCard(
      padding: EdgeInsets.zero,
      radius: 22,
      child: Column(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(22),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: domain.color,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${module.module}',
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          module.title,
                          style: theme.textTheme.titleSmall,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          result == null
                              ? '${domain.short} · Pas encore testé'
                              : '${domain.short} · Meilleur score : ${result!.best} %',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (result != null)
                    Icon(
                      passed
                          ? Icons.check_circle_rounded
                          : Icons.replay_rounded,
                      color: passed
                          ? const Color(0xFF398455)
                          : theme.colorScheme.primary,
                    )
                  else
                    Icon(
                      Icons.chevron_right_rounded,
                      color: theme.colorScheme.primary,
                    ),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: expanded
                ? Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Divider(color: theme.colorScheme.outline),
                        Text(
                          module.summary,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 16),
                        const AppSectionTitle(title: 'OBJECTIFS À MAÎTRISER'),
                        const SizedBox(height: 10),
                        for (final goal in module.goals) AppBullet(text: goal),
                        const SizedBox(height: 6),
                        const AppSectionTitle(title: 'À RETENIR'),
                        const SizedBox(height: 10),
                        for (final point in module.keyPoints)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.push_pin_outlined,
                                  size: 18,
                                  color: theme.colorScheme.primary,
                                ),
                                const SizedBox(width: 9),
                                Expanded(
                                  child: Text(
                                    point,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      height: 1.45,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        const SizedBox(height: 4),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            onPressed: !quizReady || questionCount == 0
                                ? null
                                : onStartQuiz,
                            icon: const Icon(Icons.quiz_outlined),
                            label: Text(
                              quizReady
                                  ? 'Lancer le QCM · $questionCount questions'
                                  : 'Chargement du QCM…',
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}
