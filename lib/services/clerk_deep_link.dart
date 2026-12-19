import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:clerk_flutter/clerk_flutter.dart';
import 'package:flutter/foundation.dart';

const clerkRedirectScheme = 'cisaform';
const clerkRedirectHost = 'auth';
const clerkOauthPath = '/oauth';
const clerkEmailLinkPath = '/email-link';

/// Retourne [uri] seulement si c'est un lien de redirection Clerk de l'app.
Uri? filterClerkDeepLink(Uri uri) {
  if (uri.scheme != clerkRedirectScheme) return null;
  if (uri.host != clerkRedirectHost) return null;
  final path = uri.path.endsWith('/') && uri.path.length > 1
      ? uri.path.substring(0, uri.path.length - 1)
      : uri.path;
  if (path == clerkOauthPath || path == clerkEmailLinkPath) return uri;
  return null;
}

/// Écoute les liens de l'app dès le démarrage, garde le dernier lien Clerk
/// et les rejoue vers Clerk quand le SDK s'abonne (flux avec tampon).
class ClerkDeepLinks {
  ClerkDeepLinks._(this._links);

  static ClerkDeepLinks? instance;

  final AppLinks _links;
  final _controller = StreamController<Uri?>();
  final _broadcast = StreamController<Uri>.broadcast();
  StreamSubscription<Uri>? _sub;
  String? _lastKey;

  /// Dernier lien Clerk reçu.
  Uri? latest;

  /// Flux tamponné pour `ClerkAuthConfig.deepLinkStream`.
  Stream<Uri?> get stream => _controller.stream;

  /// Flux direct pour l'UI (finalisation de session au retour du navigateur).
  Stream<Uri> get links => _broadcast.stream;

  static Future<ClerkDeepLinks> start() async {
    final deepLinks = ClerkDeepLinks._(AppLinks());
    instance = deepLinks;
    await deepLinks._start();
    return deepLinks;
  }

  Future<void> _start() async {
    _sub = _links.uriLinkStream.listen(
      _onLink,
      onError: (Object error) => debugPrint('[Clerk] app link error: $error'),
    );
    // Le lien qui a lancé l'app n'est pas toujours rejoué par le flux.
    try {
      final initial = await _links.getInitialLink();
      if (initial != null) _onLink(initial);
    } catch (error) {
      debugPrint('[Clerk] initial link error: $error');
    }
  }

  void _onLink(Uri uri) {
    debugPrint('[Clerk] deep link reçu: $uri');
    final matched = filterClerkDeepLink(uri);
    if (matched == null) return;
    final key = matched.toString();
    if (key == _lastKey) return;
    _lastKey = key;
    latest = matched;
    if (!_controller.isClosed) _controller.add(matched);
    if (!_broadcast.isClosed && _broadcast.hasListener) _broadcast.add(matched);
  }

  Future<void> dispose() async {
    await _sub?.cancel();
    _sub = null;
    if (identical(instance, this)) instance = null;
    await _controller.close();
    await _broadcast.close();
  }
}

/// Finalise la connexion Clerk après le retour du navigateur OAuth :
/// complète le sign-in (nonce), transfère sign-in/sign-up si besoin, puis
/// recharge le client pour récupérer la session créée côté serveur.
Future<void> completeClerkSignIn(ClerkAuthState auth, {Uri? link}) async {
  if (auth.user != null) return;

  final pending = link ?? ClerkDeepLinks.instance?.latest;
  if (pending != null) {
    final verification = auth.signIn?.verification;
    if (verification != null &&
        verification.status.isVerified == false &&
        verification.strategy.isSSO) {
      try {
        await auth.parseDeepLink(pending);
      } catch (error) {
        debugPrint('[Clerk] parseDeepLink error: $error');
      }
    }
  }

  // Un nouveau compte passe par un transfert sign-in → sign-up, et un
  // redémarrage à froid a besoin d'un rechargement du client. On réessaie
  // quelques fois car l'état serveur peut arriver avec un peu de retard.
  for (var attempt = 0; attempt < 3 && auth.user == null; attempt++) {
    try {
      if (_needsTransfer(auth)) await auth.transfer();
      if (auth.user == null) await auth.refreshClient();
      if (auth.user == null && _needsTransfer(auth)) await auth.transfer();
    } catch (error) {
      debugPrint('[Clerk] session completion error: $error');
    }
    if (auth.user == null) {
      await Future<void>.delayed(const Duration(milliseconds: 400));
    }
  }

  debugPrint(
    '[Clerk] session: user=${auth.user != null} '
    'signIn=${auth.signIn?.status} signUp=${auth.signUp?.status}',
  );
}

bool _needsTransfer(ClerkAuthState auth) =>
    auth.signIn?.isTransferable == true || auth.signUp?.isTransferable == true;
