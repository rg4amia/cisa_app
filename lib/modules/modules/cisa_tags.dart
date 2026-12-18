/// Topic tags per module, used for filtering and quick scanning.
const moduleTags = <int, List<String>>{
  1: ['ISACA', 'ITAF', 'Déontologie'],
  2: ['Risques', 'Planification', 'Plan d’audit'],
  3: ['Contrôle interne', 'ITGC', 'COSO'],
  4: ['Preuves', 'Échantillonnage', 'CAAT'],
  5: ['Rapport', 'Communication', 'Recommandations'],
  6: ['Gouvernance', 'COBIT', 'Stratégie'],
  7: ['Risques TI', 'Politiques', 'Organisation'],
  8: ['Fournisseurs', 'Cloud', 'Externalisation'],
  9: ['Projet', 'Faisabilité', 'Acquisition'],
  10: ['SDLC', 'Conception', 'Contrôles applicatifs'],
  11: ['Tests', 'Migration', 'Changements'],
  12: ['Exploitation', 'Supervision', 'Capacité'],
  13: ['Incidents', 'ITIL', 'Configurations'],
  14: ['Sauvegarde', 'Restauration', 'Protection des données'],
  15: ['BIA', 'PCA', 'RTO'],
  16: ['SLA', 'Résilience', 'Fournisseurs'],
  17: ['Sécurité', 'Classification', 'Actifs'],
  18: ['IAM', 'Authentification', 'SoD'],
  19: ['Réseaux', 'Cloud', 'Chiffrement'],
  20: ['Applications', 'Bases de données', 'API'],
  21: ['Journalisation', 'Détection', 'Incidents'],
  22: ['Révision', 'Domaine 1', 'Domaine 2'],
  23: ['Révision', 'Domaine 4', 'Domaine 5'],
  24: ['Examens blancs', 'Stratégie', 'Erreur'],
};

List<String> tagsOf(int module) => moduleTags[module] ?? const [];

/// All distinct tags, sorted alphabetically.
List<String> get allTags =>
    (moduleTags.values.expand((t) => t).toSet().toList()..sort());
