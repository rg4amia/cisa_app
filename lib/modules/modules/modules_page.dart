import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/app_components.dart';
import '../home/home_controller.dart';
import 'module_detail_page.dart';

class ModulesPage extends StatelessWidget {
  const ModulesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();
    final theme = Theme.of(context);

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
            subtitle: 'Les 14 semaines du parcours avec objectifs, points clés et cours complet.',
          ),
          const SizedBox(height: 16),
          ...controller.modules.map(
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
                      backgroundColor: theme.colorScheme.surface,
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
