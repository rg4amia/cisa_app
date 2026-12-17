import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/app_components.dart';
import 'settings_controller.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = Get.find<SettingsController>();
    final theme = Theme.of(context);

    return Obx(() {
      final days = settings.studyDaysPerWeek.value;
      final rhythm = days == 7 ? 'Tous les jours' : '$days jours par semaine';

      return ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 110),
        children: [
          const AppPageHeader(
            title: 'Réglages',
            subtitle: 'Adapte l’affichage et ton rythme de préparation CISA.',
          ),
          const SizedBox(height: 24),
          const AppSectionTitle(title: 'PRÉFÉRENCES'),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: AppTile(
                  title: 'Thème',
                  subtitle: settings.themeLabel,
                  icon: Icons.brightness_6_rounded,
                  color: AppTints.blue,
                  height: 150,
                  onTap: () => _chooseTheme(context, settings),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: AppTile(
                  title: 'Rythme',
                  subtitle: rhythm,
                  icon: Icons.notifications_active_outlined,
                  color: AppTints.green,
                  height: 150,
                  onTap: () => _chooseStudyRhythm(context, settings),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          AppSurfaceCard(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Icon(Icons.schedule_rounded, color: theme.colorScheme.primary),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Objectif de préparation',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'Une session courte et régulière aide à retenir les notions CISA.',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          AppSurfaceCard(
            color: AppTints.mint,
            padding: const EdgeInsets.all(18),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.offline_pin_rounded),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Tes modules et QCM restent disponibles hors ligne.',
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    });
  }

  void _chooseTheme(BuildContext context, SettingsController settings) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Apparence', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              for (final entry in const [
                (
                  ThemeMode.system,
                  'Automatique',
                  Icons.settings_suggest_outlined,
                ),
                (ThemeMode.light, 'Clair', Icons.light_mode_outlined),
                (ThemeMode.dark, 'Sombre', Icons.dark_mode_outlined),
              ])
                Obx(() {
                  final selected = settings.themeMode.value == entry.$1;
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(entry.$3),
                    title: Text(entry.$2),
                    trailing: selected
                        ? const Icon(Icons.check_circle_rounded)
                        : null,
                    selected: selected,
                    onTap: () {
                      settings.setThemeMode(entry.$1);
                      Navigator.pop(context);
                    },
                  );
                }),
            ],
          ),
        ),
      ),
    );
  }

  void _chooseStudyRhythm(BuildContext context, SettingsController settings) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Rythme de révision',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 6),
              Text(
                'Choisis un objectif hebdomadaire. Il sert de repère dans tes réglages.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 10),
              for (final days in const [3, 5, 7])
                Obx(() {
                  final selected = settings.studyDaysPerWeek.value == days;
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      days == 7 ? 'Tous les jours' : '$days jours par semaine',
                    ),
                    trailing: selected
                        ? const Icon(Icons.check_circle_rounded)
                        : null,
                    selected: selected,
                    onTap: () {
                      settings.setStudyDaysPerWeek(days);
                      Navigator.pop(context);
                    },
                  );
                }),
            ],
          ),
        ),
      ),
    );
  }
}
