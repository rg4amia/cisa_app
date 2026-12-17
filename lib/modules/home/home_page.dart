import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../modules/modules_page.dart';
import '../quiz/quiz_page.dart';
import '../revision/revision_page.dart';
import '../settings/settings_page.dart';
import 'home_controller.dart';
import 'module_shortcuts.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  static final _pages = <Widget>[
    const _DashboardView(),
    const ModulesPage(),
    const QuizPage(),
    const RevisionPage(),
    const SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final index = controller.currentIndex.value;
      return Scaffold(
        body: SafeArea(child: _pages[index]),
        bottomNavigationBar: NavigationBar(
          selectedIndex: index,
          onDestinationSelected: controller.changeTab,
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Accueil'),
            NavigationDestination(icon: Icon(Icons.menu_book_outlined), label: 'Modules'),
            NavigationDestination(icon: Icon(Icons.quiz_outlined), label: 'QCM'),
            NavigationDestination(icon: Icon(Icons.refresh_outlined), label: 'Révision'),
            NavigationDestination(icon: Icon(Icons.settings_outlined), label: 'Réglages'),
          ],
        ),
      );
    });
  }
}

class _DashboardView extends StatelessWidget {
  const _DashboardView();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final controller = Get.find<HomeController>();

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text('CISA Coach', style: theme.textTheme.headlineLarge),
        const SizedBox(height: 8),
        Text(
          'Prépare-toi au CISA avec des modules, des fiches et des examens blancs.',
          style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 24),
        _SummaryCard(
          title: 'Parcours',
          subtitle: '24 semaines de progression guidée',
          icon: Icons.timeline_outlined,
        ),
        const SizedBox(height: 12),
        _SummaryCard(
          title: 'Examen blanc',
          subtitle: 'QCM chronométré et corrections',
          icon: Icons.timer_outlined,
        ),
        const SizedBox(height: 12),
        _SummaryCard(
          title: 'Révision rapide',
          subtitle: 'Fiches synthèse et points clés',
          icon: Icons.auto_stories_outlined,
        ),
        const SizedBox(height: 24),
        Text('Accès rapide aux 14 modules', style: theme.textTheme.titleLarge),
        const SizedBox(height: 12),
        Obx(
          () => controller.isLoadingModules.value
              ? const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Center(child: CircularProgressIndicator()),
                )
              : controller.modulesError.value != null
                  ? Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Text(
                        controller.modulesError.value!,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.error,
                        ),
                      ),
                    )
                  : ModuleShortcuts(
                      modules: controller.modules.toList(),
                      onOpen: controller.openModules,
                    ),
        ),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.title, required this.subtitle, required this.icon});

  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: theme.colorScheme.primary),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: theme.textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
