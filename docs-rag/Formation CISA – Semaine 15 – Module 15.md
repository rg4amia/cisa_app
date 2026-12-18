# Formation CISA – Semaine 15 – Module 15

Dec 18, 2026 · @Ben Ali Cherif

## 1. Statut, fiche pédagogique et introduction

La semaine 15 porte sur la continuité d’activité : analyse d’impact (BIA), plan de continuité (PCA), plan de reprise informatique (PRA), objectifs RTO et RPO, tests et gestion de crise. Intitulé issu de votre plan. Statut : Modules 1 à 14 non validés (évaluations en attente).

| Rubrique | Contenu |
| --- | --- |
| Module | Module 15 – BIA, PCA/BCP, PRA/DRP, RTO, RPO, tests et gestion de crise |
| Domaine CISA | Domaine 4 – Information Systems Operations and Business Resilience (26 %) |
| Durée | 10 heures (semaine 15) |
| Prérequis | Module 14 (sauvegarde, RPO, RTO) |
| Niveau | Intermédiaire |

**Objectifs mesurables.** À la fin du module, vous serez capable de :

1. Conduire les étapes d’une analyse d’impact sur l’activité et en déduire RTO, RPO et durée maximale d’interruption admissible.
2. Distinguer PCA, PRA, plan de gestion de crise et plan de communication.
3. Choisir une stratégie de secours (site chaud, tiède, froid, miroir, cloud, accord réciproque) selon le RTO et le coût.
4. Décrire les types de tests (revue documentaire, exercice sur table, simulation, test parallèle, interruption complète) et leurs risques.
5. Auditer un PCA : approbation, mise à jour, tests, écarts.
6. Décrire l’organisation d’une cellule de crise.

**Compétences visées.** Lecture critique d’une BIA ; vérification de la cohérence entre objectifs métier et solutions techniques ; analyse d’un rapport d’exercice.

### Pourquoi ce sujet est important pour un auditeur

La continuité est l’un des sujets les plus testés du domaine 4. Un PCA jamais testé ou non mis à jour donne une fausse assurance à la direction. À l’examen, retenez l’ordre logique : la BIA vient en premier, elle fixe les priorités et les objectifs ; la stratégie et les plans en découlent ; les tests prouvent qu’ils fonctionnent. Retenez aussi que la sécurité des personnes passe toujours avant tout le reste.

## 2. Cours théorique et référentiels

La continuité se construit dans cet ordre : analyse d’impact, stratégie, plans, tests, maintien ; chaque étape est validée par la direction.

### Chapitre 1 – Vocabulaire de la continuité

| Terme | Anglais | Définition |
| --- | --- | --- |
| Plan de continuité d’activité (PCA) | Business continuity plan (BCP) | Ensemble des mesures permettant de poursuivre les activités critiques pendant et après une perturbation |
| Plan de reprise informatique (PRA) | Disaster recovery plan (DRP) | Volet technique du PCA : rétablissement des systèmes, données et infrastructures |
| Plan de gestion de crise | Crisis management plan | Organisation de la décision et de la communication pendant une crise |
| Plan de communication de crise | Crisis communication plan | Messages, porte-parole et canaux vers salariés, clients, régulateur, médias |
| Analyse d’impact sur l’activité | Business impact analysis (BIA) | Analyse des conséquences d’une interruption sur chaque processus dans le temps |
| Durée maximale d’interruption admissible (DMIA) | Maximum tolerable downtime (MTD) | Durée au-delà de laquelle l’interruption met en péril l’organisation |
| RTO | Recovery time objective | Délai cible de reprise d’un processus ou d’un système ; il doit être inférieur à la DMIA |
| RPO | Recovery point objective | Perte de données maximale acceptable, exprimée en temps |
| Objectif de niveau de service en mode dégradé | Service delivery objective (SDO) | Niveau de service minimal à assurer pendant la reprise |
| Temps de rétablissement effectif | Work recovery time (WRT) | Temps nécessaire, après la remise en service technique, pour vérifier les données et reprendre l’activité |

Relation usuelle : RTO + WRT ≤ DMIA.

