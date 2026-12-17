import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/app_components.dart';
import '../home/home_controller.dart';
import '../progress/progress_controller.dart';
import '../quiz/quiz_controller.dart';
import 'cisa_domains.dart';
import 'cisa_tags.dart';
import 'module_detail_page.dart';

class ModulesPage extends StatefulWidget {
  const ModulesPage({super.key});

  @override
  State<ModulesPage> createState() => _ModulesPageState();
}

class _ModulesPageState extends State<ModulesPage> {
  int? _domain; // null = all
  String? _tag; // null = all

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();
    final theme = Theme.of(context);
    final progress = Get.find<ProgressController>();
    final quiz = Get.find<QuizController>();

    return Obx(() {
      if (controller.isLoadingModules.value) {
        return const Center(child: CircularProgressIndicator());
      }

      final errorMessage = controller.modulesError.value;
      if (errorMessage != null) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(errorMessage, textAlign: TextAlign.center),
          ),
        );
      }

      return ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 110),
        children: [
          const AppPageHeader(
            title: 'Modules CISA',
            subtitle: '14 semaines pour préparer l’examen, domaine par domaine.',
          ),
          const SizedBox(height: 16),
          AppSurfaceCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: Text('Ma progression', style: theme.textTheme.titleMedium)),
                    Text('${progress.doneCount} / ${ProgressController.totalModules} modules',
                        style: theme.textTheme.labelLarge),
                  ],
                ),
                const SizedBox(height: 10),
                AppProgressBar(value: progress.ratio),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                AppPillChip(
                  label: 'Tous (${controller.modules.length})',
                  selected: _domain == null,
                  onTap: () => setState(() => _domain = null),
                ),
                for (final d in CisaDomain.all) ...[
                  const SizedBox(width: 8),
                  AppPillChip(
                    label: d.short,
                    selected: _domain == d.id,
                    onTap: () => setState(() => _domain = d.id),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 36,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                for (final t in allTags) ...[
                  _TagChip(
                    label: t,
                    selected: _tag == t,
                    onTap: () => setState(() => _tag = _tag == t ? null : t),
                  ),
                  const SizedBox(width: 8),
                ],
              ],
            ),
          ),
          const SizedBox(height: 14),
          if (_domain != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: _DomainSummary(domain: CisaDomain.all.firstWhere((x) => x.id == _domain)),
            ),
          ...controller.modules
              .where((m) =>
                  (_domain == null || CisaDomain.forModule(m.module).id == _domain) &&
                  (_tag == null || tagsOf(m.module).contains(_tag)))
              .map(
            (module) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: AppSurfaceCard(
                radius: 24,
                onTap: () {
                  controller.selectedModuleWeek.value = module.week;
                  ModuleDetailPage.open(module);
                },
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundColor: CisaDomain.forModule(module.module).color,
                      foregroundColor: theme.colorScheme.primary,
                      child: Text('${module.week}', style: theme.textTheme.titleMedium),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Semaine ${module.week} · Module ${module.module}',
                              style: theme.textTheme.titleMedium),
                          const SizedBox(height: 2),
                          Text(module.title, style: theme.textTheme.bodyMedium),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: [
                              for (final t in tagsOf(module.module))
                                _MiniTag('#$t', highlighted: t == _tag),
                              if (quiz.resultFor(module.module) != null)
                                _MiniTag('QCM ${quiz.resultFor(module.module)!.best} %', filled: true),
                            ],
                          ),
                        ],
                      ),
                    ),
                    if (progress.isDone(module.module))
                      Icon(Icons.check_circle_rounded, color: theme.colorScheme.primary)
                    else
                      Icon(Icons.chevron_right_rounded, color: theme.colorScheme.primary),
                  ],
                ),
              ),
            ),
          ),
        ],
      );
    });
  }
}

class _TagChip extends StatelessWidget {
  const _TagChip({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: selected ? theme.colorScheme.primary : theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: selected ? theme.colorScheme.primary : theme.colorScheme.outline, width: 1.2),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Text(
            '#$label',
            style: theme.textTheme.labelMedium?.copyWith(
              color: selected ? theme.colorScheme.onPrimary : theme.colorScheme.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}

class _MiniTag extends StatelessWidget {
  const _MiniTag(this.label, {this.highlighted = false, this.filled = false});

  final String label;
  final bool highlighted;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: filled
            ? AppTints.green
            : (highlighted ? AppTints.blue : theme.colorScheme.surface),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelMedium?.copyWith(fontSize: 11.5, color: theme.colorScheme.primary),
      ),
    );
  }
}

/// Domain card: weight on the exam, QCM note, modules done.
class _DomainSummary extends StatelessWidget {
  const _DomainSummary({required this.domain});

  final CisaDomain domain;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final quiz = Get.find<QuizController>();
    final progress = Get.find<ProgressController>();
    final modules = CisaDomain.modulesOf(domain.id);
    final score = quiz.domainScore(domain);
    final done = modules.where(progress.isDone).length;

    return FadeSlideIn(
      key: ValueKey(domain.id),
      offset: 12,
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(color: domain.color, borderRadius: BorderRadius.circular(28)),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(domain.weight == null ? domain.short : '${domain.short} · ${domain.weight} de l’examen',
                      style: theme.textTheme.labelMedium?.copyWith(color: theme.colorScheme.primary, letterSpacing: 0.4)),
                  const SizedBox(height: 2),
                  Text(domain.name, style: theme.textTheme.titleMedium?.copyWith(height: 1.25)),
                  const SizedBox(height: 8),
                  Text('$done / ${modules.length} modules terminés', style: theme.textTheme.bodyMedium),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(score == null ? '—' : '$score %', style: theme.textTheme.headlineMedium),
                Text('note QCM', style: theme.textTheme.labelMedium?.copyWith(color: theme.colorScheme.primary)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
