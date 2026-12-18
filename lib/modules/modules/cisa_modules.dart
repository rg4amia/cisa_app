class CisaModuleContent {
  const CisaModuleContent({
    required this.week,
    required this.module,
    required this.title,
    required this.goals,
    required this.keyPoints,
    required this.summary,
    this.imageUrl,
  });

  final int week;
  final int module;
  final String title;
  final List<String> goals;
  final List<String> keyPoints;
  final String summary;
  final String? imageUrl;
}

const _fallbackModuleImage =
    'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?auto=format&fit=crop&w=1200&q=80';

const _moduleImages = <int, String>{
  1: 'https://images.unsplash.com/photo-1520607162513-77705c0f0d4a?auto=format&fit=crop&w=1200&q=80',
  2: 'https://images.unsplash.com/photo-1552664730-d307ca884978?auto=format&fit=crop&w=1200&q=80',
  3: 'https://images.unsplash.com/photo-1516321497487-e288fb19713f?auto=format&fit=crop&w=1200&q=80',
  4: 'https://images.unsplash.com/photo-1554224154-26032ffc0d07?auto=format&fit=crop&w=1200&q=80',
  5: 'https://images.unsplash.com/photo-1519389950473-47ba0277781c?auto=format&fit=crop&w=1200&q=80',
  6: 'https://images.unsplash.com/photo-1498050108023-c5249f4df085?auto=format&fit=crop&w=1200&q=80',
  7: 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?auto=format&fit=crop&w=1200&q=80',
  8: 'https://images.unsplash.com/photo-1451187580459-43490279c0fa?auto=format&fit=crop&w=1200&q=80',
  9: 'https://images.unsplash.com/photo-1520607162513-77705c0f0d4a?auto=format&fit=crop&w=1200&q=80',
  10: 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?auto=format&fit=crop&w=1200&q=80',
  11: 'https://images.unsplash.com/photo-1484480974693-6ca0a78fb36b?auto=format&fit=crop&w=1200&q=80',
  12: 'https://images.unsplash.com/photo-1526379095098-d400fd0bf935?auto=format&fit=crop&w=1200&q=80',
  13: 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?auto=format&fit=crop&w=1200&q=80',
  14: 'https://images.unsplash.com/photo-1516321497487-e288fb19713f?auto=format&fit=crop&w=1200&q=80',
  15: 'https://images.unsplash.com/photo-1504384308090-c894fdcc538d?auto=format&fit=crop&w=1200&q=80',
  16: 'https://images.unsplash.com/photo-1545239351-1141bd82e8a6?auto=format&fit=crop&w=1200&q=80',
  17: 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?auto=format&fit=crop&w=1200&q=80',
  18: 'https://images.unsplash.com/photo-1516321497487-e288fb19713f?auto=format&fit=crop&w=1200&q=80',
  19: 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?auto=format&fit=crop&w=1200&q=80',
  20: 'https://images.unsplash.com/photo-1516321497487-e288fb19713f?auto=format&fit=crop&w=1200&q=80',
  21: 'https://images.unsplash.com/photo-1451187580459-43490279c0fa?auto=format&fit=crop&w=1200&q=80',
  22: 'https://images.unsplash.com/photo-1496116218417-1a781b1c416c?auto=format&fit=crop&w=1200&q=80',
  23: 'https://images.unsplash.com/photo-1484480974693-6ca0a78fb36b?auto=format&fit=crop&w=1200&q=80',
  24: 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?auto=format&fit=crop&w=1200&q=80',
};

String moduleImageUrl(CisaModuleContent module) =>
    module.imageUrl ?? _moduleImages[module.module] ?? _fallbackModuleImage;