### Chapitre 2 – L’analyse d’impact sur l’activité (BIA)

**Étapes :**

1. Recenser les processus métier et leurs responsables.
2. Évaluer, pour chaque processus, l’impact d’une interruption dans le temps (1 heure, 1 jour, 1 semaine) : financier, réglementaire, réputationnel, humain, contractuel.
3. Déterminer la DMIA, le RTO, le RPO et le niveau de service minimal.
4. Identifier les dépendances : applications, données, infrastructures, fournisseurs, personnes clés, locaux.
5. Classer les processus par criticité.
6. Faire valider les résultats par la direction.

La BIA est réalisée avec les responsables métier ; la DSI apporte la connaissance des dépendances techniques. L’**appréciation des risques** (quelles menaces, quelle probabilité) est complémentaire : la BIA mesure l’impact quelle que soit la cause.

**Lien coût / RTO.** Plus le RTO est court, plus la solution de secours est coûteuse. Le bon RTO se situe là où le coût de la solution est justifié par le coût de l’interruption évitée.

### Chapitre 3 – Les stratégies de reprise

| Solution | Anglais | Description | RTO typique | Coût |
| --- | --- | --- | --- | --- |
| Site miroir / actif-actif | Mirrored / active-active site | Deux sites en production, données synchronisées | Quasi nul | Très élevé |
| Site chaud | Hot site | Site équipé, systèmes prêts, données récentes | Quelques heures | Élevé |
| Site tiède | Warm site | Infrastructure partielle, systèmes à installer ou restaurer | Un à quelques jours | Moyen |
| Site froid | Cold site | Locaux avec énergie et climatisation, sans matériel | Plusieurs jours à semaines | Faible |
| Site mobile | Mobile site | Unité transportable équipée | Variable | Moyen |
| Accord réciproque | Reciprocal agreement | Deux organisations s’hébergent mutuellement | Incertain | Faible, mais peu fiable |
| Reprise dans le cloud | Disaster recovery as a service (DRaaS) | Réplication vers un fournisseur cloud, démarrage à la demande | Heures | Variable, souvent modéré |

Les accords réciproques sont rarement fiables : capacités insuffisantes, compatibilité, confidentialité, absence de garantie juridique. Un site de secours trop proche peut être touché par le même sinistre ; un site trop éloigné complique le déplacement des équipes.

La continuité ne concerne pas que l’informatique : locaux de repli, travail à distance, procédures manuelles de secours, fournisseurs alternatifs, personnes clés et suppléants.

### Chapitre 4 – Contenu et maintien des plans

**Contenu d’un PCA :** objet et périmètre ; critères de déclenchement et autorité qui déclenche ; organisation et rôles (avec suppléants) ; liste d’appel à jour ; procédures par processus critique ; ressources nécessaires ; procédures de retour à la normale ; annexes (contacts fournisseurs, inventaires, contrats).

**Principes :** la sécurité des personnes est la première priorité ; le plan est accessible hors du système qu’il protège (copie papier ou hors site) ; il est mis à jour après chaque changement significatif (organisation, système, fournisseur) et revu au moins une fois par an ; il est approuvé par la direction.

### Chapitre 5 – Les tests

| Type de test | Anglais | Description | Perturbation |
| --- | --- | --- | --- |
| Revue documentaire | Checklist / desk check | Vérification du contenu et de l’actualité du plan | Aucune |
| Exercice sur table | Tabletop / walkthrough | Les acteurs déroulent un scénario autour d’une table | Aucune |
| Simulation | Simulation | Scénario réaliste, mobilisation des équipes sans bascule réelle | Faible |
| Test parallèle | Parallel test | Activation du site de secours et traitements en parallèle de la production | Faible à moyenne |
| Interruption complète | Full interruption test | Arrêt de la production et bascule réelle | Élevée, risqué |

Progression recommandée : du moins perturbant au plus perturbant. Le test d’interruption complète n’est réalisé que lorsque les tests précédents sont concluants et avec l’accord de la direction.

**Bonnes pratiques :** objectifs mesurables (RTO, RPO atteints ?) ; observateurs indépendants (l’audit peut l’être) ; compte rendu écrit ; plan d’action sur les écarts ; mise à jour du plan. Un test qui révèle des problèmes n’est pas un échec : c’est son but.

