import 'package:app_links/app_links.dart';
import 'package:clerk_auth/clerk_auth.dart' as clerk;
import 'package:clerk_flutter/clerk_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'app/app.dart';
import 'modules/modules/cisa_module_repository.dart';
import 'services/clerk_config.dart';

const _clerkRedirectScheme = 'cisaform';
const _clerkRedirectHost = 'auth';
const _clerkOauthPath = '/oauth';
const _clerkEmailLinkPath = '/email-link';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await dotenv.load(fileName: '.env');
  } catch (_) {
    // L’app démarre sans .env; la synchro et la connexion sont alors désactivées.
  }
  await CisaModuleRepository.create();

  final key = clerkPublishableKey;
  final appLinks = AppLinks();

  runApp(
    key.isEmpty
        ? const CisaApp()
        : ClerkAuth(
            config: ClerkAuthConfig(
              publishableKey: key,
              // Télémétrie Clerk (dev) inutile; évite l'exception non gérée
              // quand clerk-telemetry.com est injoignable.
              telemetryPeriod: Duration.zero,
              redirectionGenerator: _generateClerkRedirectUri,
              deepLinkStream: appLinks.uriLinkStream.map(_handleClerkDeepLink),
            ),
            child: const CisaApp(),
          ),
  );
}

Uri? _generateClerkRedirectUri(BuildContext context, clerk.Strategy strategy) {
  if (strategy.isOauth) {
    return Uri(
      scheme: _clerkRedirectScheme,
      host: _clerkRedirectHost,
      path: _clerkOauthPath,
    );
  }
  if (strategy.isEmailLink) {
    return Uri(
      scheme: _clerkRedirectScheme,
      host: _clerkRedirectHost,
      path: _clerkEmailLinkPath,
    );
  }
  return null;
}

Uri? _handleClerkDeepLink(Uri uri) {
  debugPrint('[Clerk] deep link reçu: $uri');
  if (uri.scheme == _clerkRedirectScheme &&
      uri.host == _clerkRedirectHost &&
      (uri.path == _clerkOauthPath || uri.path == _clerkEmailLinkPath)) {
    return uri;
  }
  return null;
}
