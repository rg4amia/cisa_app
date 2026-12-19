import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../widgets/app_components.dart';
import '../sync/sync_page.dart';
import 'settings_controller.dart';

const _dayLabels = ['Lun', 'Mar', 'Mer', 'Jeu', 'Ven', 'Sam', 'Dim'];

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = Get.find<SettingsController>();
    final theme = Theme.of(context);

    return Obx(() {
      final days = settings.studyDaysPerWeek;
      final rhythm = days == 7 ? 'Tous les jours' : '$days jours par semaine';
      final reminder = settings.reminderEnabled.value
          ? 'Tous les ${settings.reminderTime.value.format(context)}'
          : 'Désactivé';
      final scale = settings.textScale.value;
      final fontLabel = SettingsController.fonts.entries
              .where((e) => e.value == settings.fontFamily.value)
              .map((e) => e.key)
              .firstOrNull ??
          settings.fontFamily.value;
      final onSurface = theme.colorScheme.onSurface;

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
                  icon: settings.themeMode.value == ThemeMode.dark
                      ? Icons.dark_mode_rounded
                      : settings.themeMode.value == ThemeMode.light
                          ? Icons.light_mode_rounded
                          : Icons.brightness_auto_rounded,
                  color: context.tint(AppTints.blue),
                  height: 150,
                  onTap: () => _chooseTheme(context, settings),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: AppTile(
                  title: 'Rythme',
                  subtitle: rhythm,
                  icon: Icons.calendar_month_rounded,
                  color: context.tint(AppTints.green),
                  height: 150,
                  onTap: () => _chooseStudyRhythm(context, settings),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: AppTile(
                  title: 'Rappel',
                  subtitle: reminder,
                  icon: Icons.notifications_active_outlined,
                  color: context.tint(AppTints.mint),
                  height: 150,
                  onTap: () => _chooseReminder(context, settings),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: AppTile(
                  title: 'Police',
                  subtitle: fontLabel,
                  icon: Icons.font_download_outlined,
                  color: context.tint(AppTints.blue),
                  height: 150,
                  onTap: () => _chooseFont(context, settings),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const AppSectionTitle(title: 'LECTURE'),
          const SizedBox(height: 12),
          AppSurfaceCard(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.format_size_rounded, color: onSurface),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        'Taille du texte',
                        style: theme.textTheme.titleMedium?.copyWith(color: onSurface),
                      ),
                    ),
                    Text(
                      '${(scale * 100).round()} %',
                      style: theme.textTheme.labelLarge?.copyWith(color: theme.colorScheme.primary),
                    ),
                  ],
                ),
                Slider(
                  value: scale,
                  min: 0.8,
                  max: 1.5,
                  divisions: 14,
                  label: '${(scale * 100).round()} %',
                  onChanged: (v) => settings.textScale.value = v,
                  onChangeEnd: settings.setTextScale,
                ),
                const SizedBox(height: 4),
                Text(
                  'Aperçu : la sécurité des systèmes d’information repose sur la confidentialité, l’intégrité et la disponibilité.',
                  style: theme.textTheme.bodyLarge?.copyWith(color: onSurface),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => settings.setTextScale(1.0),
                    child: const Text('Réinitialiser'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          AppSurfaceCard(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Icon(Icons.schedule_rounded, color: onSurface),

                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Objectif de préparation',
                        style: theme.textTheme.titleMedium?.copyWith(color: onSurface),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'Une session courte et régulière aide à retenir les notions CISA.',
                        style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          const AppSectionTitle(title: 'SYNCHRO'),
          const SizedBox(height: 12),
          Builder(builder: (context) {
            final card = context.tint(AppTints.blue);
            final onCard = readableOn(card);
            return AppSurfaceCard(
              color: card,
              padding: const EdgeInsets.all(18),
              onTap: SyncPage.open,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.sync_rounded, color: onCard),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Google Sheets',
                          style: theme.textTheme.titleMedium?.copyWith(color: onCard),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Connexion à ton compte pour sauvegarder progression, tags et réglages.',
                          style: theme.textTheme.bodyMedium?.copyWith(color: onCard.withValues(alpha: 0.88)),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right_rounded, color: onCard),
                ],
              ),
            );
          }),
          const SizedBox(height: 14),
          Builder(builder: (context) {
            final card = context.tint(AppTints.mint);
            final onCard = readableOn(card);
            return AppSurfaceCard(
              color: card,
              padding: const EdgeInsets.all(18),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.offline_pin_rounded, color: onCard),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Tes modules et QCM restent disponibles hors ligne.',
                      style: theme.textTheme.bodyMedium?.copyWith(color: onCard.withValues(alpha: 0.88)),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      );
    });
  }

  void _sheet(BuildContext context, List<Widget> Function(BuildContext) children) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: children(context),
          ),
        ),
      ),
    );
  }

  void _chooseTheme(BuildContext context, SettingsController settings) {
    _sheet(context, (context) => [
          Text('Apparence', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          for (final entry in const [
            (ThemeMode.system, 'Automatique', 'Suit le réglage du téléphone', Icons.brightness_auto_rounded),
            (ThemeMode.light, 'Clair', 'Toujours en mode clair', Icons.light_mode_outlined),
            (ThemeMode.dark, 'Sombre', 'Toujours en mode sombre', Icons.dark_mode_outlined),
          ])
            Obx(() {
              final selected = settings.themeMode.value == entry.$1;
              return ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                leading: Icon(entry.$4),
                title: Text(entry.$2),
                subtitle: Text(entry.$3),
                trailing: selected ? const Icon(Icons.check_circle_rounded) : null,
                selected: selected,
                onTap: () {
                  settings.setThemeMode(entry.$1);
                  Navigator.pop(context);
                },
              );
            }),
        ]);
  }

  void _chooseFont(BuildContext context, SettingsController settings) {
    _sheet(context, (context) => [
          Text('Police', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          for (final e in SettingsController.fonts.entries)
            Obx(() {
              final selected = settings.fontFamily.value == e.value;
              return ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                title: Text(e.key, style: GoogleFonts.getFont(e.value, fontSize: 18)),
                subtitle: Text('Préparer le CISA, un domaine à la fois',
                    style: GoogleFonts.getFont(e.value)),
                trailing: selected ? const Icon(Icons.check_circle_rounded) : null,
                selected: selected,
                onTap: () {
                  settings.setFont(e.value);
                  Navigator.pop(context);
                },
              );
            }),
        ]);
  }

  void _chooseStudyRhythm(BuildContext context, SettingsController settings) {
    _sheet(context, (context) => [
          Text('Rythme de révision', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 6),
          Text('Choisis les jours où tu veux réviser.', style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 14),
          Obx(() => Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (var d = 1; d <= 7; d++)
                    FilterChip(
                      label: Text(_dayLabels[d - 1]),
                      selected: settings.studyDays.contains(d),
                      onSelected: (_) => settings.toggleDay(d),
                    ),
                ],
              )),
        ]);
  }

  void _chooseReminder(BuildContext context, SettingsController settings) {
    _sheet(context, (context) => [
          Text('Rappel de révision', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 6),
          Text('Une notification aux jours choisis dans « Rythme ».',
              style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 8),
          Obx(() => SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Activer le rappel'),
                value: settings.reminderEnabled.value,
                onChanged: (v) async {
                  final ok = await settings.setReminderEnabled(v);
                  if (!ok && context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Autorise les notifications dans les réglages du système.')),
                    );
                  }
                },
              )),
          Obx(() => ListTile(
                contentPadding: EdgeInsets.zero,
                enabled: settings.reminderEnabled.value,
                leading: const Icon(Icons.access_time_rounded),
                title: const Text('Heure du rappel'),
                trailing: Text(settings.reminderTime.value.format(context),
                    style: Theme.of(context).textTheme.titleMedium),
                onTap: settings.reminderEnabled.value
                    ? () async {
                        final t = await showTimePicker(
                          context: context,
                          initialTime: settings.reminderTime.value,
                        );
                        if (t != null) await settings.setReminderTime(t);
                      }
                    : null,
              )),
        ]);
  }
}