### Chapitre 6 – Gestion de crise

Cellule de crise : décideur (direction générale), coordinateur, responsables métier, DSI, communication, juridique, RH, sécurité. Elle dispose d’un lieu principal et d’un lieu de repli, d’outils de communication indépendants des systèmes potentiellement touchés, d’une main courante (journal des décisions). Après la crise : retour d’expérience (lessons learned) et mise à jour des plans.

### Rôle de l’auditeur

L’auditeur vérifie : l’existence et la validation de la BIA ; la cohérence entre RTO-RPO et solutions techniques ; l’approbation et l’actualité des plans ; la réalisation et les résultats des tests ; le suivi des écarts ; la formation des acteurs ; la couverture des fournisseurs critiques. Il peut observer un exercice ; il ne rédige pas le plan.

### Référentiels associés

| Référentiel | Rôle | Applicabilité |
| --- | --- | --- |
| ISO 22301:2019 | Système de management de la continuité d’activité | Certification |
| ISO 22313 | Lignes directrices pour ISO 22301 | Volontaire |
| ISO/TS 22317 | Lignes directrices pour la BIA | Volontaire |
| ISO/IEC 27031 | Préparation des TIC à la continuité | Volontaire |
| NIST SP 800-34 Rev. 1 | Planification de la continuité des systèmes d’information | Volontaire |
| COBIT 2019 – DSS04 (gérer la continuité) | Critères d’audit | Volontaire |
| DRI International, BCI Good Practice Guidelines | Bonnes pratiques professionnelles | Volontaire |
| Exigences sectorielles (ex. DORA dans la finance européenne, régulateurs bancaires) | Tests de résilience obligatoires | Selon le secteur |

## 3. Exemples, étude de cas et travaux pratiques

### Exemples professionnels

**Exemple A – Le PCA dans le serveur.** Une entreprise stocke son unique exemplaire du PCA sur le serveur de fichiers. Lors d’un rançongiciel, le serveur est chiffré : personne ne retrouve la liste d’appel ni les procédures. Recommandation : copies hors ligne et hors site, accessibles aux membres de la cellule de crise.

**Exemple B – Le RTO irréaliste.** La BIA fixe un RTO de 2 heures pour la plateforme de paiement. La solution choisie est un site froid avec restauration depuis bandes. Le test montre 3 jours de reprise. Constat : incohérence entre objectif métier et solution. La direction doit soit financer une solution plus rapide, soit accepter formellement un RTO plus long, en connaissance de l’impact.

**Exemple C – Le test toujours réussi.** Depuis 4 ans, le test annuel du PRA est un exercice sur table qui « réussit » toujours. Aucun test technique n’a jamais eu lieu. Recommandation : programme de tests progressif incluant un test parallèle annuel des systèmes critiques, avec mesure du RTO et du RPO réels.

### Étude de cas – Banque Côtière

L’étude porte sur l’audit du dispositif de continuité d’une banque. Durée conseillée : 2 heures.

**Contexte.** Banque Côtière (fictive), 900 salariés, 45 agences. Siège et datacenter principal dans le même immeuble, situé en zone inondable. Le régulateur exige un PCA testé annuellement (exigence fictive pour le cas).

**Document 1 – Extrait de la BIA (validée il y a 3 ans).**

| Processus | DMIA | RTO | RPO |
| --- | --- | --- | --- |
| Paiements et virements | 4 h | 2 h | 0 (aucune perte) |
| Guichets et agences | 8 h | 4 h | 15 min |
| Crédits | 3 jours | 48 h | 24 h |
| Paie interne | 5 jours | 72 h | 24 h |

**Document 2 – Dispositif technique.** Site de secours tiède à 4 km, dans la même zone inondable. Réplication asynchrone toutes les 30 minutes. Remise en service estimée des paiements : 12 heures.

**Document 3 – Tests.** Dernier test : exercice sur table il y a 14 mois. Aucun test technique depuis 3 ans. La liste d’appel contient 9 personnes ayant quitté la banque.