const cisaModules = <CisaModuleContent>[
  CisaModuleContent(
    week: 1,
    module: 1,
    title:
        'Certification CISA, rôle de l’auditeur SI, déontologie ISACA et ITAF',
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
    summary:
        'Le module pose les bases : rôle de l’auditeur, éthique, normes et structure de l’examen. C’est le socle méthodologique de toute la préparation.',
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
    summary:
        'Ce module apprend à prioriser correctement les missions d’audit et à formuler une mission claire, justifiée par le risque.',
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
    summary:
        'Le module relie risque, contrôle et référentiels pour apprendre à juger la solidité d’un dispositif de contrôle interne.',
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
    summary:
        'Ce module apprend à fonder une conclusion d’audit sur des preuves fiables, des échantillons bien choisis et des tests d’analyse de données.',
    imageUrl:
        'https://images.unsplash.com/photo-1554224155-6726b3ff858f?auto=format&fit=crop&w=1200&q=80',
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
    summary:
        'Le module développe l’écriture professionnelle de l’audit et la mécanique de suivi qui transforme un constat en action.',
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
    summary:
        'Ce module relie stratégie, gouvernance et référentiel COBIT pour évaluer si les TI servent réellement les objectifs métier.',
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
    summary:
        'Le module donne les fondations organisationnelles et documentaires de la sécurité et du pilotage des risques TI.',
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
    summary:
        'Ce module prépare à auditer les tiers, le cloud et les engagements de service, avec un regard contractuel et opérationnel.',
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
    summary:
        'Le module apprend à lire un projet comme un auditeur : faisabilité, rentabilité, gouvernance et signaux d’alerte.',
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
    summary:
        'Ce module couvre la qualité des exigences et les contrôles applicatifs nécessaires pour sécuriser le cycle de développement.',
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
    summary:
        'Le module traite le passage en production : tests, migration, change management et validation finale avant exploitation.',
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
    summary:
        'Ce module explique comment l’exploitation maintient les services, les traitements et la disponibilité au quotidien.',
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
    summary:
        'Le module structure la gestion du support : incidents, problèmes, configuration et pilotage de service.',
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
    summary:
        'Le module final couvre la continuité des données, la restauration, l’archivage et les protections indispensables contre la perte et le chiffrement.',
  ),
  CisaModuleContent(
    week: 15,
    module: 15,
    title: 'BIA, PCA/BCP, PRA/DRP, RTO, RPO, tests et gestion de crise',
    goals: [
      'Conduire les étapes d’une BIA et en déduire RTO, RPO et DMIA.',
      'Distinguer PCA, PRA, gestion de crise et communication de crise.',
      'Choisir une stratégie de secours selon le RTO et le coût.',
      'Décrire les tests de continuité et leurs risques.',
    ],
    keyPoints: [
      'La BIA vient en premier et fixe les priorités et objectifs.',
      'RTO doit rester inférieur à la DMIA ; la sécurité des personnes passe avant tout.',
      'Un PCA doit être approuvé, mis à jour et testé régulièrement.',
    ],
    summary:
        'Le module pose les bases de la continuité d’activité : BIA, objectifs, plans, tests et cellule de crise.',
  ),
  CisaModuleContent(
    week: 16,
    module: 16,
    title:
        'SLA, performance, résilience, continuité des services et fournisseurs',
    goals: [
      'Distinguer SLA, OLA, contrat de sous-traitance et catalogue de services.',
      'Rédiger des indicateurs de niveau de service mesurables.',
      'Vérifier un reporting de service produit par un prestataire.',
      'Évaluer la continuité d’un service dépendant de fournisseurs.',
    ],
    keyPoints: [
      'La performance de service doit être mesurée avec des indicateurs vérifiables.',
      'La résilience dépend aussi des fournisseurs critiques et de la stratégie de sortie.',
      'Le pilotage des services doit couvrir les engagements et les écarts.',
    ],
    summary:
        'Le module traite des niveaux de service, de la résilience opérationnelle et du pilotage des dépendances fournisseurs.',
  ),
  CisaModuleContent(
    week: 17,
    module: 17,
    title:
        'Gouvernance de la sécurité, classification, propriété et cycle de vie des actifs',
    goals: [
      'Expliquer les objectifs de sécurité et les notions complémentaires.',
      'Décrire l’organisation de la sécurité et les rôles associés.',
      'Décrire un SMSI selon ISO/IEC 27001.',
      'Construire un schéma de classification et ses règles de protection.',
    ],
    keyPoints: [
      'Le module introduit la gouvernance de la sécurité et la responsabilité des actifs.',
      'La classification guide les protections à appliquer selon la sensibilité.',
      'Propriétaire, dépositaire et utilisateur n’ont pas les mêmes responsabilités.',
    ],
    summary:
        'Le module ouvre le domaine 5 avec la gouvernance de la sécurité et le cycle de vie des actifs informationnels.',
  ),
  CisaModuleContent(
    week: 18,
    module: 18,
    title:
        'Gestion des identités et des accès, authentification, autorisation, privilèges et SoD',
    goals: [
      'Distinguer identification, authentification, autorisation et traçabilité.',
      'Évaluer les mécanismes d’authentification et les contrôles d’accès.',
      'Vérifier la séparation des tâches et les droits à privilèges.',
      'Auditer un programme IAM et les revues d’habilitations.',
    ],
    keyPoints: [
      'L’IAM contrôle qui accède à quoi, avec quel niveau de privilège.',
      'La séparation des tâches évite qu’un seul acteur cumule des pouvoirs critiques.',
      'Les revues de droits et les comptes à privilèges sont des points d’audit majeurs.',
    ],
    summary:
        'Le module couvre l’IAM, les mécanismes d’accès et la maîtrise des privilèges.',
  ),
  CisaModuleContent(
    week: 19,
    module: 19,
    title:
        'Sécurité physique, réseaux, systèmes, cloud, chiffrement et architecture de sécurité',
    goals: [
      'Auditer les protections physiques et environnementales d’un site.',
      'Évaluer la segmentation, le filtrage et la supervision du réseau.',
      'Vérifier les contrôles des systèmes et des environnements cloud.',
      'Relier chiffrement, gestion des clés et architecture de sécurité.',
    ],
    keyPoints: [
      'Le module couvre l’infrastructure technique et les protections de base.',
      'La sécurité physique, réseau et cloud doit rester cohérente avec l’architecture.',
      'Le chiffrement n’est utile que si les clés sont correctement protégées.',
    ],
    summary:
        'Le module traite de la sécurité des infrastructures, du cloud, du chiffrement et de l’architecture de protection.',
  ),
  CisaModuleContent(
    week: 20,
    module: 20,
    title:
        'Sécurité applicative, bases de données, API, vulnérabilités et développement sécurisé',
    goals: [
      'Reconnaître les familles de vulnérabilités applicatives.',
      'Vérifier les contrôles de sécurité des bases de données et des API.',
      'Relier tests de sécurité et cycle de développement sécurisé.',
      'Prioriser les vulnérabilités selon leur impact et leur exploitabilité.',
    ],
    keyPoints: [
      'Le module couvre la sécurité applicative et les données exposées.',
      'Les contrôles doivent être intégrés tôt dans le cycle de développement.',
      'La priorisation des vulnérabilités dépend du risque réel pour l’organisation.',
    ],
    summary:
        'Le module se concentre sur les applications, les bases de données, les API et le développement sécurisé.',
  ),
  CisaModuleContent(
    week: 21,
    module: 21,
    title:
        'Journalisation, surveillance, détection, réponse aux incidents, sensibilisation et menaces',
    goals: [
      'Définir ce qu’il faut journaliser et comment protéger les journaux.',
      'Décrire le rôle d’un SIEM et d’un centre opérationnel de sécurité.',
      'Structurer la détection et la réponse aux incidents de sécurité.',
      'Relier sensibilisation des utilisateurs et réduction du risque.',
    ],
    keyPoints: [
      'La journalisation et la détection soutiennent la réponse aux incidents.',
      'Les journaux doivent être centralisés, protégés et exploités.',
      'La sensibilisation fait partie du dispositif de défense.',
    ],
    summary:
        'Le module couvre la surveillance, la détection, la réponse aux incidents et la sensibilisation.',
  ),
  CisaModuleContent(
    week: 22,
    module: 22,
    title: 'Révision structurée des Domaines 1, 2 et 3',
    goals: [
      'Retrouver rapidement les notions clés des Modules 1 à 11.',
      'Relier les points d’audit, gouvernance et acquisition à des cas concrets.',
      'Consolider les règles de décision et les erreurs fréquentes.',
      'Préparer un premier examen blanc ciblé sur les domaines 1 à 3.',
    ],
    keyPoints: [
      'Le module sert de consolidation avant les révisions finales.',
      'Il rassemble les domaines 1, 2 et 3 en mode synthèse.',
      'Les erreurs récurrentes doivent être consignées pour la suite.',
    ],
    summary:
        'Le module lance la révision structurée des trois premiers domaines de l’examen.',
  ),
  CisaModuleContent(
    week: 23,
    module: 23,
    title: 'Révision structurée des Domaines 4 et 5',
    goals: [
      'Retrouver les notions clés des Modules 12 à 21.',
      'Relier exploitation, continuité et protection des actifs.',
      'Consolider les points faibles relevés dans les QCM.',
      'Préparer la deuxième phase de révision finale.',
    ],
    keyPoints: [
      'Le module couvre la fin du domaine 4 et tout le domaine 5.',
      'La révision doit reprendre les erreurs et les notions à renforcer.',
      'Les deux derniers domaines représentent plus de la moitié de l’examen.',
    ],
    summary:
        'Le module consolide les domaines 4 et 5 avant la simulation finale.',
  ),
  CisaModuleContent(
    week: 24,
    module: 24,
    title:
        'Examens blancs, analyse des erreurs, stratégie de temps et plan de révision final',
    goals: [
      'Réaliser un examen blanc complet et l’analyser.',
      'Construire une stratégie de temps pour l’examen officiel.',
      'Corriger le journal des erreurs et le plan de révision.',
      'Finaliser la préparation avant l’examen.',
    ],
    keyPoints: [
      'Le module finalise la préparation avec l’analyse des erreurs.',
      'La stratégie de temps et le plan de révision deviennent prioritaires.',
      'L’examen blanc sert à mesurer la maturité de la préparation.',
    ],
    summary:
        'Le module conclut le parcours avec examens blancs, correction et plan final.',
  ),
];
