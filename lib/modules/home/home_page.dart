import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/app_components.dart';
import '../modules/modules_page.dart';
import '../quiz/quiz_page.dart';
import '../revision/revision_page.dart';
import '../settings/settings_page.dart';
import '../progress/progress_controller.dart';
import 'home_controller.dart';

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
        extendBody: true,
        body: SafeArea(child: AppGridBackground(child: _pages[index])),
        bottomNavigationBar: AppFloatingNavBar(
          index: index,
          onChanged: controller.changeTab,
          items: const [
            AppNavItem(Icons.home_rounded, 'Accueil'),
            AppNavItem(Icons.menu_book_rounded, 'Modules'),
            AppNavItem(Icons.quiz_rounded, 'QCM'),
            AppNavItem(Icons.refresh_rounded, 'Révision'),
            AppNavItem(Icons.settings_rounded, 'Réglages'),
          ],
        ),
      );
    });
  }
}

String _greeting() {
  final h = DateTime.now().hour;
  if (h < 6) return 'Bonne nuit 🌙';
  if (h < 12) return 'Bonjour ☀️';
  if (h < 18) return 'Bon après-midi 👋';
  return 'Bonsoir 🌆';
}

class _DashboardView extends StatelessWidget {
  const _DashboardView();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final controller = Get.find<HomeController>();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 110),
      children: [
        AppPageHeader(
          title: _greeting(),
          subtitle: 'Un petit pas chaque jour, c’est ça qui fait réussir.',
        ),
        const SizedBox(height: 24),
        FadeSlideIn(
          child: Obx(() {
            final progress = Get.find<ProgressController>();
            final next = progress.nextModule;
            final started = progress.doneCount > 0;
            return AppSurfaceCard(
              color: AppTints.blue,
              radius: 28,
              padding: const EdgeInsets.all(24),
              onTap: () => controller.openModuleNumber(next ?? 1),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    next == null
                        ? 'Bravo !'
                        : started
                            ? 'Reprendre'
                            : 'Commencer',
                    style: theme.textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    next == null
                        ? 'Les ${ProgressController.totalModules} modules sont terminés.'
                        : 'Module $next · ${progress.doneCount} / ${ProgressController.totalModules} terminés',
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 20),
                  AppProgressBar(value: progress.ratio),
                ],
              ),
            );
          }),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: AppTile(
                onTap: () => controller.changeTab(2),
                title: 'QCM',
                subtitle: 'S’entraîner',
                icon: Icons.quiz_rounded,
                color: AppTints.green,
                height: 130,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AppTile(
                onTap: () => controller.changeTab(3),
                title: 'Révision',
                subtitle: 'Revoir l’essentiel',
                icon: Icons.refresh_rounded,
                color: AppTints.mint,
                height: 130,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