**Document 4 – Organisation.** Le PCA est approuvé par le DSI. Une nouvelle application de banque mobile, lancée il y a 1 an, n’apparaît ni dans la BIA ni dans le PCA.

**Questions.**

1. Comparez objectifs et capacités pour les paiements. Que concluez-vous ?
2. Quels risques présente le choix du site de secours ?
3. Identifiez les faiblesses de gouvernance et de maintien du PCA.
4. Quelle est la priorité absolue, et qui doit décider ?
5. Formulez vos recommandations.

**Corrigé.**

*Q1.* Pour les paiements : RTO exigé 2 h, capacité estimée 12 h (et jamais testée) ; DMIA 4 h dépassée de 8 h. RPO exigé 0, mais réplication asynchrone toutes les 30 minutes : jusqu’à 30 minutes de transactions perdues. Le dispositif ne permet pas de tenir les objectifs ; la banque est exposée à une interruption mettant en péril son activité.

*Q2.* Site à 4 km dans la même zone inondable : une inondation peut toucher les deux sites à la fois. Site tiède incompatible avec un RTO de 2 h.

*Q3.* BIA vieille de 3 ans, non mise à jour (banque mobile absente) ; PCA approuvé par le DSI et non par la direction générale ; aucun test technique depuis 3 ans, non-respect de l’exigence réglementaire annuelle ; liste d’appel obsolète.

*Q4.* L’écart entre objectifs et capacités sur les paiements, aggravé par le site de secours exposé au même risque. La décision (investir ou accepter un risque résiduel) appartient à la direction générale et au conseil ; l’auditeur doit l’escalader sans attendre au comité d’audit, vu l’enjeu réglementaire et vital.

*Q5.* Direction générale : mettre à jour la BIA (incluant la banque mobile) et approuver le PCA ; décider d’une stratégie compatible avec les objectifs (site chaud ou actif-actif hors zone inondable, réplication synchrone pour les paiements). DSI : test parallèle des paiements avec mesure du RTO-RPO réels ; programme annuel de tests progressifs. Responsable du PCA : mise à jour trimestrielle de la liste d’appel ; revue annuelle et après tout changement majeur ; information du régulateur selon les obligations.

Barème indicatif (sur 20) : Q1 : 5 ; Q2 : 3 ; Q3 : 4 ; Q4 : 3 ; Q5 : 5.

### Travaux pratiques

**TP 1 – Mini-BIA (1 h 15).** Choisissez une organisation que vous connaissez (votre service, une association, une PME). Recensez 5 processus. Pour chacun, estimez l’impact d’une interruption à 4 h, 1 jour, 1 semaine (échelle 1 à 5 sur 4 axes : financier, réglementaire, image, clientèle), déduisez DMIA, RTO, RPO, dépendances (applications, personnes, fournisseurs). Validation : un tableau complet ; RTO ≤ DMIA pour chaque processus ; dépendances identifiées.

**TP 2 – Exercice sur table (45 min).** Scénario : « Lundi 7 h, le datacenter est inondé ; le réseau mobile est saturé. » Rédigez la chronologie des 4 premières heures : qui déclenche, qui est appelé, quelles décisions, quels messages (salariés, clients, régulateur). Identifiez 5 écarts que l’exercice révélerait dans le PCA de Banque Côtière. Validation : la sécurité des personnes apparaît en premier ; chaque décision a un décideur identifié.

## 4. Vocabulaire, à retenir et QCM

### Vocabulaire bilingue

| Français | Anglais CISA |
| --- | --- |
| Plan de continuité d’activité | Business continuity plan (BCP) |
| Plan de reprise informatique | Disaster recovery plan (DRP) |
| Analyse d’impact sur l’activité | Business impact analysis (BIA) |
| Durée maximale d’interruption admissible | Maximum tolerable downtime (MTD) |
| Objectif de niveau de service en mode dégradé | Service delivery objective (SDO) |
| Site chaud / tiède / froid | Hot / warm / cold site |
| Site miroir | Mirrored site |
| Accord réciproque | Reciprocal agreement |
| Reprise en tant que service | Disaster recovery as a service (DRaaS) |
| Exercice sur table | Tabletop exercise |
| Test parallèle | Parallel test |
| Test d’interruption complète | Full interruption test |
| Cellule de crise | Crisis management team |
| Liste d’appel | Call tree |
| Retour d’expérience | Lessons learned |
| Mode dégradé | Degraded mode |

