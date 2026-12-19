import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../auth/login_page.dart';
import '../../services/clerk_config.dart';
import '../../widgets/app_components.dart';

class SyncPage extends StatelessWidget {
  const SyncPage({super.key});

  static void open() => Get.to<void>(() => const SyncPage(), transition: Transition.rightToLeftWithFade);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: AppGridBackground(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const AppPageHeader(
                title: 'Synchronisation',
                subtitle: 'Sauvegarde progression, tags et réglages dans ton Google Sheet.',
              ),
              const SizedBox(height: 20),
              if (!clerkEnabled)
                const _InfoCard('Connexion indisponible : renseigne CLERK_PUBLISHABLE_KEY dans le fichier .env.')
              else
                const _SignedOut(),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => AppSurfaceCard(
        padding: const EdgeInsets.all(18),
        child: Text(text, style: Theme.of(context).textTheme.bodyMedium),
      );
}

class _SignedOut extends StatelessWidget {
  const _SignedOut();

  @override
  Widget build(BuildContext context) {
    return AppSurfaceCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Connecte-toi pour synchroniser', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 6),
          Text(
            'Cette page redirige maintenant vers la connexion custom de l’app.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 14),
          FilledButton.icon(
            onPressed: () => Get.to<void>(() => const LoginPage(), transition: Transition.downToUp),
            icon: const Icon(Icons.login_rounded),
            label: const Text('Ouvrir la connexion'),
          ),
        ],
      ),
    );
  }
}
