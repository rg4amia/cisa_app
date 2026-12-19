import 'package:clerk_auth/clerk_auth.dart' as clerk;
import 'package:clerk_flutter/clerk_flutter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../services/clerk_config.dart';
import '../../widgets/app_components.dart';
import '../home/home_binding.dart';
import '../home/home_page.dart';

bool _navigated = false;

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  static void open() {
    _navigated = false;
    Get.offAll<void>(() => const LoginPage(), transition: Transition.fadeIn);
  }

  /// Continue sans compte : on ouvre l'accueil.
  static void skip() => Get.offAll<void>(
    () => const HomePage(),
    binding: HomeBinding(),
    transition: Transition.fadeIn,
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return _ResumeRefresher(
      child: ClerkAuthBuilder(
        signedInBuilder: (context, auth) {
          // Une seule navigation, même si le builder est rappelé plusieurs fois.
          if (!_navigated) {
            _navigated = true;
            WidgetsBinding.instance.addPostFrameCallback((_) => skip());
          }
          return Scaffold(body: Container());
        },
        signedOutBuilder: (context, auth) => Scaffold(
          body: SafeArea(
            child: AppGridBackground(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 440),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Icon(
                          Icons.school_rounded,
                          size: 48,
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Bienvenue',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Connecte-toi pour sauvegarder ta progression et la retrouver sur tous tes appareils.',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 24),
                        if (!clerkEnabled)
                          const _InfoCard(
                            title: 'Connexion indisponible',
                            message:
                                'Tu peux utiliser l’application sans compte pour le moment.',
                          )
                        else
                          AppSurfaceCard(
                            radius: 28,
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                _ProviderButton(
                                  label: 'Continuer avec Google',
                                  icon: Icons.g_mobiledata_rounded,
                                  color: const Color(0xFF1A73E8),
                                  onPressed: () =>
                                      ClerkAuth.of(
                                        context,
                                        listen: false,
                                      ).ssoSignIn(
                                        context,
                                        clerk.Strategy.oauthGoogle,
                                      ),
                                ),
                                const SizedBox(height: 10),
                                _ProviderButton(
                                  label: 'Continuer avec Apple',
                                  icon: Icons.apple_rounded,
                                  color: const Color(0xFF111111),
                                  onPressed: () =>
                                      ClerkAuth.of(
                                        context,
                                        listen: false,
                                      ).ssoSignIn(
                                        context,
                                        clerk.Strategy.oauthApple,
                                      ),
                                ),
                                const SizedBox(height: 10),
                                _ProviderButton(
                                  label: 'Continuer avec GitHub',
                                  icon: Icons.code_rounded,
                                  color: const Color(0xFF24292F),
                                  onPressed: () =>
                                      ClerkAuth.of(
                                        context,
                                        listen: false,
                                      ).ssoSignIn(
                                        context,
                                        clerk.Strategy.oauthGithub,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        const SizedBox(height: 12),
                        TextButton(
                          onPressed: skip,
                          child: const Text('Se connecter une autre fois'),
                        ),
                        Text(
                          'Ta progression restera sur cet appareil jusqu’à ta connexion.',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodySmall,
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
    );
  }
}

/// Au retour du navigateur (OAuth), recharge le client Clerk et finalise
/// l'éventuel transfert sign-up/sign-in si le deep link ne l'a pas fait.
class _ResumeRefresher extends StatefulWidget {
  const _ResumeRefresher({required this.child});

  final Widget child;

  @override
  State<_ResumeRefresher> createState() => _ResumeRefresherState();
}

class _ResumeRefresherState extends State<_ResumeRefresher>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed || !clerkEnabled) return;
    _sync();
  }

  Future<void> _sync() async {
    try {
      final auth = ClerkAuth.of(context, listen: false);
      if (auth.user != null) return;
      // Laisse le deep link se traiter d'abord.
      await Future<void>.delayed(const Duration(milliseconds: 800));
      if (!mounted || auth.user != null) return;
      await auth.refreshClient();
      debugPrint(
        '[Clerk] resume: user=${auth.user != null} '
        'signIn=${auth.signIn?.status} signUp=${auth.signUp?.status}',
      );
      if (auth.user == null) await auth.transfer();
    } catch (e) {
      debugPrint('[Clerk] resume sync error: $e');
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

class _ProviderButton extends StatelessWidget {
  const _ProviderButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final Color color;
  final Future<void> Function() onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      height: 48,
      child: OutlinedButton.icon(
        style: OutlinedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          side: BorderSide(color: color.withValues(alpha: 0.35)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        onPressed: onPressed,
        icon: Icon(icon, size: 20),
        label: Text(
          label,
          style: theme.textTheme.labelLarge?.copyWith(color: Colors.white),
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.title, required this.message});

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AppSurfaceCard(
      radius: 28,
      padding: const EdgeInsets.all(18),
      color: AppTints.mint,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(message, style: theme.textTheme.bodyMedium),
        ],
      ),
    );
  }
}
