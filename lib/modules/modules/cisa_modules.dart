class CisaModuleContent {
  const CisaModuleContent({
    required this.week,
    required this.module,
    required this.title,
    required this.goals,
    required this.keyPoints,
    required this.summary,
  });

  final int week;
  final int module;
  final String title;
  final List<String> goals;
  final List<String> keyPoints;
  final String summary;
}

const cisaModules = <CisaModuleContent>[
  CisaModuleContent(
    week: 1,
    module: 1,
    title: 'Certification CISA, rôle de l’auditeur SI, déontologie ISACA et ITAF',
    goals: [
      'Décrire la structure de l’examen CISA, ses 5 domaines et ses pondérations.',
      'Distinguer audit interne, audit externe, contrôle interne et conformité.',
      'Appliquer le code de déontologie ISACA à des situations concrètes.',
      'Expliquer la structure de l’ITAF et rédiger les clauses d’une charte d’audit.',
    ],
    keyPoints: [
      'Rappel examen : 150 questions, 4 heures, score 200 à 800, réussite à 450.',
      'Le seuil pédagogique interne du parcours est 70/100, distinct du seuil ISACA.',
      'Les principes ISACA et l’indépendance de l’auditeur sont au cœur du module.',
    ],
    summary: 'Le module pose les bases : rôle de l’auditeur, éthique, normes et structure de l’examen. C’est le socle méthodologique de toute la préparation.',
  ),
  CisaModuleContent(
    week: 2,
    module: 2,
    title: 'Planification de l’audit fondée sur les risques',
    goals: [
      'Définir le risque, le risque inhérent, le risque de contrôle, le risque de non-détection et le risque d’audit.',
      'Construire un univers d’audit SI et le classer par niveau de risque.',
      'Établir un plan d’audit annuel fondé sur les risques.',
      'Rédiger les objectifs, le périmètre et les critères d’une mission.',
    ],
    keyPoints: [
      'La planification commence par l’évaluation des risques et des priorités métier.',
      'Le plan d’audit doit rester compatible avec les ressources disponibles.',
      'Les lois et règlements influencent la planification et le périmètre.',
    ],
    summary: 'Ce module apprend à prioriser correctement les missions d’audit et à formuler une mission claire, justifiée par le risque.',
  ),
  CisaModuleContent(
    week: 3,
    module: 3,
    title: 'Contrôles internes, types de contrôles et évaluation',
    goals: [
      'Classer les contrôles selon leur fonction et leur mode.',
      'Distinguer ITGC et contrôles applicatifs.',
      'Citer les 5 composantes du référentiel COSO.',
      'Évaluer la conception et l’efficacité opérationnelle d’un contrôle.',
    ],
    keyPoints: [
      'Le contrôle traite le risque et peut être préventif, détectif ou correctif.',
      'L’auditeur juge autant la conception que le fonctionnement réel.',
      'Les ITGC structurent la fiabilité des applications et des environnements.',
    ],
    summary: 'Le module relie risque, contrôle et référentiels pour apprendre à juger la solidité d’un dispositif de contrôle interne.',
  ),
  CisaModuleContent(
    week: 4,
    module: 4,
    title: 'Preuves d’audit, échantillonnage et CAAT',
    goals: [
      'Classer les preuves par fiabilité.',
      'Choisir entre échantillonnage statistique et non statistique.',
      'Interpréter la taille d’un échantillon.',
      'Concevoir des tests d’analyse de données sur un fichier métier.',
    ],
    keyPoints: [
      'La valeur d’une conclusion dépend de la qualité des preuves.',
      'Les paramètres d’échantillonnage influencent directement la taille du test.',
      'Les CAAT servent à analyser des populations complètes et à confirmer les exceptions.',
    ],
    summary: 'Ce module apprend à fonder une conclusion d’audit sur des preuves fiables, des échantillons bien choisis et des tests d’analyse de données.',
  ),
  CisaModuleContent(
    week: 5,
    module: 5,
    title: 'Rapport d’audit, communication et suivi des recommandations',
    goals: [
      'Structurer un rapport d’audit complet.',
      'Rédiger des constats avec critère, constat, cause, conséquence et recommandation.',
      'Conduire une réunion de clôture et gérer un désaccord.',
      'Mettre en place un suivi des recommandations et l’assurance qualité.',
    ],
    keyPoints: [
      'Le rapport est le produit visible de la mission.',
      'Une recommandation doit être suivie et escaladée si besoin.',
      'La qualité de la rédaction conditionne l’impact réel de l’audit.',
    ],
    summary: 'Le module développe l’écriture professionnelle de l’audit et la mécanique de suivi qui transforme un constat en action.',
  ),
  CisaModuleContent(
    week: 6,
    module: 6,
    title: 'Gouvernance des TI, stratégie et COBIT 2019',
    goals: [
      'Distinguer gouvernance et gestion des TI.',
      'Décrire les objectifs de gouvernance et les domaines de COBIT 2019.',
      'Expliquer l’alignement stratégique et la cascade des objectifs.',
      'Auditer un plan stratégique des SI et identifier une gouvernance défaillante.',
    ],
    keyPoints: [
      'La gouvernance vérifie que les bonnes décisions sont prises au bon niveau.',
      'COBIT sert de cadre de lecture pour la stratégie et le pilotage.',
      'Les défaillances de gouvernance se lisent souvent dans les arbitrages et les comités.',
    ],
    summary: 'Ce module relie stratégie, gouvernance et référentiel COBIT pour évaluer si les TI servent réellement les objectifs métier.',
  ),
  CisaModuleContent(
    week: 7,
    module: 7,
    title: 'Gestion des risques TI, politiques, procédures et organisation',
    goals: [
      'Décrire un processus de gestion des risques TI et son registre.',
      'Distinguer politique, norme, procédure et ligne directrice.',
      'Auditer une politique de sécurité.',
      'Repérer les fonctions incompatibles et les contrôles RH liés aux SI.',
    ],
    keyPoints: [
      'Le cadre documentaire doit être approuvé, diffusé et maintenu.',
      'La séparation des tâches réduit les risques de fraude et d’erreur.',
      'Les contrôles RH accompagnent tout le cycle de vie des employés.',
    ],
    summary: 'Le module donne les fondations organisationnelles et documentaires de la sécurité et du pilotage des risques TI.',
  ),
  CisaModuleContent(
    week: 8,
    module: 8,
    title: 'Fournisseurs, externalisation, cloud et performance des TI',
    goals: [
      'Décrire le cycle de vie d’une relation fournisseur.',
      'Identifier les clauses essentielles d’un contrat d’externalisation.',
      'Expliquer la responsabilité partagée dans le cloud.',
      'Évaluer des indicateurs de performance et de niveau de service.',
    ],
    keyPoints: [
      'Externaliser une activité ne supprime pas la responsabilité.',
      'Les contrats doivent prévoir audit, réversibilité et performance.',
      'Le rapport SOC aide à apprécier les contrôles chez le tiers.',
    ],
    summary: 'Ce module prépare à auditer les tiers, le cloud et les engagements de service, avec un regard contractuel et opérationnel.',
  ),
  CisaModuleContent(
    week: 9,
    module: 9,
    title: 'Gestion de projet, faisabilité, rentabilité et acquisition',
    goals: [
      'Décrire les rôles d’un projet et ses mécanismes de pilotage.',
      'Rédiger les éléments d’une analyse de rentabilité.',
      'Utiliser WBS, Gantt, CPM/PERT et EVM.',
      'Évaluer un processus d’acquisition et détecter un projet en dérive.',
    ],
    keyPoints: [
      'L’audit de projet vérifie les risques, les décisions et les bénéfices attendus.',
      'Les outils de pilotage servent à objectiver l’avancement et les dérives.',
      'Le rôle de l’auditeur est de conseiller sans prendre la responsabilité du projet.',
    ],
    summary: 'Le module apprend à lire un projet comme un auditeur : faisabilité, rentabilité, gouvernance et signaux d’alerte.',
  ),
  CisaModuleContent(
    week: 10,
    module: 10,
    title: 'SDLC, exigences, conception sécurisée et contrôles applicatifs',
    goals: [
      'Décrire les phases du SDLC et les livrables attendus.',
      'Distinguer exigences fonctionnelles et non fonctionnelles.',
      'Concevoir les contrôles d’entrée, de traitement, de sortie et la piste d’audit.',
      'Auditer un environnement de développement et ses contrôles.',
    ],
    keyPoints: [
      'Les contrôles doivent être conçus dès l’origine, pas ajoutés à la fin.',
      'La traçabilité des exigences jusqu’aux tests est essentielle.',
      'La séparation des environnements et la revue de code réduisent le risque.',
    ],
    summary: 'Ce module couvre la qualité des exigences et les contrôles applicatifs nécessaires pour sécuriser le cycle de développement.',
  ),
  CisaModuleContent(
    week: 11,
    module: 11,
    title: 'Tests, acceptation, migration, mise en production et changements',
    goals: [
      'Distinguer les niveaux et types de tests.',
      'Planifier et contrôler une migration de données.',
      'Comparer les stratégies de bascule et leurs risques.',
      'Auditer la gestion des changements et la revue post-implémentation.',
    ],
    keyPoints: [
      'La recette est signée par le métier, pas par la DSI.',
      'La migration se prouve par des rapprochements et des journaux de rejets.',
      'Le plan de retour arrière et les changements d’urgence sont des points d’audit majeurs.',
    ],
    summary: 'Le module traite le passage en production : tests, migration, change management et validation finale avant exploitation.',
  ),
  CisaModuleContent(
    week: 12,
    module: 12,
    title: 'Exploitation, supervision, traitements, capacité et disponibilité',
    goals: [
      'Décrire les fonctions d’exploitation et leurs contrôles.',
      'Auditer l’ordonnancement des traitements.',
      'Calculer et interpréter disponibilité, MTBF et MTTR.',
      'Décrire la gestion de capacité, de performance et des actifs.',
    ],
    keyPoints: [
      'Une alerte n’est un contrôle que si quelqu’un la traite.',
      'Les utilitaires système et l’ordonnanceur doivent être étroitement contrôlés.',
      'La disponibilité dépend de la redondance, de la capacité et de la supervision.',
    ],
    summary: 'Ce module explique comment l’exploitation maintient les services, les traitements et la disponibilité au quotidien.',
  ),
  CisaModuleContent(
    week: 13,
    module: 13,
    title: 'Incidents, problèmes, changements, configurations et opérations',
    goals: [
      'Distinguer événement, incident, problème, erreur connue et demande de service.',
      'Décrire le cycle de vie d’un incident et la priorisation.',
      'Auditer une CMDB et son lien avec les changements.',
      'Évaluer un centre de services et ses indicateurs.',
    ],
    keyPoints: [
      'L’incident rétablit vite le service ; le problème supprime la cause.',
      'La CMDB doit rester cohérente avec la réalité et les changements.',
      'Les indicateurs ne valent que si les données de base sont fiables.',
    ],
    summary: 'Le module structure la gestion du support : incidents, problèmes, configuration et pilotage de service.',
  ),
  CisaModuleContent(
    week: 14,
    module: 14,
    title: 'Sauvegarde, restauration, archivage et protection des données',
    goals: [
      'Comparer sauvegardes complètes, incrémentales et différentielles.',
      'Appliquer la règle 3-2-1 et relier sauvegarde, RPO et RTO.',
      'Auditer les tests de restauration et la protection des supports.',
      'Distinguer sauvegarde et archivage et décrire le calendrier de conservation.',
    ],
    keyPoints: [
      'Une sauvegarde n’est prouvée que par une restauration testée.',
      'La copie doit être hors site ou immuable pour résister aux rançongiciels.',
      'La sauvegarde n’est pas l’archivage : les finalités sont différentes.',
    ],
    summary: 'Le module final couvre la continuité des données, la restauration, l’archivage et les protections indispensables contre la perte et le chiffrement.',
  ),
];
