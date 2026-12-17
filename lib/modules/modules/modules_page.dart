import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/app_components.dart';
import '../home/home_controller.dart';
import 'module_content_view.dart';

class ModulesPage extends StatelessWidget {
  const ModulesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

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

      final selectedWeek = controller.selectedModuleWeek.value;
      final modules = controller.modules;

      return ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 110),
        children: [
          const AppPageHeader(
            title: 'Modules CISA',
            subtitle: 'Les 14 semaines du parcours avec objectifs, points clés et résumé.',
          ),
          const SizedBox(height: 16),
          ...modules.map(
            (module) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: AppSurfaceCard(
                padding: EdgeInsets.zero,
                radius: 28,
                child: ExpansionTile(
                  initiallyExpanded: module.week == selectedWeek,
                  onExpansionChanged: (expanded) {
                    if (expanded) {
                      controller.selectedModuleWeek.value = module.week;
                    }
                  },
                  tilePadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                  childrenPadding: const EdgeInsets.fromLTRB(18, 0, 18, 18),
                  leading: CircleAvatar(
                    radius: 22,
                    backgroundColor: Theme.of(context).colorScheme.primary.withValues(alpha: 0.10),
                    foregroundColor: Theme.of(context).colorScheme.primary,
                    child: Text('${module.week}', style: Theme.of(context).textTheme.titleMedium),
                  ),
                  title: Text('Semaine ${module.week} · Module ${module.module}'),
                  subtitle: Text(module.title),
                  children: [
                    const AppSectionTitle(title: 'Objectifs'),
                    const SizedBox(height: 8),
                    ...module.goals.map((goal) => AppBullet(text: goal)),
                    const SizedBox(height: 12),
                    const AppSectionTitle(title: 'Points clés'),
                    const SizedBox(height: 8),
                    ...module.keyPoints.map((point) => AppBullet(text: point)),
                    const SizedBox(height: 12),
                    const AppSectionTitle(title: 'Résumé'),
                    const SizedBox(height: 8),
                    Text(module.summary, style: Theme.of(context).textTheme.bodyLarge),
                    const SizedBox(height: 12),
                    const Divider(),
                    const SizedBox(height: 4),
                    const AppSectionTitle(title: 'COURS COMPLET'),
                    ModuleContentView(module: module.module),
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
