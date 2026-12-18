# Formation CISA – Semaine 16 – Module 16

Dec 18, 2026 · @Ben Ali Cherif

## 1. Statut, fiche pédagogique et introduction

La semaine 16 clôt l’Unité 4 avec les accords de niveau de service, la performance, la résilience opérationnelle, la continuité des services et la dépendance aux fournisseurs. Intitulé issu de votre plan. Statut : Modules 1 à 15 non validés (évaluations en attente).

| Rubrique | Contenu |
| --- | --- |
| Module | Module 16 – SLA, performance, résilience, continuité des services et fournisseurs |
| Domaine CISA | Domaine 4 – Information Systems Operations and Business Resilience (26 %) |
| Durée | 10 heures (semaine 16) |
| Prérequis | Modules 8 (fournisseurs), 12 (disponibilité) et 15 (continuité) |
| Niveau | Intermédiaire |

**Objectifs mesurables.** À la fin du module, vous serez capable de :

1. Distinguer SLA, OLA, contrat de sous-traitance (UC) et catalogue de services.
2. Rédiger 5 indicateurs de niveau de service mesurables, avec méthode de calcul et exclusions.
3. Vérifier la fiabilité d’un reporting de niveau de service produit par un prestataire.
4. Expliquer la résilience opérationnelle et la notion de service important ou critique.
5. Évaluer la continuité d’un service dépendant de fournisseurs (concentration, sous-traitants, stratégie de sortie).
6. Proposer un dispositif de pilotage des fournisseurs critiques.

**Compétences visées.** Lecture d’un SLA ; recalcul indépendant d’indicateurs ; analyse de la chaîne de dépendances d’un service.

### Pourquoi ce sujet est important pour un auditeur

Un SLA n’a de valeur que s’il est mesurable, mesuré de façon fiable et suivi d’effets. Beaucoup d’organisations reçoivent des rapports « tout vert » produits par leurs prestataires sans jamais les vérifier. La résilience opérationnelle va plus loin que le PCA : elle demande à l’organisation de rester dans des limites de perturbation tolérables, quels que soient l’origine de l’incident et le fournisseur concerné. À l’examen, retenez : un engagement sans mesure indépendante n’apporte pas d’assurance, et la dépendance à un fournisseur unique doit être identifiée et traitée.

## 2. Cours théorique et référentiels

Un service fiable repose sur une chaîne d’engagements cohérents (SLA, OLA, contrats), mesurés de façon indépendante, et sur une maîtrise des dépendances qui permet de rester dans des limites de perturbation tolérables.

### Chapitre 1 – La gestion des niveaux de service

| Document | Anglais | Entre qui | Contenu |
| --- | --- | --- | --- |
| Catalogue de services | Service catalog | DSI et ensemble des utilisateurs | Liste des services offerts, description, conditions |
| Accord de niveau de service | Service level agreement (SLA) | Fournisseur du service et client (interne ou externe) | Engagements mesurables de qualité de service |
| Accord de niveau opérationnel | Operational level agreement (OLA) | Équipes internes entre elles | Engagements internes qui permettent de tenir le SLA |
| Contrat de sous-traitance | Underpinning contract (UC) | Organisation et fournisseur externe | Engagements contractuels du tiers |

**Cohérence de la chaîne.** Le SLA promis au métier ne peut être tenu que si les OLA et les contrats des fournisseurs sont au moins aussi exigeants. Exemple : un SLA de rétablissement en 4 heures est irréaliste si le contrat de maintenance matérielle prévoit une intervention en 8 heures.

**Contenu d’un SLA :** description du service et périmètre ; heures de service ; indicateurs (disponibilité, temps de réponse, délais de résolution par priorité, capacité) ; méthode de mesure et source des données ; exclusions (maintenances planifiées, force majeure) ; reporting (fréquence, destinataires) ; pénalités ou crédits de service ; revue périodique ; responsabilités du client.

**Qualité d’un indicateur (critères SMART) :** spécifique, mesurable, atteignable, pertinent pour le métier, défini dans le temps. À éviter : « meilleurs efforts », « délais raisonnables », indicateurs purement techniques sans lien avec l’expérience de l’utilisateur.

