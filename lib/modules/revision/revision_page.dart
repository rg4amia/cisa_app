import 'package:flutter/material.dart';

import '../../widgets/app_components.dart';

class RevisionPage extends StatelessWidget {
  const RevisionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 110),
      children: const [
        AppPageHeader(
          title: 'Révision rapide',
          subtitle: 'Résumés, flashcards et rappels des notions à retenir.',
        ),
        SizedBox(height: 16),
        AppSurfaceCard(
          child: _RevisionTile(title: 'Risque inhérent', body: 'Risque avant contrôles.'),
        ),
        SizedBox(height: 12),
        AppSurfaceCard(
          child: _RevisionTile(
            title: 'Risque de contrôle',
            body: 'Risque que les contrôles de la direction échouent.',
          ),
        ),
        SizedBox(height: 12),
        AppSurfaceCard(
          child: _RevisionTile(
            title: 'Risque de non-détection',
            body: 'Risque résiduel lié aux procédures d’audit.',
          ),
        ),
      ],
    );
  }
}

class _RevisionTile extends StatelessWidget {
  const _RevisionTile({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.textTheme.titleMedium),
              const SizedBox(height: 2),
              Text(body, style: theme.textTheme.bodyMedium),
            ],
          ),
        ),
        Icon(Icons.chevron_right_rounded, color: theme.colorScheme.primary),
      ],
    );
  }
}
