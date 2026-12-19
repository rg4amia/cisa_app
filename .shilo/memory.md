# Mémoire Shilo du projet

Faits durables appris par Shilo (modifiable à la main). Lu au début de chaque conversation.
- Le projet Flutter CISA utilise désormais `sqflite` pour les modules locaux avec `sqflite_common_ffi` sur les environnements de test/desktop, et `flutter test test/widget_test.dart` passe. (2026-12-17)
- Le projet centralise désormais son style mobile dans `lib/theme/app_theme.dart` et ses primitives réutilisables dans `lib/widgets/app_components.dart`; `flutter analyze` sur les fichiers touchés et `flutter test` passent. (2026-12-17)
- Le parcours mobile CISA est passé à 24 modules ; `ProgressController.totalModules` vaut 24, `CisaDomain` couvre désormais un domaine 5 pour les modules 17 à 21 et un groupe Révision pour les modules 22 à 24. (2026-12-18)
- Après l’ajout de la recherche locale, `flutter test test/widget_test.dart` passe, mais `flutter test` complet échoue encore sur `test/quiz_test.dart` et `test/study_features_test.dart`. (2026-12-19)
