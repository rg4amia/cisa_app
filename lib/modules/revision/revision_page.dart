import 'package:flutter/material.dart';

class RevisionPage extends StatelessWidget {
  const RevisionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text('Révision rapide', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 8),
        Text(
          'Résumés, flashcards et rappels des notions à retenir.',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 16),
        const _RevisionTile(title: 'Risque inhérent', body: 'Risque avant contrôles.'),
        const _RevisionTile(title: 'Risque de contrôle', body: 'Risque que les contrôles de la direction échouent.'),
        const _RevisionTile(title: 'Risque de non-détection', body: 'Risque résiduel lié aux procédures d’audit.'),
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
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        child: ListTile(
          title: Text(title),
          subtitle: Text(body),
          trailing: const Icon(Icons.chevron_right),
        ),
      ),
    );
  }
}
