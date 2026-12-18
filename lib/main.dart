import 'package:clerk_flutter/clerk_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'app/app.dart';
import 'modules/modules/cisa_module_repository.dart';
import 'services/clerk_config.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await dotenv.load(fileName: '.env');
  } catch (_) {
    // L’app démarre sans .env; la synchro et la connexion sont alors désactivées.
  }
  await CisaModuleRepository.create();

  // La connexion est optionnelle : sans clé Clerk, l’app fonctionne sans compte.
  final key = clerkPublishableKey;
  runApp(
    key.isEmpty
        ? const CisaApp()
        : ClerkAuth(
            config: ClerkAuthConfig(publishableKey: key),
            child: const CisaApp(),
          ),
  );
}
