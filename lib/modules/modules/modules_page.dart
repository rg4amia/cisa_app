import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/app_components.dart';
import '../home/home_controller.dart';
import '../progress/progress_controller.dart';
import 'cisa_domains.dart';
import 'module_detail_page.dart';

class ModulesPage extends StatefulWidget {
  const ModulesPage({super.key});

  @override
  State<ModulesPage> createState() => _ModulesPageState();
}

class _ModulesPageState extends State<ModulesPage> {
  int? _domain; // null = all

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();
    final theme = Theme.of(context);
    final progress = Get.find<ProgressController>();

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
          const SizedBox(height: 12),
          if (_domain != null) ...[
            Builder(builder: (_) {
              final d = CisaDomain.all.firstWhere((x) => x.id == _domain);
              return Padding(
                padding: const EdgeInsets.only(bottom: 12, left: 4),
                child: Text(
                  d.weight == null ? d.name : '${d.name} · ${d.weight} de l’examen',
                  style: theme.textTheme.labelMedium,
                ),
              );
            }),
          ],
          ...controller.modules
              .where((m) => _domain == null || CisaDomain.forModule(m.module).id == _domain)
              .map(
            (module) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: AppSurfaceCard(
                radius: 24,
                onTap: () {
                  controller.selectedModuleWeek.value = module.week;
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(builder: (_) => ModuleDetailPage(module: module)),
                  );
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
