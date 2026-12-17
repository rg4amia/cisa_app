import 'package:flutter/material.dart';

import '../../widgets/app_components.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness == Brightness.dark ? 'Sombre' : 'Clair';
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
      children: [
        const AppPageHeader(
          title: 'Réglages',
          subtitle: 'Personnalise l’affichage et les notifications de révision.',
        ),
        const SizedBox(height: 16),
        AppSurfaceCard(
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.brightness_6_outlined),
            title: const Text('Thème'),
            subtitle: Text('Mode actuel : $brightness'),
          ),
        ),
        const SizedBox(height: 12),
        const AppSurfaceCard(
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.notifications_outlined),
            title: Text('Rappels de révision'),
            subtitle: Text('À activer plus tard'),
          ),
        ),
      ],
    );
  }
}