**Effet « pastèque » (watermelon effect).** Indicateurs verts à l’extérieur, rouges à l’intérieur : le SLA est respecté sur le papier, mais les utilisateurs sont insatisfaits, car les mesures ne reflètent pas leur expérience. Remède : indicateurs orientés utilisateur, enquêtes de satisfaction, mesures de bout en bout.

### Chapitre 2 – Mesure et fiabilité du reporting

L’auditeur vérifie :

- la source des données (outil du prestataire, du client, sonde indépendante) ;
- l’application des règles d’exclusion (maintenances réellement planifiées et annoncées ?) ;
- l’exhaustivité (tous les incidents sont-ils inclus ?) ;
- le recalcul indépendant d’un échantillon de périodes ;
- l’application effective des pénalités prévues ;
- la revue des rapports par le client et le suivi des plans d’amélioration.

Un rapport produit par le prestataire sur ses propres performances est une preuve de faible fiabilité tant qu’il n’est pas corroboré.

### Chapitre 3 – La performance des services

Outils : supervision de bout en bout (synthetic monitoring, qui simule un utilisateur ; real user monitoring, qui mesure les utilisateurs réels) ; tableaux de bord ; revues mensuelles de service ; plans d’amélioration continue (CSI, continual service improvement).

Indicateurs d’expérience : temps de réponse perçu ; taux de transactions réussies ; satisfaction ; nombre d’incidents par utilisateur.

### Chapitre 4 – La résilience opérationnelle

**Définition – Résilience opérationnelle (operational resilience).** Capacité d’une organisation à prévenir, absorber, s’adapter et se rétablir face aux perturbations, en continuant à fournir ses services importants dans des limites tolérables.

Approche (inspirée notamment des régulateurs financiers) :

1. Identifier les services métier importants (ceux dont l’interruption nuit gravement aux clients ou au marché).
2. Fixer pour chacun une tolérance d’impact (impact tolerance) : perturbation maximale acceptable.
3. Cartographier les ressources qui le soutiennent : personnes, processus, technologies, locaux, données, fournisseurs.
4. Tester des scénarios graves mais plausibles (cyberattaque, panne d’un fournisseur cloud, perte d’un site).
5. Corriger les vulnérabilités et rendre compte à la direction.

| Notion | PCA classique | Résilience opérationnelle |
| --- | --- | --- |
| Point de départ | Processus et systèmes | Services rendus aux clients |
| Hypothèse | Un sinistre à surmonter | Les perturbations arriveront ; il faut rester dans les tolérances |
| Périmètre | Souvent interne | Chaîne complète, y compris tiers et quatrièmes parties |
| Tests | Plans de reprise | Scénarios graves mais plausibles |

### Chapitre 5 – Continuité des services et fournisseurs

Risques : fournisseur unique sans alternative ; concentration de nombreux services sur un même fournisseur cloud ; sous-traitants inconnus ; défaillance financière ; changement de propriétaire ; sortie impossible faute de réversibilité.

Contrôles :

- Classement des fournisseurs par criticité (lien avec la BIA).
- Exigences contractuelles de continuité : PCA du fournisseur, tests, notification des incidents, droit d’audit.
- Participation des fournisseurs critiques aux exercices.
- Surveillance financière et opérationnelle.
- Stratégie de sortie et solution alternative pour chaque fournisseur critique (multi-fournisseurs, réversibilité testée, dépôt de code source).
- Analyse du risque de concentration au niveau de l’organisation.

### Référentiels associés

| Référentiel | Rôle | Applicabilité |
| --- | --- | --- |
| ITIL 4 – gestion des niveaux de service, gestion de la continuité des services, gestion des fournisseurs, amélioration continue | Bonnes pratiques | Volontaire |
| ISO/IEC 20000-1:2018 | Management des services, dont niveaux de service et fournisseurs | Certification |
| COBIT 2019 – APO09 (accords de service), APO10 (fournisseurs), DSS04 (continuité), MEA01 (performance) | Critères d’audit | Volontaire |
| ISO 22301:2019 | Continuité d’activité | Certification |
| Règlement DORA (UE 2022/2554) | Résilience opérationnelle numérique du secteur financier, tiers TIC | Obligatoire pour les entités financières de l’UE |
| Principes du Comité de Bâle sur la résilience opérationnelle (2021) | Référence pour les banques | Selon les régulateurs nationaux |

