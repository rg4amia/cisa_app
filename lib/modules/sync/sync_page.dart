import 'package:clerk_flutter/clerk_flutter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../services/clerk_config.dart';
import '../../services/google_sheets_sync_service.dart';
import '../../widgets/app_components.dart';
import '../auth/login_page.dart';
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
                  signedInBuilder: (context, auth) {
                    if (auth.user == null) {
                      return const _SignedOut();
                    }
                    return _SignedInSync(auth: auth);
                  },
                  signedOutBuilder: (context, auth) => const _SignedOut(),
                  signingUpBuilder: (context, auth) => const _SignedOut(),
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
            'Ta session n’est plus active. Reconnecte-toi pour reprendre la synchronisation.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 14),
          FilledButton.icon(
            onPressed: LoginPage.open,
            icon: const Icon(Icons.login_rounded),
            label: const Text('Se connecter'),
          ),
        ],
      ),
    );
  }
}

class _SignedInSync extends StatefulWidget {
  const _SignedInSync({required this.auth});

  final ClerkAuthState auth;

  @override
  State<_SignedInSync> createState() => _SignedInSyncState();
}

class _SignedInSyncState extends State<_SignedInSync> {
  bool _autoSyncDone = false;

  SyncUser get _user => SyncUser(id: widget.auth.user!.id);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _syncOnce());
  }

  Future<void> _syncOnce() async {
    if (!mounted || _autoSyncDone) return;
    _autoSyncDone = true;
    await Get.find<SyncController>().syncNow(_user);
  }

  Future<void> _syncManual() => Get.find<SyncController>().syncNow(_user);

  String _formatLastSync(DateTime? value) {
    if (value == null) return 'Aucune sauvegarde envoyée pour le moment.';
    return 'Dernière sauvegarde : ${value.toLocal().toIso8601String()}';
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SyncController>();
    return Obx(
      () => AppSurfaceCard(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Connexion active', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 6),
            Text(
              controller.isSyncing.value
                  ? 'Sauvegarde en cours vers Google Sheets…'
                  : _formatLastSync(controller.lastSyncedAt.value),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            if (controller.lastError.value != null) ...[
              const SizedBox(height: 8),
              Text(
                controller.lastError.value!,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.error,
                    ),
              ),
            ],
            const SizedBox(height: 14),
            FilledButton.icon(
              onPressed: controller.isSyncing.value ? null : _syncManual,
              icon: controller.isSyncing.value
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.cloud_upload_rounded),
              label: Text(controller.isSyncing.value ? 'Sauvegarde...' : 'Sauvegarder maintenant'),
            ),
          ],
        ),
      ),
    );
  }
}
