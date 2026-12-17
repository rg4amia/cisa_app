import 'package:flutter/material.dart';

import '../../widgets/app_components.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final brightness = theme.brightness == Brightness.dark ? 'Sombre' : 'Clair';
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 110),
      children: [
        const AppPageHeader(
          title: 'Réglages',
          subtitle: 'Personnalise l’affichage et les rappels de révision.',
        ),
        const SizedBox(height: 20),
        const AppSectionTitle(title: 'PRÉFÉRENCES'),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: AppTile(
                title: 'Thème',
                subtitle: brightness,
                icon: Icons.brightness_6_rounded,
                color: AppTints.blue,
                height: 150,
              ),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: AppTile(
                title: 'Rappels',
                subtitle: 'Bientôt disponible',
                icon: Icons.notifications_rounded,
                color: AppTints.green,
                height: 150,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        AppSurfaceCard(
          child: Row(
            children: [
              Icon(Icons.schedule_rounded, color: theme.colorScheme.primary),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Rythme conseillé', style: theme.textTheme.titleMedium),
                    Text('Une session de révision par jour', style: theme.textTheme.bodyMedium),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        AppSurfaceCard(
          color: AppTints.mint,
          child: const AppBullet(text: 'Tes modules restent disponibles hors ligne.'),
        ),
      ],
    );
  }
}