## 3. Exemples, étude de cas et travaux pratiques

### Exemples professionnels

**Exemple A – Le SLA irréaliste.** La DSI promet au service commercial un rétablissement du CRM en 4 heures. Le contrat avec l’hébergeur prévoit une intervention « sous 24 heures ouvrées ». Constat : chaîne d’engagements incohérente. Recommandation : aligner le contrat de sous-traitance sur le SLA ou réviser le SLA avec le métier.

**Exemple B – L’effet pastèque.** Le prestataire du service de messagerie affiche 99,98 % de disponibilité (mesurée sur ses serveurs). Les utilisateurs se plaignent de lenteurs quotidiennes de 10 minutes pour recevoir leurs courriels. Recommandation : ajouter un indicateur de bout en bout (délai de remise des messages) et une enquête de satisfaction trimestrielle.

**Exemple C – Le fournisseur unique.** Toutes les agences d’une microfinance dépendent d’un seul opérateur de télécommunications. Une coupure de fibre isole 60 % des agences pendant 2 jours. Recommandation : double raccordement avec un second opérateur pour les agences critiques, liaison de secours 4G, procédure dégradée hors ligne.

### Étude de cas – InfoServ et la Caisse d’Épargne Régionale

L’étude porte sur la vérification indépendante d’un reporting de niveau de service. Durée conseillée : 2 heures.

**Contexte.** La Caisse d’Épargne Régionale (fictive) a confié l’hébergement de son système bancaire à l’infogérant InfoServ (fictif). Redevance mensuelle : 40 millions FCFA.

**Document 1 – Extrait du contrat.** Disponibilité mensuelle garantie : 99,9 %, calculée sur 24 h / 24, 7 j / 7. Exclusions : maintenances planifiées annoncées au moins 72 heures à l’avance, dans la limite de 4 heures par mois. Pénalité : 5 % de la redevance par tranche complète de 0,1 point en dessous de l’engagement, plafonnée à 30 %. Le rapport mensuel est produit par InfoServ.

**Document 2 – Rapport InfoServ de septembre (30 jours, 43 200 minutes).** Disponibilité : 99,95 %. Indisponibilité comptée : 21 minutes. Maintenances exclues : 325 minutes.

**Document 3 – Données de la sonde de supervision de la Caisse.** Indisponibilité totale observée : 346 minutes. Les journaux de communication montrent qu’une seule maintenance, de 60 minutes, a été annoncée 72 heures à l’avance ; les autres « maintenances » ont été déclarées le jour même après des incidents.

**Document 4 – Pilotage.** Aucune pénalité appliquée depuis 2 ans. Les rapports InfoServ sont classés sans revue. InfoServ sous-traite le réseau à un opérateur non mentionné au contrat. Aucune stratégie de sortie.

**Questions.**

1. Recalculez la disponibilité de septembre selon les règles du contrat.
2. Le SLA est-il respecté ? Calculez la pénalité due.
3. Que révèle l’écart entre le rapport et la sonde ?
4. Identifiez les autres faiblesses de pilotage du fournisseur.
5. Formulez vos recommandations.

**Corrigé.**

*Q1.* Seuls 60 minutes de maintenance répondent aux critères d’exclusion. Indisponibilité à compter : 346 − 60 = 286 minutes. Disponibilité = (43 200 − 286) / 43 200 = 99,34 %.

*Q2.* Non : 99,34 % pour 99,9 % garantis, soit 0,56 point d’écart, c’est-à-dire 5 tranches complètes de 0,1 point. Pénalité = 5 × 5 % = 25 % de 40 millions = 10 millions FCFA (sous le plafond de 30 %).

*Q3.* Un reporting non fiable : des incidents ont été requalifiés a posteriori en maintenances pour sortir du calcul. Le rapport du prestataire sur ses propres performances ne peut pas être accepté sans vérification indépendante. Les mois précédents doivent être recalculés.

