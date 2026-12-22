import 'dart:async';

import 'package:clerk_auth/clerk_auth.dart' as clerk;
import 'package:clerk_flutter/clerk_flutter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../services/clerk_config.dart';
import '../../services/clerk_deep_link.dart';
import '../../widgets/app_components.dart';
import '../home/home_binding.dart';
import '../home/home_page.dart';

bool _navigated = false;

/// Mémorise le passage de l'écran de connexion entre deux lancements.
class AuthGate {
  AuthGate._();

  static const _kGatePassed = 'auth.login_gate_passed';
  static const _kWasSignedIn = 'auth.was_signed_in';

  /// L'écran de connexion a déjà été franchi (connecté ou sans compte) :
  /// l'app ouvre directement l'accueil, la session Clerk se restaure seule.
  static bool gatePassed = false;

  /// Le dernier passage s'est fait avec un compte Clerk (et non « sans
  /// compte ») : si la session manque, l'accueil propose de se reconnecter.
  static bool wasSignedIn = false;

  static Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      gatePassed = prefs.getBool(_kGatePassed) ?? false;
      wasSignedIn = prefs.getBool(_kWasSignedIn) ?? false;
    } catch (_) {
      // Stockage local indisponible : l'écran de connexion s'affichera.
    }
  }

  static Future<void> _save({required bool passed, required bool signedIn}) async {
    gatePassed = passed;
    wasSignedIn = signedIn;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_kGatePassed, passed);
      await prefs.setBool(_kWasSignedIn, signedIn);
    } catch (_) {
      // Stockage local indisponible : l'écran de connexion réapparaîtra.
    }
  }
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  static void open() {
    _navigated = false;
    AuthGate._save(passed: false, signedIn: AuthGate.wasSignedIn);
    Get.offAll<void>(() => const LoginPage(), transition: Transition.fadeIn);
  }

  /// Continue sans compte : on ouvre l'accueil.
  static void skip({bool signedIn = false}) {
    AuthGate._save(passed: true, signedIn: signedIn);
    Get.offAll<void>(
      () => const HomePage(),
      binding: HomeBinding(),
      transition: Transition.fadeIn,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return _ResumeRefresher(
      child: ClerkErrorListener(
        handler: (context, error) async {
          debugPrint('[Clerk] erreur: ${error.message}');
          ScaffoldMessenger.maybeOf(context)?.showSnackBar(
            SnackBar(content: Text(error.message)),
          );
        },
        child: ClerkAuthBuilder(
        signedInBuilder: (context, auth) {
          // Une seule navigation, même si le builder est rappelé plusieurs fois.
          if (!_navigated) {
            _navigated = true;
            WidgetsBinding.instance.addPostFrameCallback((_) => skip(signedIn: true));
          }
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        },
        signingUpBuilder: (context, auth) => _SignUpView(auth: auth),
        signedOutBuilder: (context, auth) => Scaffold(
          body: SafeArea(
            child: AppGridBackground(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 28),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 440),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        FadeSlideIn(
                          child: Column(
                            children: [
                              const CisaLogo(size: 92),
                              const SizedBox(height: 18),
                              Text(
                                'My Cisa',
                                textAlign: TextAlign.center,
                                style: theme.textTheme.headlineLarge,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Prépare ta certification CISA, un petit pas chaque jour.',
                                textAlign: TextAlign.center,
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 28),
                        FadeSlideIn(
                          delay: const Duration(milliseconds: 80),
                          child: clerkEnabled ? const _SignInCard() : const _UnavailableCard(),
                        ),
                        const SizedBox(height: 16),
                        FadeSlideIn(
                          delay: const Duration(milliseconds: 160),
                          child: Column(
                            children: [
                              TextButton.icon(
                                onPressed: skip,
                                icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                                label: const Text('Continuer sans compte'),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Ta progression reste sur cet appareil jusqu’à ta connexion.',
                                textAlign: TextAlign.center,
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      ),
    );
  }
}

/// Suite de la création de compte après OAuth : si l'instance Clerk demande
/// des champs supplémentaires (nom d'utilisateur, téléphone…), le SDK les
/// collecte ici puis crée la session.
class _SignUpView extends StatelessWidget {
  const _SignUpView({required this.auth});

  final ClerkAuthState auth;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: AppGridBackground(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 28),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Center(child: CisaLogo(size: 72)),
                    const SizedBox(height: 16),
                    AppSurfaceCard(
                      radius: 30,
                      padding: const EdgeInsets.all(20),
                      color: theme.colorScheme.surface,
                      borderColor: theme.colorScheme.outline,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'Terminer la création du compte',
                            style: theme.textTheme.titleLarge,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Complète les informations demandées par Clerk pour activer ta session.',
                            style: theme.textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 16),
                          const ClerkAuthentication(),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: () => auth.resetClient(),
                      child: const Text('Annuler et revenir à la connexion'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SignInCard extends StatefulWidget {
  const _SignInCard();

  @override
  State<_SignInCard> createState() => _SignInCardState();
}

class _SignInCardState extends State<_SignInCard> {
  String? _pendingLabel;
  String? _error;

  Future<void> _signIn(clerk.Strategy strategy, String label) async {
    if (_pendingLabel != null) return;
    setState(() {
      _pendingLabel = label;
      _error = null;
    });
    try {
      final auth = ClerkAuth.of(context, listen: false);
      await auth.ssoSignIn(
        context,
        strategy,
        onError: (error) {
          if (!mounted) return;
          setState(() {
            _error = 'Connexion impossible : ${error.toString()}';
            _pendingLabel = null;
          });
        },
      );
    } catch (error) {
      if (mounted) {
        setState(() {
          _error = 'Connexion impossible : $error';
          _pendingLabel = null;
        });
      }
    } finally {
      if (mounted && _pendingLabel != null) {
        setState(() => _pendingLabel = null);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final busy = _pendingLabel != null;
    return AppSurfaceCard(
      radius: 30,
      padding: const EdgeInsets.all(20),
      color: theme.colorScheme.surface,
      borderColor: theme.colorScheme.outline,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Connexion', style: theme.textTheme.titleLarge),
          const SizedBox(height: 4),
          Text(
            'Choisis un fournisseur pour retrouver ta progression partout.',
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 18),
          _ProviderButton(
            label: 'Continuer avec Google',
            icon: Icons.g_mobiledata_rounded,
            brandColor: const Color(0xFF1A73E8),
            loading: _pendingLabel == 'Google',
            onPressed: busy ? null : () => _signIn(clerk.Strategy.oauthGoogle, 'Google'),
          ),
          const SizedBox(height: 10),
          _ProviderButton(
            label: 'Continuer avec Apple',
            icon: Icons.apple_rounded,
            brandColor: const Color(0xFF111111),
            loading: _pendingLabel == 'Apple',
            onPressed: busy ? null : () => _signIn(clerk.Strategy.oauthApple, 'Apple'),
          ),
          const SizedBox(height: 10),
          _ProviderButton(
            label: 'Continuer avec GitHub',
            icon: Icons.code_rounded,
            brandColor: const Color(0xFF24292F),
            loading: _pendingLabel == 'GitHub',
            onPressed: busy ? null : () => _signIn(clerk.Strategy.oauthGithub, 'GitHub'),
          ),
          if (busy) ...[
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(
                  width: 15,
                  height: 15,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                const SizedBox(width: 10),
                Text(
                  'Ouverture du navigateur $_pendingLabel…',
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
          ],
          if (_error case final error?) ...[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: theme.colorScheme.error.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: theme.colorScheme.error.withValues(alpha: 0.35),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.error_outline_rounded, size: 20, color: theme.colorScheme.error),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      error,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: Divider(color: theme.colorScheme.outline)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text('Sécurisé par Clerk', style: theme.textTheme.labelMedium),
              ),
              Expanded(child: Divider(color: theme.colorScheme.outline)),
            ],
          ),
        ],
      ),
    );
  }
}

class _UnavailableCard extends StatelessWidget {
  const _UnavailableCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final card = context.tint(AppTints.mint);
    final onCard = readableOn(card);
    return AppSurfaceCard(
      radius: 30,
      padding: const EdgeInsets.all(18),
      color: card,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Connexion indisponible', style: theme.textTheme.titleLarge?.copyWith(color: onCard)),
          const SizedBox(height: 8),
          Text(
            'Tu peux utiliser l’application sans compte pour le moment.',
            style: theme.textTheme.bodyMedium?.copyWith(color: onCard.withValues(alpha: 0.88)),
          ),
        ],
      ),
    );
  }
}

/// Au retour du navigateur (OAuth), finalise la session Clerk si le lien
/// n'a pas déjà créé la session.
class _ResumeRefresher extends StatefulWidget {
  const _ResumeRefresher({required this.child});

  final Widget child;

  @override
  State<_ResumeRefresher> createState() => _ResumeRefresherState();
}

class _ResumeRefresherState extends State<_ResumeRefresher>
    with WidgetsBindingObserver {
  StreamSubscription<Uri>? _linkSub;
  Timer? _linkTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _linkSub = ClerkDeepLinks.instance?.links.listen((_) {
      // Laisse le SDK traiter le lien, puis vérifie que la session existe.
      _linkTimer?.cancel();
      _linkTimer = Timer(const Duration(milliseconds: 500), _sync);
    });
    // Démarrage à froid : le lien a été reçu avant l'ouverture de la page,
    // donc le flux broadcast ne le rejouera pas.
    if (clerkEnabled && ClerkDeepLinks.instance?.latest != null) {
      _linkTimer?.cancel();
      _linkTimer = Timer(const Duration(milliseconds: 500), _sync);
    }
  }

  @override
  void dispose() {
    _linkTimer?.cancel();
    _linkSub?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed || !clerkEnabled) return;
    _linkTimer?.cancel();
    _linkTimer = Timer(const Duration(milliseconds: 500), _sync);
  }

  Future<void> _sync() async {
    if (!mounted || !clerkEnabled) return;
    try {
      final auth = ClerkAuth.of(context, listen: false);
      if (auth.user != null) return;
      await completeClerkSignIn(auth);
    } catch (error) {
      debugPrint('[Clerk] resume sync error: $error');
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

class _ProviderButton extends StatelessWidget {
  const _ProviderButton({
    required this.label,
    required this.icon,
    required this.brandColor,
    required this.onPressed,
    this.loading = false,
  });

  final String label;
  final IconData icon;
  final Color brandColor;
  final VoidCallback? onPressed;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final background = isDark ? theme.colorScheme.surfaceContainerHighest : Colors.white;
    final border = theme.colorScheme.outlineVariant.withValues(alpha: isDark ? 0.6 : 0.9);

    return SizedBox(
      height: 54,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          backgroundColor: background,
          foregroundColor: theme.colorScheme.onSurface,
          disabledBackgroundColor: background.withValues(alpha: 0.6),
          side: BorderSide(color: border, width: 1.2),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          padding: const EdgeInsets.symmetric(horizontal: 16),
        ),
        onPressed: onPressed,
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: brandColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 22, color: Colors.white),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.onSurface,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            if (loading)
              SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2.2,
                  color: theme.colorScheme.primary,
                ),
              )
            else
              Icon(
                Icons.arrow_forward_rounded,
                size: 18,
                color: theme.colorScheme.onSurfaceVariant,
              ),
          ],
        ),
      ),
    );
  }
}
