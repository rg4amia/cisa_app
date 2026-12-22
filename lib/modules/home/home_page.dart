import 'package:clerk_flutter/clerk_flutter.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../services/clerk_config.dart';
import '../auth/login_page.dart';

import '../../widgets/app_components.dart';
import '../activity/focus_timer_page.dart';
import '../activity/today_card.dart';
import '../exam/mock_exam_page.dart';
import '../flashcards/flashcards_page.dart';
import '../plan/plan_controller.dart';
import '../plan/study_plan_page.dart';
import '../revision/srs_controller.dart';
import '../activity/activity_controller.dart';
import 'module_shortcuts.dart';
import '../modules/modules_page.dart';
import '../search/module_search_page.dart';
import '../quiz/quiz_page.dart';
import '../revision/revision_page.dart';
import '../settings/settings_page.dart';
import '../progress/progress_controller.dart';
import '../torromow/torromow_page.dart';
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
        body: SafeArea(
          child: AppGridBackground(
            child: Column(
              children: [
                if (clerkEnabled && !kIsWeb) const _SessionLostBanner(),
                Expanded(child: _pages[index]),
              ],
            ),
          ),
        ),
        bottomNavigationBar: AppFloatingNavBar(
          index: index,
          onChanged: controller.changeTab,
          items: [
            AppNavItem(Icons.home_rounded, 'home'.tr),
            AppNavItem(Icons.menu_book_rounded, 'modules'.tr),
            AppNavItem(Icons.quiz_rounded, 'quiz'.tr),
            AppNavItem(Icons.refresh_rounded, 'revision'.tr),
            AppNavItem(Icons.settings_rounded, 'settings'.tr),
          ],
        ),
      );
    });
  }
}

/// Bandeau affiché sur tout l'accueil quand l'utilisateur s'était connecté
/// mais que Clerk n'a pas pu restaurer sa session.
class _SessionLostBanner extends StatelessWidget {
  const _SessionLostBanner();

  @override
  Widget build(BuildContext context) {
    final auth = ClerkAuth.of(context);
    if (!AuthGate.wasSignedIn || auth.user != null) {
      return const SizedBox.shrink();
    }
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Material(
        color: theme.colorScheme.errorContainer,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 10, 8, 10),
          child: Row(
            children: [
              Icon(Icons.cloud_off_rounded, color: theme.colorScheme.onErrorContainer),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Session expirée : la synchronisation est en pause.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onErrorContainer,
                  ),
                ),
              ),
              TextButton(
                onPressed: LoginPage.open,
                child: const Text('Se connecter'),
              ),
            ],
          ),
        ),
      ),
    );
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
      physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),
      children: [
        const _Header(),
        const SizedBox(height: 20),
        FadeSlideIn(child: _ContinueCard(controller: controller)),
        const SizedBox(height: 12),
        FadeSlideIn(
          delay: const Duration(milliseconds: 60),
          child: TodayChecklistCard(
            onQuiz: () => controller.changeTab(2),
            onRevision: () => controller.changeTab(3),
            onModule: controller.openModuleNumber,
          ),
        ),
        const SizedBox(height: 24),
        AppSectionTitle(title: 'ACCÈS RAPIDE'.tr),
        const SizedBox(height: 10),
        FadeSlideIn(
          delay: const Duration(milliseconds: 100),
          child: _QuickActions(controller: controller),
        ),
        const SizedBox(height: 12),
        FadeSlideIn(
          delay: const Duration(milliseconds: 120),
          child: AppFeatureCard(
            title: 'torromow'.tr,
            subtitle: 'torromowSubtitle'.tr,
            icon: Icons.school_rounded,
            onTap: TorromowPage.open,
          ),
        ),
        const SizedBox(height: 24),
        AppSectionTitle(title: 'MA PROGRESSION'.tr),
        const SizedBox(height: 10),
        const FadeSlideIn(delay: Duration(milliseconds: 140), child: StreakCard()),
        const SizedBox(height: 12),
        const FadeSlideIn(delay: Duration(milliseconds: 180), child: WeeklySummaryCard()),
        const SizedBox(height: 12),
        const FadeSlideIn(delay: Duration(milliseconds: 220), child: _ExamPlanCard()),
        const SizedBox(height: 24),
        AppSectionTitle(
          title: 'MODULES'.tr,
          trailing: TextButton(
            onPressed: () => controller.openModules(),
            child: Text('Tout voir'),
          ),
        ),
        const SizedBox(height: 6),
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
                        style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onErrorContainer),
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

/// Greeting + compact status chips (streak, exam countdown).
class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final activity = Get.find<ActivityController>();
    final plan = Get.find<PlanController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const CisaLogo(size: 48),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_greeting(), style: theme.textTheme.headlineLarge),
                  const SizedBox(height: 4),
                  Text(
                    'Un petit pas chaque jour, c’est ça qui fait réussir.',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Obx(() {
          final streak = activity.streak;
          final left = plan.daysLeft;
          return Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _StatusChip(
                icon: streak > 0 ? '🔥' : '🌱',
                label: streak > 0 ? '$streak jour${streak > 1 ? 's' : ''} d’affilée' : 'Lance ta série',
              ),
              if (left != null && left >= 0)
                _StatusChip(
                  icon: '🎯',
                  label: left == 0 ? 'Examen aujourd’hui' : 'J-$left avant l’examen',
                  onTap: StudyPlanPage.open,
                )
              else
                _StatusChip(icon: '📅', label: 'Fixer la date d’examen', onTap: StudyPlanPage.open),
            ],
          );
        }),
      ],
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.icon, required this.label, this.onTap});

  final String icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: theme.colorScheme.surface,
      shape: StadiumBorder(side: BorderSide(color: theme.colorScheme.outline)),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(icon, style: const TextStyle(fontSize: 15)),
              const SizedBox(width: 6),
              Text(label, style: theme.textTheme.labelMedium),
            ],
          ),
        ),
      ),
    );
  }
}