### À retenir

- La BIA vient en premier et est réalisée avec le métier.
- RTO ≤ DMIA ; RPO nul = réplication synchrone.
- Plus le RTO est court, plus la solution est chère : c’est la direction qui arbitre.
- La sécurité des personnes passe avant tout.
- Le PCA est approuvé par la direction, conservé hors site, mis à jour et testé régulièrement.
- Tests progressifs ; l’interruption complète est le plus risqué.

### Pièges fréquents

- Commencer par choisir un site de secours avant la BIA.
- Faire fixer le RTO par la DSI.
- Considérer un exercice sur table comme une preuve de capacité technique.
- Accepter un site de secours exposé au même risque que le site principal.

### QCM – modèle examen (15 questions)

Temps cible : 23 minutes.

**Q1.** Quelle est la PREMIÈRE étape de l’élaboration d’un plan de continuité ?

- A. Choisir le site de secours
- B. Réaliser l’analyse d’impact sur l’activité
- C. Rédiger la liste d’appel
- D. Tester le plan

**Q2.** Dans un plan de continuité, la priorité ABSOLUE est :

- A. la reprise des systèmes financiers
- B. la protection des données
- C. la communication aux médias
- D. la sécurité des personnes

**Q3.** Un processus exige un RTO de 4 heures. Quelle solution est la PLUS adaptée en rapport coût-délai ?

- A. Un site chaud
- B. Un site froid
- C. Un accord réciproque
- D. Un site tiède sans données

**Q4.** Le PRINCIPAL risque d’un accord réciproque de secours est :

- A. son coût élevé
- B. sa complexité juridique excessive
- C. une capacité et une disponibilité non garanties au moment du sinistre
- D. sa durée de mise en place

**Q5.** Qui doit approuver le plan de continuité d’activité ?

- A. Le DSI
- B. La direction générale
- C. L’auditeur
- D. Le fournisseur du site de secours

**Q6.** Quel test vérifie la capacité technique de reprise SANS interrompre la production ?

- A. Le test parallèle
- B. La revue documentaire
- C. L’exercice sur table
- D. Le test d’interruption complète

**Q7.** Quel type de test présente le PLUS de risques pour l’activité ?

- A. La revue documentaire
- B. L’exercice sur table
- C. La simulation
- D. Le test d’interruption complète

**Q8.** Le RTO d’un processus doit être :

- A. supérieur à la DMIA
- B. égal au RPO
- C. inférieur à la durée maximale d’interruption admissible
- D. fixé par l’auditeur

**Q9.** Où conserver le plan de continuité ?

- A. En copies hors site et hors ligne, accessibles aux membres de la cellule de crise
- B. Uniquement sur le serveur de fichiers
- C. Dans le bureau du DSI
- D. Dans la messagerie de l’entreprise

**Q10.** Un test révèle que le RTO réel est le triple de l’objectif. Que faut-il faire EN PREMIER ?

- A. Supprimer le RTO de la BIA
- B. Établir un plan d’action et informer la direction, qui arbitrera entre investissement et acceptation du risque
- C. Arrêter les tests
- D. Changer de fournisseur immédiatement

**Q11.** Le PRINCIPAL risque d’un site de secours situé à quelques kilomètres du site principal est :

- A. le coût de transport
- B. la lenteur du réseau
- C. d’être touché par le même sinistre régional
- D. l’absence de climatisation

**Q12.** Une application critique lancée il y a un an n’apparaît pas dans le PCA. Cela révèle PRINCIPALEMENT :

- A. une erreur de l’auditeur
- B. une application sans importance
- C. un défaut de sauvegarde
- D. une absence de mise à jour de la BIA et du PCA après un changement significatif

**Q13.** Lors d’un exercice de continuité, le rôle le PLUS approprié de l’auditeur est :

