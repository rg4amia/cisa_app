import 'package:clerk_flutter/clerk_flutter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../services/clerk_config.dart';
import '../../services/google_sheets_sync_service.dart';
import '../../widgets/app_components.dart';
import 'sync_controller.dart';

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
                ClerkAuthBuilder(
                  signedInBuilder: (context, auth) => _SyncActions(auth: auth),
                  signedOutBuilder: (context, auth) => const _SignedOut(),
                ),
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
            'Ton compte identifie tes données dans le sheet. L’app reste utilisable sans compte.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 14),
          FilledButton.icon(
            onPressed: () => Get.to<void>(() => const _SignInPage(), transition: Transition.downToUp),
            icon: const Icon(Icons.login_rounded),
            label: const Text('Se connecter'),
          ),
        ],
      ),
    );
  }
}

/// Écran de connexion Clerk (e-mail, Google, Apple selon le dashboard).
class _SignInPage extends StatelessWidget {
  const _SignInPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Connexion')),
      body: SafeArea(
        child: ClerkErrorListener(
          child: ClerkAuthBuilder(
            signedInBuilder: (context, auth) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (Get.currentRoute != '/' && Navigator.of(context).canPop()) Get.back<void>();
              });
              return const Center(child: CircularProgressIndicator());
            },
            signedOutBuilder: (context, auth) => const Padding(
              padding: EdgeInsets.all(16),
              child: ClerkAuthentication(),
            ),
          ),
        ),
      ),
    );
  }
}

class _SyncActions extends StatelessWidget {
  const _SyncActions({required this.auth});

  final ClerkAuthState auth;

  @override
  Widget build(BuildContext context) {
    final sync = Get.find<SyncController>();
    final theme = Theme.of(context);
    final user = auth.user;
    final syncUser = user == null ? null : SyncUser(id: user.id, email: user.email);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppSurfaceCard(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Icon(Icons.account_circle_rounded, color: theme.colorScheme.primary),
              const SizedBox(width: 12),
              Expanded(
                child: Text(user?.email ?? 'Compte connecté', style: theme.textTheme.titleSmall),
              ),
              TextButton(onPressed: auth.signOut, child: const Text('Se déconnecter')),
            ],
          ),
        ),
        const SizedBox(height: 16),
        AppSurfaceCard(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Obx(() => Text(
                    sync.isConnected.value
                        ? 'Google Sheets configuré. La synchro peut se faire hors ligne puis au retour du réseau.'
                        : 'Google Sheets non configuré : renseigne GOOGLE_SHEETS_WEBAPP_URL et GOOGLE_SHEETS_API_KEY dans .env.',
                    style: theme.textTheme.bodyMedium,
                  )),
              const SizedBox(height: 14),
              Obx(() => FilledButton.icon(
                    onPressed: sync.isSyncing.value || !sync.isConnected.value || syncUser == null
                        ? null
                        : () => sync.syncNow(syncUser),
                    icon: const Icon(Icons.upload_rounded),
                    label: Text(sync.isSyncing.value ? 'Synchronisation…' : 'Synchroniser maintenant'),
                  )),
              const SizedBox(height: 8),
              Obx(() => FilledButton.tonalIcon(
                    onPressed: sync.isSyncing.value || !sync.isConnected.value || syncUser == null
                        ? null
                        : () => sync.importSnapshot(syncUser),
                    icon: const Icon(Icons.download_rounded),
                    label: const Text('Importer la dernière sauvegarde'),
                  )),
              const SizedBox(height: 12),
              Obx(() => Text(
                    sync.lastSyncedAt.value == null
                        ? 'Aucune synchronisation encore.'
                        : 'Dernière synchro : ${sync.lastSyncedAt.value!.toLocal()}',
                    style: theme.textTheme.bodySmall,
                  )),
              Obx(() {
                final error = sync.lastError.value;
                if (error == null) return const SizedBox.shrink();
                return Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(error, style: TextStyle(color: theme.colorScheme.error)),
                );
              }),
            ],
          ),
        ),
      ],
    );
  }
}