/// Hero card: resume the next module with its title and progress.
class _ContinueCard extends StatelessWidget {
  const _ContinueCard({required this.controller});

  final HomeController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Obx(() {
      final progress = Get.find<ProgressController>();
      final next = progress.nextModule;
      final started = progress.doneCount > 0;
      final match = next == null ? const [] : controller.modules.where((m) => m.module == next).toList();
      final title = match.isEmpty ? null : match.first.title;
      final percent = (progress.ratio * 100).round();

      final card = context.tint(AppTints.blue);
      final onCard = readableOn(card);
      return AppSurfaceCard(
        color: card,
        radius: 28,
        padding: const EdgeInsets.all(22),
        onTap: () => controller.openModuleNumber(next ?? 1),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    next == null
                        ? 'Bravo !'
                        : started
                            ? 'Reprendre le cours'
                            : 'Commencer le cours',
                    style: theme.textTheme.headlineSmall?.copyWith(color: onCard),
                  ),
                ),
                Icon(Icons.arrow_forward_rounded, color: onCard),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              next == null
                  ? 'Les ${ProgressController.totalModules} modules sont terminés.'
                  : title == null
                      ? 'Module $next'
                      : 'Module $next · $title',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodyMedium?.copyWith(color: onCard.withValues(alpha: 0.88)),
            ),
            const SizedBox(height: 18),
            AppProgressBar(value: progress.ratio),
            const SizedBox(height: 8),
            Text(
              '${progress.doneCount} / ${ProgressController.totalModules} modules · $percent %',
              style: theme.textTheme.bodySmall?.copyWith(color: onCard.withValues(alpha: 0.72)),
            ),
          ],
        ),
      );
    });
  }
}

/// 2×2 shortcuts: QCM, Révision (with due badge), Examen blanc, Concentration.
class _QuickActions extends StatelessWidget {
  const _QuickActions({required this.controller});

  final HomeController controller;

  @override
  Widget build(BuildContext context) {
    final srs = Get.find<SrsController>();
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: AppTile(
                onTap: () => controller.changeTab(2),
                title: 'QCM',
                subtitle: 'S’entraîner',
                icon: Icons.quiz_rounded,
                color: context.tint(AppTints.green),
                height: 120,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Obx(() {
                final due = srs.dueCount;
                return AppTile(
                  onTap: () => controller.changeTab(3),
                  title: 'Révision',
                  subtitle: due == 0 ? 'À jour ✓' : '$due à revoir',
                  icon: Icons.refresh_rounded,
                  color: context.tint(AppTints.mint),
                  height: 120,
                );
              }),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: AppTile(
                onTap: ModuleSearchPage.open,
                title: 'Recherche',
                subtitle: 'Modules, tags et notes',
                icon: Icons.manage_search_rounded,
                color: context.tint(AppTints.blue),
                height: 120,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AppTile(
                onTap: () => controller.openModules(),
                title: 'Tous les modules',
                subtitle: 'Parcourir la liste',
                icon: Icons.view_list_rounded,
                color: context.tint(AppTints.green),
                height: 120,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: AppTile(
                onTap: MockExamPage.open,
                title: 'Examen blanc',
                subtitle: '150 questions',
                icon: Icons.assignment_rounded,
                color: context.tint(AppTints.mint),
                height: 120,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AppTile(
                onTap: FocusTimerPage.open,
                title: 'Concentration',
                subtitle: 'Minuteur',
                icon: Icons.timer_rounded,
                color: context.tint(AppTints.blue),
                height: 120,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        AppFeatureCard(
          title: 'Flashcards',
          subtitle: 'Mémorise les notions clés',
          icon: Icons.style_rounded,
          onTap: FlashcardsPage.open,
        ),
      ],
    );
  }
}

/// Exam countdown / study plan entry point.
class _ExamPlanCard extends StatelessWidget {
  const _ExamPlanCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final plan = Get.find<PlanController>();
    return Obx(() {
      final left = plan.daysLeft;
      final title = left == null
          ? 'Plan d’examen'
          : left < 0
              ? 'Examen passé'
              : left == 0
                  ? 'C’est le jour J !'
                  : 'J-$left avant l’examen';
      final subtitle = left == null
          ? 'Choisis ta date pour générer un planning'
          : 'Voir le planning jour par jour';
      final card = context.tint(AppTints.mint);
      final onCard = readableOn(card);
      return AppSurfaceCard(
        color: card,
        radius: 24,
        padding: const EdgeInsets.all(16),
        onTap: StudyPlanPage.open,
        child: Row(
          children: [
            Icon(Icons.event_available_rounded, color: onCard),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: theme.textTheme.titleMedium?.copyWith(color: onCard)),
                  Text(subtitle, style: theme.textTheme.bodySmall?.copyWith(color: onCard.withValues(alpha: 0.82))),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: onCard),
          ],
        ),
      );
    });
  }
}
