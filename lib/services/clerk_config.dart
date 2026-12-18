import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Clé publiable Clerk (`pk_...`), lue dans `.env`. Jamais la clé secrète.
String get clerkPublishableKey => (dotenv.env['CLERK_PUBLISHABLE_KEY'] ?? '').trim();

bool get clerkEnabled => clerkPublishableKey.isNotEmpty;
