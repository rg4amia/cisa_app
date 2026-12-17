# Mémoire Shilo du projet

Faits durables appris par Shilo (modifiable à la main). Lu au début de chaque conversation.
- Le projet Flutter CISA utilise désormais `sqflite` pour les modules locaux avec `sqflite_common_ffi` sur les environnements de test/desktop, et `flutter test test/widget_test.dart` passe. (2026-12-17)
- Le projet centralise désormais son style mobile dans `lib/theme/app_theme.dart` et ses primitives réutilisables dans `lib/widgets/app_components.dart`; `flutter analyze` sur les fichiers touchés et `flutter test` passent. (2026-12-17)
