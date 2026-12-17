import 'package:flutter/material.dart';

class QuizPage extends StatelessWidget {
  const QuizPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text('QCM d’entraînement', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 8),
        Text(
          'Mode examen, correction immédiate et suivi du score.',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 20),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Question exemple', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 12),
                const Text('Quelle est la première étape de la planification d’audit ?'),
                const SizedBox(height: 12),
                ...['Comprendre l’organisation et les risques', 'Réduire les tests substantifs', 'Demander l’avis du DSI']
                    .map((choice) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: OutlinedButton(
                            onPressed: () {},
                            style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
                            child: Align(alignment: Alignment.centerLeft, child: Text(choice)),
                          ),
                        )),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
