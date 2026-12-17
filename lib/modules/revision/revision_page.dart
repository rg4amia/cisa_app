import 'package:flutter/material.dart';

import '../../widgets/app_components.dart';

class RevisionPage extends StatelessWidget {
  const RevisionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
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
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title),
      subtitle: Text(body),
      trailing: const Icon(Icons.chevron_right),
    );
  }
}
