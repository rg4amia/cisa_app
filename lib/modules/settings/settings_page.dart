import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
      final fontLabel =
          SettingsController.fonts.entries
              .where((e) => e.value == settings.fontFamily.value)
              .map((e) => e.key)
              .firstOrNull ??
          settings.fontFamily.value;
      final onSurface = theme.colorScheme.onSurface;

      return ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 110),
        children: [
          AppPageHeader(
            title: 'settings'.tr,
            subtitle: 'Adapte l’affichage et ton rythme de préparation CISA.'.tr,
          ),
          const SizedBox(height: 24),
          AppSectionTitle(title: 'PRÉFÉRENCES'.tr),
          const SizedBox(height: 12),
          AppSurfaceCard(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('language'.tr, style: theme.textTheme.titleMedium),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    ChoiceChip(
                      label: const Text('Français'),
                      selected: settings.locale.value.languageCode == 'fr',
                      onSelected: (_) => settings.setLocale(const Locale('fr', 'FR')),
                    ),
                    ChoiceChip(
                      label: const Text('English'),
                      selected: settings.locale.value.languageCode == 'en',
                      onSelected: (_) => settings.setLocale(const Locale('en', 'US')),
                    ),
                  ],
                ),
              ],
            ),
          ),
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
                  onTap: () {
                    HapticFeedback.selectionClick();
                    _chooseTheme(context, settings);
                  },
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
                  onTap: () {
                    HapticFeedback.selectionClick();
                    _chooseStudyRhythm(context, settings);
                  },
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
                  onTap: () {
                    HapticFeedback.selectionClick();
                    _chooseReminder(context, settings);
                  },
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
                  onTap: () {
                    HapticFeedback.selectionClick();
                    _chooseFont(context, settings);
                  },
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
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: onSurface,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: context.tint(AppTints.blue),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        '${(scale * 100).round()} %',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: readableOn(context.tint(AppTints.blue)),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _ScaleButton(
                      icon: Icons.text_decrease_rounded,
                      label: 'Réduire le texte',
                      onTap: () => _bumpScale(settings, -0.05),
                    ),
                    Expanded(
                      child: Slider(
                        value: scale,
                        min: 0.8,
                        max: 1.5,
                        divisions: 14,
                        label: '${(scale * 100).round()} %',
                        semanticFormatterCallback: (v) =>
                            'Taille du texte ${(v * 100).round()} pour cent',
                        onChanged: (v) => settings.textScale.value = v,
                        onChangeEnd: settings.setTextScale,
                      ),
                    ),
                    _ScaleButton(
                      icon: Icons.text_increase_rounded,
                      label: 'Agrandir le texte',
                      onTap: () => _bumpScale(settings, 0.05),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  'APERÇU',
                  style: theme.textTheme.labelSmall?.copyWith(
                    letterSpacing: 0.6,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    'La sécurité des systèmes d’information repose sur la confidentialité, l’intégrité et la disponibilité.',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: onSurface,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: scale == 1.0
                        ? null
                        : () => settings.setTextScale(1.0),
                    icon: const Icon(Icons.restart_alt_rounded, size: 18),
                    label: const Text('Réinitialiser'),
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
                Icon(
                  Icons.lightbulb_outline_rounded,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Conseil',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: onSurface,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'Une session courte et régulière aide à retenir les notions CISA.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          AppSectionTitle(title: 'SYNCHRO'.tr),
          const SizedBox(height: 12),
          Builder(
            builder: (context) {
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
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: onCard,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Connexion à ton compte pour sauvegarder progression, tags et réglages.',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: onCard.withValues(alpha: 0.88),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.chevron_right_rounded, color: onCard),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 14),
          Builder(
            builder: (context) {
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
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: onCard.withValues(alpha: 0.88),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      );
    });
  }

  void _bumpScale(SettingsController settings, double delta) {
    HapticFeedback.selectionClick();
    final next = (settings.textScale.value + delta).clamp(0.8, 1.5);
    settings.setTextScale(double.parse(next.toStringAsFixed(2)));
  }

  void _sheet(
    BuildContext context,
    List<Widget> Function(BuildContext) children,
  ) {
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
    _sheet(
      context,
      (context) => [
        Text('Apparence', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        for (final entry in const [
          (
            ThemeMode.system,
            'Automatique',
            'Suit le réglage du téléphone',
            Icons.brightness_auto_rounded,
          ),
          (
            ThemeMode.light,
            'Clair',
            'Toujours en mode clair',
            Icons.light_mode_outlined,
          ),
          (
            ThemeMode.dark,
            'Sombre',
            'Toujours en mode sombre',
            Icons.dark_mode_outlined,
          ),
        ])
          Obx(() {
            final selected = settings.themeMode.value == entry.$1;
            return ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 2,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              leading: Icon(entry.$4),
              title: Text(entry.$2),
              subtitle: Text(entry.$3),
              trailing: selected
                  ? const Icon(Icons.check_circle_rounded)
                  : null,
              selected: selected,
              onTap: () {
                HapticFeedback.selectionClick();
                settings.setThemeMode(entry.$1);
                Navigator.pop(context);
              },
            );
          }),
      ],
    );
  }

  void _chooseFont(BuildContext context, SettingsController settings) {
    _sheet(
      context,
      (context) => [
        Text('Police', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        for (final e in SettingsController.fonts.entries)
          Obx(() {
            final selected = settings.fontFamily.value == e.value;
            return ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 2,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              title: Text(
                e.key,
                style: GoogleFonts.getFont(e.value, fontSize: 18),
              ),
              subtitle: Text(
                'Préparer le CISA, un domaine à la fois',
                style: GoogleFonts.getFont(e.value),
              ),
              trailing: selected
                  ? const Icon(Icons.check_circle_rounded)
                  : null,
              selected: selected,
              onTap: () {
                HapticFeedback.selectionClick();
                settings.setFont(e.value);
                Navigator.pop(context);
              },
            );
          }),
      ],
    );
  }

  void _chooseStudyRhythm(BuildContext context, SettingsController settings) {
    _sheet(
      context,
      (context) => [
        Text(
          'Rythme de révision',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 6),
        Text(
          'Choisis les jours où tu veux réviser.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 14),
        Obx(() => _dayPicker(context, settings, settings.studyDays.toSet())),
      ],
    );
  }

  Widget _dayPicker(
    BuildContext context,
    SettingsController settings,
    Set<int> selectedDays,
  ) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (var d = 1; d <= 7; d++)
              _dayChip(context, settings, d, selectedDays.contains(d), theme),
          ],
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            TextButton(
              onPressed: () => settings.setDays(const {1, 2, 3, 4, 5}),
              child: const Text('Jours ouvrés'),
            ),
            TextButton(
              onPressed: () => settings.setDays(const {1, 2, 3, 4, 5, 6, 7}),
              child: const Text('Tous les jours'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _dayChip(
    BuildContext context,
    SettingsController settings,
    int day,
    bool selected,
    ThemeData theme,
  ) {
    final background = selected
        ? theme.colorScheme.primary
        : theme.colorScheme.surfaceContainerHighest;
    final foreground = selected
        ? theme.colorScheme.onPrimary
        : theme.colorScheme.onSurface;
    return FilterChip(
      showCheckmark: false,
      backgroundColor: background,
      selectedColor: background,
      side: BorderSide(
        color: selected ? Colors.transparent : theme.colorScheme.outline,
      ),
      label: Text(
        _dayLabels[day - 1],
        style: theme.textTheme.labelLarge?.copyWith(
          color: foreground,
          fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
        ),
      ),
      selected: selected,
      onSelected: (value) {
        if (!value && settings.studyDays.length == 1) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Garde au moins un jour de révision.'),
            ),
          );
          return;
        }
        HapticFeedback.selectionClick();
        settings.toggleDay(day);
      },
    );
  }

  String _reminderSummary(BuildContext context, SettingsController settings) {
    final days = settings.studyDaysPerWeek;
    final when = days == 7
        ? 'tous les jours'
        : 'les $days jours choisis dans « Rythme »';
    return 'Une notification à ${settings.reminderTime.value.format(context)}, $when.';
  }

  void _chooseReminder(BuildContext context, SettingsController settings) {
    _sheet(
      context,
      (context) => [
        Text(
          'Rappel de révision',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 6),
        Obx(
          () => Text(
            _reminderSummary(context, settings),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
        const SizedBox(height: 8),
        Obx(
          () => SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Activer le rappel'),
            value: settings.reminderEnabled.value,
            onChanged: (v) async {
              HapticFeedback.selectionClick();
              final ok = await settings.setReminderEnabled(v);
              if (!ok && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Autorise les notifications dans les réglages du système.',
                    ),
                  ),
                );
              }
            },
          ),
        ),
        Obx(
          () => ListTile(
            contentPadding: EdgeInsets.zero,
            enabled: settings.reminderEnabled.value,
            leading: const Icon(Icons.access_time_rounded),
            title: const Text('Heure du rappel'),
            trailing: Text(
              settings.reminderTime.value.format(context),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            onTap: settings.reminderEnabled.value
                ? () async {
                    final t = await showTimePicker(
                      context: context,
                      initialTime: settings.reminderTime.value,
                    );
                    if (t != null) await settings.setReminderTime(t);
                  }
                : null,
          ),
        ),
      ],
    );
  }
}

/// Small round button used for the A− / A+ text size steps.
class _ScaleButton extends StatelessWidget {
  const _ScaleButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return IconButton.outlined(
      onPressed: onTap,
      tooltip: label,
      icon: Icon(icon, size: 20),
      style: IconButton.styleFrom(
        minimumSize: const Size(44, 44),
        side: BorderSide(color: theme.colorScheme.outline),
      ),
    );
  }
}