*Q4.* Aucune revue des rapports ; pénalités jamais appliquées ; sous-traitant réseau inconnu (risque de quatrième partie non maîtrisé) ; pas de stratégie de sortie pour un service critique.

*Q5.* Revue mensuelle des rapports avec rapprochement systématique avec la sonde de la Caisse ; recalcul des 24 derniers mois et réclamation des pénalités dues, avec le juridique ; avenant exigeant l’accord préalable sur tout sous-traitant et sa participation aux tests de continuité ; comité de pilotage mensuel ; stratégie de sortie et plan de réversibilité ; information de la direction générale et, selon l’enjeu, du comité d’audit.

Barème indicatif (sur 20) : Q1 : 4 ; Q2 : 4 ; Q3 : 4 ; Q4 : 4 ; Q5 : 4.

### Travaux pratiques

**TP 1 – Recalcul indépendant d’un SLA (1 h).** Dans un tableur, créez deux onglets : « Rapport prestataire » (12 mois, disponibilité déclarée, minutes exclues) et « Sonde » (12 mois, liste des interruptions avec date, durée, annonce préalable oui/non et délai d’annonce). Appliquez les règles du contrat de l’étude de cas pour recalculer la disponibilité de chaque mois et la pénalité avec `=MAX(0;MIN(30%;ENT((99,9%-dispo)/0,1%)*5%))` (anglais `MAX`, `MIN`, `INT`). Validation : au moins 3 mois où le recalcul diffère du rapport ; total des pénalités dues calculé.

**TP 2 – Cartographie d’un service important (1 h).** Choisissez un service (paiement mobile, inscription en ligne, encaissement en magasin). Cartographiez sous forme de tableau toutes les ressources qui le soutiennent : applications, infrastructures, données, personnes, locaux, fournisseurs et sous-traitants connus. Pour chaque ressource, indiquez s’il existe une alternative et le délai pour l’activer. Fixez une tolérance d’impact et identifiez les 3 ressources dont la défaillance la dépasserait. Validation : la cartographie inclut au moins 2 fournisseurs ; chaque point de défaillance unique est signalé.

## 4. Vocabulaire, à retenir et QCM

### Vocabulaire bilingue

| Français | Anglais CISA |
| --- | --- |
| Accord de niveau de service | Service level agreement (SLA) |
| Accord de niveau opérationnel | Operational level agreement (OLA) |
| Contrat de sous-traitance | Underpinning contract (UC) |
| Catalogue de services | Service catalog |
| Crédit de service, pénalité | Service credit, penalty |
| Revue de service | Service review |
| Amélioration continue | Continual improvement |
| Effet pastèque | Watermelon effect |
| Supervision synthétique / des utilisateurs réels | Synthetic / real user monitoring |
| Résilience opérationnelle | Operational resilience |
| Service métier important | Important business service |
| Tolérance d’impact | Impact tolerance |
| Scénario grave mais plausible | Severe but plausible scenario |
| Risque de concentration | Concentration risk |
| Quatrième partie | Fourth party |
| Stratégie de sortie | Exit strategy |

### À retenir

- SLA vers le client, OLA entre équipes internes, contrats vers les tiers : la chaîne doit être cohérente.
- Un indicateur de service est mesurable, avec méthode, source et exclusions définies.
- Le rapport du prestataire sur lui-même se corrobore par une mesure indépendante.
- Des pénalités jamais appliquées révèlent un pilotage défaillant.
- La résilience opérationnelle part des services importants et de leur tolérance d’impact.
- Chaque fournisseur critique a une stratégie de sortie et une alternative.

### Pièges fréquents

- Accepter un taux de disponibilité sans vérifier les exclusions.
- Confondre SLA (vers le client) et OLA (interne).
- Ignorer les sous-traitants du fournisseur.
- Mesurer la disponibilité des serveurs plutôt que celle du service vue par l’utilisateur.

### QCM – modèle examen (15 questions)

Temps cible : 23 minutes.

**Q1.** Un accord de niveau opérationnel (OLA) est conclu :

- A. entre l’organisation et un fournisseur externe
- B. entre l’organisation et ses clients
- C. entre équipes internes pour soutenir un SLA
- D. entre l’auditeur et la direction

