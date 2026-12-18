import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/app_components.dart';
import 'sync_controller.dart';

class SyncPage extends StatefulWidget {
  const SyncPage({super.key});

  static void open() => Get.to<void>(() => const SyncPage(), transition: Transition.rightToLeftWithFade);

  @override
  State<SyncPage> createState() => _SyncPageState();
}

class _SyncPageState extends State<SyncPage> {
  final _urlController = TextEditingController();
  final _keyController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final sync = Get.find<SyncController>();
    _urlController.text = sync.webAppUrl.value;
    _keyController.text = sync.apiKey.value;
  }

  @override
  void dispose() {
    _urlController.dispose();
    _keyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sync = Get.find<SyncController>();

    return Scaffold(
      body: SafeArea(
        child: AppGridBackground(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const AppPageHeader(
                title: 'Connexion Google Sheets',
                subtitle: 'Connecte ton web app Apps Script pour synchroniser progression, tags et réglages UI/UX.',
              ),
              const SizedBox(height: 24),
              AppSurfaceCard(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      controller: _urlController,
                      decoration: const InputDecoration(
                        labelText: 'URL du web app Apps Script',
                        hintText: 'https://script.google.com/macros/s/.../exec',
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _keyController,
                      decoration: const InputDecoration(
                        labelText: 'Clé API',
                        hintText: 'Ta clé secrète Apps Script',
                      ),
                      obscureText: true,
                    ),
                    const SizedBox(height: 16),
                    Obx(() => FilledButton.icon(
                          onPressed: sync.isSyncing.value
                              ? null
                              : () async {
                                  await sync.configure(
                                    webAppUrl: _urlController.text,
                                    apiKey: _keyController.text,
                                  );
                                },
                          icon: const Icon(Icons.link_rounded),
                          label: Text(sync.isConnected.value ? 'Mettre à jour' : 'Connecter'),
                        )),
                    const SizedBox(height: 12),
                    Obx(() => Text(
                          sync.isConnected.value
                              ? 'Connecté. La synchro peut se faire hors ligne puis au retour du réseau.'
                              : 'Non connecté. Renseigne l’URL et la clé du web app Apps Script.',
                          style: Theme.of(context).textTheme.bodyMedium,
                        )),
                    Obx(() {
                      final error = sync.lastError.value;
                      if (error == null) return const SizedBox.shrink();
                      return Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Text(error, style: TextStyle(color: Theme.of(context).colorScheme.error)),
                      );
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              AppSurfaceCard(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Restaurer depuis le sheet'),
                    const SizedBox(height: 8),
                    Obx(() => FilledButton.tonalIcon(
                          onPressed: sync.isSyncing.value ? null : sync.importSnapshot,
                          icon: const Icon(Icons.download_rounded),
                          label: const Text('Importer la dernière sauvegarde'),
                        )),
                    const SizedBox(height: 8),
                    Obx(() => FilledButton.icon(
                          onPressed: sync.isSyncing.value ? null : sync.syncNow,
                          icon: const Icon(Icons.upload_rounded),
                          label: Text(sync.isSyncing.value ? 'Synchronisation…' : 'Synchroniser maintenant'),
                        )),
                    const SizedBox(height: 8),
                    Obx(() => TextButton(
                          onPressed: sync.isSyncing.value ? null : sync.disconnect,
                          child: const Text('Déconnecter'),
                        )),
                    const SizedBox(height: 8),
                    Obx(() => Text(
                          sync.lastSyncedAt.value == null
                              ? 'Aucune synchronisation encore.'
                              : 'Dernière synchro : ${sync.lastSyncedAt.value!.toLocal()}',
                          style: Theme.of(context).textTheme.bodySmall,
                        )),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
