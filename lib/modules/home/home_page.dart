import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/app_components.dart';
import '../activity/focus_timer_page.dart';
import '../activity/today_card.dart';
import '../modules/modules_page.dart';
import '../plan/plan_controller.dart';
import '../plan/study_plan_page.dart';
import '../quiz/quiz_page.dart';
import '../revision/revision_page.dart';
import '../settings/settings_page.dart';
import '../progress/progress_controller.dart';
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
        const SizedBox(height: 16),
        const FadeSlideIn(child: StreakCard()),
        const SizedBox(height: 12),
        const FadeSlideIn(child: WeeklySummaryCard()),
        const SizedBox(height: 12),
        FadeSlideIn(
          delay: const Duration(milliseconds: 80),
          child: TodayChecklistCard(
            onQuiz: () => controller.changeTab(2),
            onRevision: () => controller.changeTab(3),
            onModule: controller.openModuleNumber,
          ),
        ),
        const SizedBox(height: 12),
        Obx(() {
          final progress = Get.find<ProgressController>();
          final next = progress.nextModule;
          return AppSurfaceCard(
            color: AppTints.blue,
            radius: 28,
            padding: const EdgeInsets.all(20),
            onTap: () => controller.openModuleNumber(next ?? 1),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Parcours', style: theme.textTheme.titleLarge),
                const SizedBox(height: 4),
                Text(
                  next == null
                      ? 'Bravo, les 24 modules sont terminés'
                      : '${progress.doneCount} / ${ProgressController.totalModules} modules · reprendre au module $next',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 16),
                AppProgressBar(value: progress.ratio),
              ],
            ),
          );
        }),
        const SizedBox(height: 12),
        Obx(() {
          final plan = Get.find<PlanController>();
          final left = plan.daysLeft;
          return AppSurfaceCard(
            color: AppTints.mint,
            radius: 24,
            padding: const EdgeInsets.all(16),
            onTap: StudyPlanPage.open,
            child: Row(
              children: [
                Icon(Icons.event_available_rounded, color: theme.colorScheme.primary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    left == null
                        ? 'Plan d’examen : choisis ta date'
                        : left > 0
                            ? 'Examen dans $left jour${left > 1 ? 's' : ''} · voir le plan'
                            : left == 0
                                ? 'Examen aujourd’hui'
                                : 'Choisir une nouvelle date d’examen',
                    style: theme.textTheme.titleSmall,
                  ),
                ),
                const Icon(Icons.chevron_right_rounded),
              ],
            ),
          );
        }),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: AppTile(
                onTap: FocusTimerPage.open,
                title: 'Concentration',
                subtitle: 'Minuteur 25 min',
                icon: Icons.timer_outlined,
                color: AppTints.blue,
                height: 140,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AppTile(
                onTap: () => controller.changeTab(2),
                title: 'Examen blanc',
                subtitle: '150 questions · 4 h',
                icon: Icons.timer_rounded,
                color: AppTints.green,
                height: 140,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text('Les 24 modules', style: theme.textTheme.titleLarge),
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
                      onOpen: controller.openModule,
                    ),
        ),
      ],
    );
  }
}