- A. observateur indépendant
- B. coordinateur de la cellule de crise
- C. décideur du déclenchement
- D. responsable de la reprise technique

**Q14.** Un RPO nul pour les virements exige :

- A. une sauvegarde quotidienne
- B. une réplication synchrone
- C. un site froid
- D. une réplication asynchrone toutes les heures

**Q15.** L’analyse d’impact sur l’activité est réalisée PRINCIPALEMENT avec :

- A. les fournisseurs
- B. l’auditeur externe
- C. les responsables métier
- D. les administrateurs système uniquement

### Grille de réponses

| Q | Rép. | Q | Rép. | Q | Rép. |
| --- | --- | --- | --- | --- | --- |
| 1 | B | 6 | A | 11 | C |
| 2 | D | 7 | D | 12 | D |
| 3 | A | 8 | C | 13 | A |
| 4 | C | 9 | A | 14 | B |
| 5 | B | 10 | B | 15 | C |

Score sur 15. 11 et plus : seuil pédagogique de 70 % atteint.

### Corrigé justifié

- **Q1 – B.** La BIA fixe priorités et objectifs. A, C et D en découlent.
- **Q2 – D.** Les personnes passent avant les biens et les données. A, B et C sont importants mais secondaires.
- **Q3 – A.** Le site chaud permet une reprise en quelques heures. B et D sont trop lents. C est peu fiable.
- **Q4 – C.** Le partenaire peut ne pas avoir la capacité libre, ou être touché lui-même. A est faux : c’est peu coûteux. B et D sont secondaires.
- **Q5 – B.** La continuité engage l’organisation entière. A met en œuvre le PRA. C et D ne décident pas.
- **Q6 – A.** Le site de secours tourne en parallèle de la production. B et C ne testent pas la technique. D interrompt la production.
- **Q7 – D.** Une bascule réelle peut provoquer une vraie interruption. A, B et C sont peu ou pas perturbants.
- **Q8 – C.** Il faut reprendre avant que l’impact devienne intolérable. A est l’inverse. B confond deux notions. D est faux.
- **Q9 – A.** Le plan doit rester disponible si le SI est hors service. B, C et D peuvent être indisponibles en crise.
- **Q10 – B.** L’écart est un risque que la direction doit arbitrer. A masque le problème. C l’aggrave. D est prématuré.
- **Q11 – C.** Inondation, séisme ou coupure régionale peuvent toucher les deux sites. A, B et D sont secondaires.
- **Q12 – D.** Le PCA doit suivre les changements. A, B et C ne sont pas établis.
- **Q13 – A.** L’auditeur observe et évalue, sans rôle opérationnel. B, C et D compromettent son indépendance.
- **Q14 – B.** Seule une écriture simultanée sur les deux sites évite toute perte. A, C et D entraînent une perte.
- **Q15 – C.** Le métier connaît l’impact des interruptions. A, B et D apportent des informations complémentaires.

## 5. Évaluation, livrable, organisation et suivi

### Évaluation de fin de module (/100)

Validation à 70/100, seuil pédagogique interne et non seuil ISACA. Durée : 1 h 30. Envoyez-moi vos réponses pour correction.

**Partie A – 10 questions à choix multiples (40 points, 4 par question).**