**Q2.** Quelle est la MEILLEURE preuve de la fiabilité du taux de disponibilité déclaré par un prestataire ?

- A. Un recalcul à partir de mesures indépendantes et des règles du contrat
- B. Le rapport mensuel du prestataire
- C. Une attestation du directeur du prestataire
- D. L’absence de plainte des utilisateurs

**Q3.** La DSI garantit un rétablissement en 4 heures, mais le contrat de maintenance prévoit une intervention en 8 heures. Cela révèle PRINCIPALEMENT :

- A. une bonne marge de sécurité
- B. un problème de capacité
- C. un défaut de sauvegarde
- D. une incohérence de la chaîne d’engagements rendant le SLA intenable

**Q4.** L’effet « pastèque » désigne :

- A. une hausse saisonnière de la demande
- B. des indicateurs respectés alors que les utilisateurs sont insatisfaits
- C. une panne récurrente
- D. un fournisseur unique

**Q5.** Lequel de ces engagements est le MIEUX formulé ?

- A. « Le prestataire fera ses meilleurs efforts »
- B. « Les incidents seront traités rapidement »
- C. « 95 % des incidents P1 résolus en moins de 4 heures, mesurés dans l’outil du client, hors maintenances annoncées 72 heures à l’avance »
- D. « Le service sera de haute qualité »

**Q6.** Aucune pénalité n’a été appliquée depuis 2 ans malgré des écarts. Cela indique PRINCIPALEMENT :

- A. un pilotage défaillant du fournisseur et un levier contractuel non utilisé
- B. une excellente relation avec le fournisseur
- C. un contrat parfait
- D. un SLA trop faible

**Q7.** L’approche de résilience opérationnelle part :

- A. de l’inventaire des serveurs
- B. des services métier importants pour les clients
- C. du budget informatique
- D. de la liste des fournisseurs

**Q8.** Une tolérance d’impact est :

- A. la durée de vie d’un matériel
- B. le seuil de pénalité d’un contrat
- C. le taux de disponibilité d’un serveur
- D. la perturbation maximale acceptable pour un service important

**Q9.** Le risque de concentration désigne :

- A. la dépendance de nombreux services critiques à un même fournisseur
- B. la saturation d’un serveur
- C. la concentration des données dans une seule base
- D. un nombre trop important de fournisseurs

**Q10.** Une « quatrième partie » est :

- A. un auditeur externe
- B. un client du fournisseur
- C. un sous-traitant de votre fournisseur
- D. un régulateur

**Q11.** Pour un fournisseur critique, quel contrôle de continuité est le PLUS important ?

- A. Un contrat de longue durée
- B. Une stratégie de sortie et une solution alternative éprouvée
- C. Une remise commerciale
- D. Un rapport mensuel produit par le fournisseur

**Q12.** Le catalogue de services :

- A. liste les incidents
- B. contient les contrats fournisseurs
- C. décrit les tests de continuité
- D. liste les services offerts aux utilisateurs et leurs conditions

**Q13.** Les fournisseurs critiques doivent, lors des exercices de continuité :

- A. y participer selon les modalités prévues au contrat
- B. en être exclus pour confidentialité
- C. en recevoir seulement le compte rendu
- D. les organiser à la place du client

**Q14.** La revue de service mensuelle avec un prestataire sert PRINCIPALEMENT à :

- A. négocier le prix
- B. remplacer l’audit
- C. analyser les performances, les écarts et les plans d’amélioration
- D. signer de nouveaux contrats

**Q15.** La supervision des utilisateurs réels (real user monitoring) mesure :

- A. la température des serveurs
- B. l’expérience vécue par les utilisateurs réels du service
- C. le nombre de licences
- D. la consommation électrique

### Grille de réponses

| Q | Rép. | Q | Rép. | Q | Rép. |
| --- | --- | --- | --- | --- | --- |
| 1 | C | 6 | A | 11 | B |
| 2 | A | 7 | B | 12 | D |
| 3 | D | 8 | D | 13 | A |
| 4 | B | 9 | A | 14 | C |
| 5 | C | 10 | C | 15 | B |

