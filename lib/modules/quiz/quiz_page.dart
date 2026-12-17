import 'package:flutter/material.dart';

import '../../widgets/app_components.dart';

class QuizPage extends StatelessWidget {
  const QuizPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 110),
      children: [
        const AppPageHeader(
          title: 'QCM d’entraînement',
          subtitle: 'Mode examen, correction immédiate et suivi du score.',
        ),
        const SizedBox(height: 20),
        AppSurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Question exemple', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 12),
              const Text('Quelle est la première étape de la planification d’audit ?'),
              const SizedBox(height: 12),
              AppChoiceButton(
                text: 'Comprendre l’organisation et les risques',
                selected: true,
                onTap: () {},
              ),
              const SizedBox(height: 10),
              AppChoiceButton(
                text: 'Réduire les tests substantifs',
                onTap: () {},
              ),
              const SizedBox(height: 10),
              AppChoiceButton(
                text: 'Demander l’avis du DSI',
                onTap: () {},
              ),
            ],
          ),
        ),
      ],
    );
  }
}
