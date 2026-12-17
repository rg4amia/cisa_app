import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness == Brightness.dark ? 'Sombre' : 'Clair';
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text('Réglages', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 12),
        Card(
          child: ListTile(
            leading: const Icon(Icons.brightness_6_outlined),
            title: const Text('Thème'),
            subtitle: Text('Mode actuel : $brightness'),
          ),
        ),
        const SizedBox(height: 12),
        const Card(
          child: ListTile(
            leading: Icon(Icons.notifications_outlined),
            title: Text('Rappels de révision'),
            subtitle: Text('À activer plus tard'),
          ),
        ),
      ],
    );
  }
}
