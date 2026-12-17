import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../home/home_controller.dart';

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
        padding: const EdgeInsets.all(20),
        children: [
          Text('Modules CISA', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8),
          Text(
            'Les 14 semaines du parcours avec objectifs, points clés et résumé.',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 16),
          ...modules.map(
            (module) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: ExpansionTile(
                  initiallyExpanded: module.week == selectedWeek,
                  onExpansionChanged: (expanded) {
                    if (expanded) {
                      controller.selectedModuleWeek.value = module.week;
                    }
                  },
                  tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  leading: CircleAvatar(
                    backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                    child: Text('${module.week}'),
                  ),
                  title: Text('Semaine ${module.week} · Module ${module.module}'),
                  subtitle: Text(module.title),
                  children: [
                    _SectionTitle(title: 'Objectifs'),
                    const SizedBox(height: 8),
                    ...module.goals.map(
                      (goal) => _Bullet(text: goal),
                    ),
                    const SizedBox(height: 16),
                    _SectionTitle(title: 'Points clés'),
                    const SizedBox(height: 8),
                    ...module.keyPoints.map(
                      (point) => _Bullet(text: point),
                    ),
                    const SizedBox(height: 16),
                    _SectionTitle(title: 'Résumé'),
                    const SizedBox(height: 8),
                    Text(module.summary),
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

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(title, style: Theme.of(context).textTheme.titleMedium);
  }
}

class _Bullet extends StatelessWidget {
  const _Bullet({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 6),
            child: Icon(Icons.circle, size: 8),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