1. Le PRA est : A. le plan de communication de crise ; B. le volet technique de reprise des systèmes ; C. une analyse d’impact ; D. un contrat d’assurance.
2. Un site froid dispose : A. de systèmes prêts et de données récentes ; B. de locaux et d’utilités, sans matériel informatique installé ; C. d’un miroir actif ; D. d’aucun local.
3. La BIA doit être revue : A. jamais ; B. périodiquement et après tout changement significatif ; C. tous les 10 ans ; D. uniquement après un sinistre.
4. Le temps de rétablissement effectif (WRT) correspond : A. au temps de restauration technique ; B. au temps nécessaire, après la reprise technique, pour vérifier les données et reprendre l’activité ; C. au temps de détection ; D. au temps de test.
5. La cellule de crise doit disposer de moyens de communication : A. hébergés uniquement sur le SI touché ; B. indépendants des systèmes potentiellement atteints ; C. personnels uniquement ; D. publics.
6. Un exercice sur table permet surtout : A. de mesurer le RTO réel ; B. de vérifier la compréhension des rôles et la cohérence du plan ; C. de basculer en production ; D. de tester les sauvegardes.
7. La stratégie de reprise est choisie en fonction : A. du prix le plus bas ; B. des objectifs de la BIA et du coût, avec arbitrage de la direction ; C. des préférences de la DSI ; D. du fournisseur habituel.
8. Un plan de continuité qui ne couvre que l’informatique : A. est complet ; B. est incomplet, car la continuité concerne aussi locaux, personnes, fournisseurs et procédures manuelles ; C. est obligatoire ; D. est suffisant pour l’audit.
9. La liste d’appel doit être : A. mise à jour régulièrement et testée ; B. confidentielle au point d’être inaccessible ; C. revue tous les 5 ans ; D. stockée sur le seul intranet.
10. Après une crise réelle, il faut : A. archiver le plan ; B. conduire un retour d’expérience et mettre à jour les plans ; C. supprimer la main courante ; D. changer de DSI.

**Partie B – Questions courtes (30 points).**

1. Décrivez les 6 étapes de la BIA et expliquez la relation entre DMIA, RTO et WRT. (10 pts)
2. Comparez 5 stratégies de reprise (délai, coût, risques). (10 pts)
3. Décrivez un programme de tests sur 2 ans pour une entreprise qui n’a jamais testé son PCA. (10 pts)

**Partie C – Mini-cas (30 points).** Une entreprise de distribution d’eau a un PCA approuvé il y a 5 ans par le DSI, jamais testé. Le système de supervision du réseau d’eau (télégestion) n’y figure pas. Le site de secours est un accord réciproque avec une société voisine. (1) Identifiez les faiblesses. (10 pts) (2) Proposez un plan d’action priorisé. (10 pts) (3) Indiquez ce que l’auditeur doit communiquer, à qui et quand. (10 pts)

Le corrigé vous sera donné après réception de vos réponses.

### Livrable professionnel : programme d’audit de la continuité d’activité

Rédigez le programme d’audit du dispositif de continuité de Banque Côtière : objectifs, périmètre, critères (ISO 22301, COBIT DSS04, exigences du régulateur), 15 tests au moins couvrant BIA, stratégie, plans, tests, maintien, crise, fournisseurs. Ajoutez une grille d’observation d’exercice (20 points). Validation : chaque test précise la preuve ; au moins 3 tests comparent les objectifs aux capacités mesurées.

### Organisation de la semaine (10 heures)

| Séance | Activité | Durée |
| --- | --- | --- |
| 1 | Cours, chapitres 1 à 3 (vocabulaire, BIA, stratégies) | 1 h 30 |
| 2 | Cours, chapitres 4 à 6 (plans, tests, crise) | 1 h 30 |
| 3 | Référentiels (ISO 22301, NIST 800-34) et vocabulaire, TP 1 | 2 h |
| 4 | Étude de cas Banque Côtière, TP 2 | 2 h |
| 5 | QCM 15 questions et analyse des erreurs | 1 h 30 |
| 6 | Livrable, évaluation /100, synthèse | 1 h 30 |

### Suivi de progression

| Élément | Statut |
| --- | --- |
| Modules 1 à 14 | Non validés : réponses et livrables en attente |
| Module 15 – QCM et évaluation | En attente |
| Livrable programme d’audit de la continuité | À produire |

**Module suivant (intitulé de votre plan) :** Module 16 – SLA, performance, résilience, continuité des services et fournisseurs. Il clôt l’Unité 4.

### Sources

- ISO 22301:2019 ; ISO 22313:2020 ; ISO/TS 22317:2021 ; ISO/IEC 27031.
- NIST SP 800-34 Rev. 1, Contingency Planning Guide, sur csrc.nist.gov.
- ISACA, COBIT 2019 (DSS04) ; CISA Review Manual, 28e édition, chapitre 4.
- BCI, Good Practice Guidelines ; DRI International, Professional Practices.

Références citées de mémoire, sans recherche pour ce module : vérifiez les éditions en vigueur.
