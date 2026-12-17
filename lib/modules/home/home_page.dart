import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/app_components.dart';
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
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
      children: [
        const AppPageHeader(
          title: 'CISA Coach',
          subtitle: 'Prépare-toi au CISA avec des modules, des fiches et des examens blancs.',
        ),
        const SizedBox(height: 16),
        const AppFeatureCard(
          title: 'Parcours',
          subtitle: '24 semaines de progression guidée',
          icon: Icons.timeline_outlined,
        ),
        const SizedBox(height: 10),
        const AppFeatureCard(
          title: 'Examen blanc',
          subtitle: 'QCM chronométré et corrections',
          icon: Icons.timer_outlined,
        ),
        const SizedBox(height: 10),
        const AppFeatureCard(
          title: 'Révision rapide',
          subtitle: 'Fiches synthèse et points clés',
          icon: Icons.auto_stories_outlined,
        ),
        const SizedBox(height: 18),
        Text('Accès rapide aux 14 modules', style: theme.textTheme.titleLarge),
        const SizedBox(height: 10),
        Obx(
          () => controller.isLoadingModules.value
              ? const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Center(child: CircularProgressIndicator()),
                )
              : controller.modulesError.value != null
                  ? AppSurfaceCard(
                      color: theme.colorScheme.errorContainer,
                      borderColor: theme.colorScheme.error.withValues(alpha: 0.22),
                      radius: 24,
                      padding: const EdgeInsets.all(14),
                      child: Text(
                        controller.modulesError.value!,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onErrorContainer,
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