Score sur 15. 11 et plus : seuil pédagogique de 70 % atteint.

### Corrigé justifié

- **Q1 – C.** Définition de l’OLA. A décrit un contrat de sous-traitance, B un SLA. D est hors sujet.
- **Q2 – A.** Mesure indépendante et application des règles contractuelles. B et C proviennent du prestataire. D est indirect.
- **Q3 – D.** Le SLA ne peut être tenu si les engagements sous-jacents sont plus faibles. A est l’inverse. B et C sont hors sujet.
- **Q4 – B.** Définition. A, C et D sont d’autres notions.
- **Q5 – C.** Mesurable, avec source et exclusions. A, B et D sont vagues.
- **Q6 – A.** Les pénalités non appliquées montrent que les rapports ne sont pas exploités. B, C et D ne sont pas établis.
- **Q7 – B.** On part des services rendus. A, C et D viennent ensuite.
- **Q8 – D.** Définition. A, B et C sont d’autres notions.
- **Q9 – A.** Définition. B et C sont techniques. D est l’inverse.
- **Q10 – C.** Le fournisseur de votre fournisseur. A, B et D sont d’autres acteurs.
- **Q11 – B.** Sans alternative, la défaillance du fournisseur arrête le service. A augmente la dépendance. C est sans effet. D est déclaratif.
- **Q12 – D.** Définition. A, B et C relèvent d’autres documents.
- **Q13 – A.** Leur rôle dans la reprise doit être testé. B et C laissent un angle mort. D inverse les responsabilités.
- **Q14 – C.** Pilotage de la performance et amélioration. A et D sont accessoires. B est faux.
- **Q15 – B.** Mesure de l’expérience réelle. A, C et D sont sans rapport.

## 5. Évaluation, livrable, organisation et bilan de l’Unité 4

### Évaluation de fin de module (/100)

Validation à 70/100, seuil pédagogique interne et non seuil ISACA. Durée : 1 h 30. Envoyez-moi vos réponses pour correction.

**Partie A – 10 questions à choix multiples (40 points, 4 par question).**

1. Un contrat de sous-traitance (UC) lie : A. deux équipes internes ; B. l’organisation et un fournisseur externe ; C. la DSI et le métier ; D. l’auditeur et le comité.
2. Les exclusions d’un SLA doivent être : A. décidées librement par le prestataire chaque mois ; B. définies au contrat et vérifiables ; C. illimitées ; D. cachées au client.
3. Le MEILLEUR indicateur de la qualité perçue d’un service est : A. la disponibilité du serveur ; B. une mesure de bout en bout complétée par la satisfaction des utilisateurs ; C. le nombre de serveurs ; D. le prix du contrat.
4. Un scénario « grave mais plausible » sert à : A. calculer une pénalité ; B. tester la capacité à rester dans les tolérances d’impact ; C. choisir un fournisseur ; D. rédiger un SLA.
5. Un fournisseur critique refuse de communiquer ses sous-traitants. Le risque principal est : A. un coût plus élevé ; B. une dépendance non maîtrisée à des quatrièmes parties ; C. une baisse de performance ; D. aucun.
6. La revue des niveaux de service doit aboutir à : A. un plan d’amélioration suivi ; B. la suppression du SLA ; C. un changement de fournisseur systématique ; D. rien.
7. La résilience opérationnelle diffère du PCA classique notamment parce qu’elle : A. ignore les fournisseurs ; B. part des services rendus et de tolérances d’impact, sur toute la chaîne ; C. ne fait pas de tests ; D. concerne uniquement l’informatique.
8. Le règlement DORA concerne principalement : A. les hôpitaux ; B. les entités financières de l’UE et leurs prestataires TIC ; C. les écoles ; D. les médias.
9. Le recalcul d’un indicateur à partir des données source par l’auditeur est une technique de : A. confirmation ; B. réexécution ; C. observation ; D. entretien.
10. La concentration de tous les services critiques chez un seul fournisseur cloud doit être : A. ignorée ; B. identifiée, évaluée et traitée (alternatives, plans de sortie, acceptation formelle) ; C. interdite par l’auditeur ; D. confiée au fournisseur.

