import 'package:clerk_auth/clerk_auth.dart' as clerk;
import 'package:clerk_flutter/clerk_flutter.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'app/app.dart';
import 'modules/auth/login_page.dart';
import 'modules/modules/cisa_module_repository.dart';
import 'services/clerk_config.dart';
import 'services/clerk_deep_link.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await dotenv.load(fileName: '.env');
  } catch (_) {
    // L’app démarre sans .env; la synchro et la connexion sont alors désactivées.
  }
  await CisaModuleRepository.create();

  final key = clerkPublishableKey;
  await AuthGate.load();

  ClerkDeepLinks? deepLinks;
  if (key.isNotEmpty && !kIsWeb) {
    try {
      deepLinks = await ClerkDeepLinks.start();
    } catch (error) {
      debugPrint('[Clerk] deep link setup error: $error');
    }
  }

  runApp(
    kIsWeb || key.isEmpty
        ? CisaApp(loginGatePassed: AuthGate.gatePassed)
        : ClerkAuth(
            config: ClerkAuthConfig(
              publishableKey: key,
              // Télémétrie Clerk (dev) inutile; évite l'exception non gérée
              // quand clerk-telemetry.com est injoignable.
              telemetryPeriod: Duration.zero,
              // L'app n'appelle pas l'API Clerk avec un jeton de session :
              // sans ce polling, une session révoquée en cache ne bloque
              // plus l'initialisation au démarrage.
              sessionTokenPolling: false,
              // Pas de rafraîchissement périodique du client (toutes les
              // ~10 s par défaut) : une réponse en erreur remplaçait la
              // session sauvegardée par un client vide, ce qui déconnectait
              // l'utilisateur au lancement suivant. Le client est rechargé
              // au démarrage, ce qui suffit à l'app.
              clientRefreshPeriod: Duration.zero,
              redirectionGenerator: _generateClerkRedirectUri,
              deepLinkStream: deepLinks?.stream,
            ),
            child: CisaApp(loginGatePassed: AuthGate.gatePassed),
          ),
  );
}

Uri? _generateClerkRedirectUri(BuildContext context, clerk.Strategy strategy) {
  if (strategy.isOauth) {
    return Uri(
      scheme: clerkRedirectScheme,
      host: clerkRedirectHost,
      path: clerkOauthPath,
    );
  }
  if (strategy.isEmailLink) {
    return Uri(
      scheme: clerkRedirectScheme,
      host: clerkRedirectHost,
      path: clerkEmailLinkPath,
    );
  }
  return null;
}