**Partie B – Questions courtes (30 points).**

1. Expliquez la cohérence nécessaire entre SLA, OLA et contrats de sous-traitance, avec un exemple d’incohérence. (10 pts)
2. Décrivez la démarche d’audit d’un reporting de niveau de service produit par un prestataire. (10 pts)
3. Décrivez les 5 étapes d’une approche de résilience opérationnelle. (10 pts)

**Partie C – Mini-cas (30 points).** Un opérateur de transport urbain vend ses billets via une application mobile hébergée par un prestataire unique, avec un paiement géré par un second prestataire. Le SLA prévoit 99,5 % de disponibilité mensuelle. En octobre, la sonde de l’opérateur mesure 7 heures d’indisponibilité (mois de 31 jours), dont 2 heures de maintenance annoncée. (1) Calculez la disponibilité et concluez sur le SLA. (10 pts) (2) Cartographiez les dépendances et les points de défaillance unique. (10 pts) (3) Proposez des mesures de résilience et de pilotage des fournisseurs. (10 pts)

Le corrigé vous sera donné après réception de vos réponses.

### Livrable professionnel : grille d’audit des SLA et tableau de pilotage des fournisseurs critiques

Produisez : (1) une grille d’audit de SLA de 20 points (contenu, mesurabilité, exclusions, cohérence avec OLA et contrats, reporting, pénalités, revue) ; (2) un tableau de pilotage pour 5 fournisseurs critiques de la Caisse d’Épargne Régionale (criticité, services soutenus, indicateurs, résultat du mois, écarts, pénalités, sous-traitants, stratégie de sortie, date du dernier test commun). Validation : la grille appliquée au contrat InfoServ fait ressortir au moins 5 écarts ; chaque fournisseur a une stratégie de sortie renseignée ou signalée absente.

### Organisation de la semaine (10 heures)

| Séance | Activité | Durée |
| --- | --- | --- |
| 1 | Cours, chapitres 1 à 3 (SLA, mesure, performance) | 1 h 30 |
| 2 | Cours, chapitres 4 et 5 (résilience, fournisseurs) | 1 h 30 |
| 3 | Référentiels (ITIL, ISO 20000, DORA) et vocabulaire, TP 2 | 2 h |
| 4 | Étude de cas InfoServ, TP 1 | 2 h |
| 5 | QCM 15 questions et analyse des erreurs | 1 h 30 |
| 6 | Livrable, évaluation /100, synthèse | 1 h 30 |

### Bilan de l’Unité 4 – Exploitation des SI et résilience

| Module | Livrable | Statut |
| --- | --- | --- |
| 12 – Exploitation, traitements, capacité, disponibilité | Programme d’audit de l’exploitation | Non validé |
| 13 – Incidents, problèmes, changements, configuration | Tableau de bord des services | Non validé |
| 14 – Sauvegarde, restauration, archivage | Politique de sauvegarde | Non validé |
| 15 – BIA, PCA, PRA, tests, crise | Programme d’audit de la continuité | Non validé |
| 16 – SLA, résilience, fournisseurs | Grille SLA et pilotage des fournisseurs | Non validé |

Modules 1 à 11 : également non validés, en attente de vos réponses. Vous avez parcouru les domaines 1 à 4, soit 74 % du poids de l’examen. Il reste le domaine 5 (26 %) et la préparation finale.

**Module suivant (intitulé de votre plan) :** Module 17 – Gouvernance de la sécurité, classification, propriété et cycle de vie des actifs, début de l’Unité 5 (domaine 5).

### Sources

- PeopleCert, ITIL 4 (gestion des niveaux de service, continuité des services, fournisseurs).
- ISO/IEC 20000-1:2018 ; ISO 22301:2019.
- ISACA, COBIT 2019 (APO09, APO10, DSS04, MEA01) ; CISA Review Manual, 28e édition, chapitre 4.
- Règlement (UE) 2022/2554 (DORA), sur eur-lex.europa.eu.
- Comité de Bâle sur le contrôle bancaire, Principles for Operational Resilience (2021), sur bis.org.

Références citées de mémoire, sans recherche pour ce module : vérifiez les éditions en vigueur.
