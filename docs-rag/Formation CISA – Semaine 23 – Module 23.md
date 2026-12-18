# Formation CISA – Semaine 23 – Module 23

Dec 18, 2026 · @Ben Ali Cherif

## 1. Statut, fiche pédagogique et méthode de révision

**Statut : module non validé.** Aucune évaluation n’a encore été soumise ; le module ne sera déclaré validé qu’après correction de vos réponses ou confirmation explicite de votre part. Le seuil de 70/100 est un seuil pédagogique interne ; ce n’est pas le seuil officiel de réussite de l’ISACA (note mise à l’échelle de 200 à 800, réussite à 450).

### 1.1 Fiche pédagogique

| Rubrique | Contenu |
| --- | --- |
| Formation | CISA – ISACA, audit des systèmes d’information, niveau intermédiaire |
| Unité | Unité 6 – Préparation à l’examen |
| Module | Module 23 – Révision structurée des Domaines 4 et 5 (exploitation et résilience, protection des actifs informationnels) |
| Poids à l’examen | Domaine 4 : 26 % ; Domaine 5 : 26 % (soit 52 % au total, plus de la moitié de l’examen) |
| Semaine | 23 sur 24 (10 h : 3 h cours de révision, 2 h référentiels et vocabulaire, 2 h cas, 2 h QCM, 1 h synthèse) |
| Prérequis | Modules 12 à 21 |
| Livrable | Fiches de révision (une page par domaine) et journal des erreurs mis à jour |
| Évaluation | QCM de 15 questions + évaluation de fin de module sur 100 (seuil pédagogique 70/100) |

### 1.2 Objectifs d’apprentissage

1. Retrouver les notions clés des Modules 12 à 21 et les règles de décision « meilleure réponse ».
2. Relier exploitation, continuité et sécurité : un même événement touche souvent les deux domaines.
3. Maîtriser les calculs fréquents (disponibilité, RTO et RPO, perte annuelle attendue).
4. Compléter son journal des erreurs pour la semaine 24.

### 1.3 Méthode de révision conseillée

1. **Commencez par vos erreurs** du Module 22 : identifiez si elles viennent d’une notion ou d’un raisonnement.
2. **Rappel actif** : répondez sans cours, puis comparez.
3. **Raisonnement de l’auditeur** : objectif métier, risque, contrôle, preuve, autorité, meilleure première action.
4. **Priorisation** : le Domaine 4 est le plus lourd avec le Domaine 5 ; passez plus de temps sur les notions où vous hésitez.

*Remarque : les titres des Modules 1 à 10 sont des hypothèses ; les Modules 12 à 21 suivent votre plan officiel.*

## 2. Révision structurée des Domaines 4 et 5

### 2.1 Domaine 4 – Exploitation des SI et résilience des activités (26 %)

| Thème | À retenir | Règle de décision |
| --- | --- | --- |
| Exploitation | Planification des traitements, supervision, gestion de la capacité, de la disponibilité et des supports | Un traitement non planifié ni tracé est un risque d’intégrité et de continuité |
| Incidents et problèmes | Incident : rétablir le service ; problème : traiter la cause | Le classement par gravité et la résolution dans les délais mesurent l’efficacité |
| Changements | Demande, évaluation, approbation, test, mise en production, retour arrière ; urgence formelle | Aucun changement sans approbation ; l’urgence est documentée ensuite |
| Configuration | Base des éléments de configuration (CMDB), référentiel de base | Sans inventaire fiable, ni patch ni sécurité ne sont maîtrisés |
| Capacité et disponibilité | Mesures d’usage, tendances, redondance ; MTBF et MTTR | Disponibilité = MTBF ÷ (MTBF + MTTR) |
| Sauvegarde et restauration | Règle 3-2-1, sauvegardes hors ligne et chiffrées, tests de restauration | Une sauvegarde non testée n’est pas une preuve de récupérabilité |
| Archivage et rétention | Durées selon la loi et le métier, destruction sécurisée | Concilier conservation légale et minimisation des données personnelles |
| BIA | Analyse d’impact : processus critiques, impacts dans le temps, dépendances | Le BIA précède le plan : il détermine RTO, RPO, priorités |
| Continuité et reprise | PCA (continuité d’activité), PRA (reprise informatique), sites de secours (chaud, tiède, froid) | RTO bas implique solution plus coûteuse (site chaud) |
| Tests de continuité | Revue de document, exercice sur table, simulation, bascule réelle | Le test prouve la capacité ; un plan non testé est une hypothèse |
| Fournisseurs et SLA | Niveaux de service, pénalités, rapports, sortie | Les pénalités ne remplacent pas la continuité du service |

### 2.2 Domaine 5 – Protection des actifs informationnels (26 %)

| Thème | À retenir | Règle de décision |
| --- | --- | --- |
| Gouvernance de la sécurité | CIA, SMSI (ISO 27001), propriétaire d’actif, classification, cycle de vie | Le propriétaire décide de la classification et des accès ; l’informatique est dépositaire |
| IAM | Identification, authentification (MFA), autorisation, journalisation | Moindre privilège ; revues périodiques par les propriétaires |
| Séparation des tâches | Rôles incompatibles, contrôles compensatoires | Un contrôle compensatoire doit être réellement exécuté et tracé |
| Accès privilégiés | PAM, comptes génériques, de service, d’urgence | Plus les droits sont élevés, plus le contrôle est fort |
| Sécurité physique | Zones, badges, incendie, énergie, climatisation | L’auditeur observe et rapproche registres et listes |
| Réseau | Segmentation, pare-feu, DMZ, VPN, IDS/IPS, sans-fil | La segmentation limite la propagation latérale |
| Systèmes et cloud | Durcissement, correctifs, EDR ; responsabilité partagée | Le client reste responsable de ses données, identités et configuration |
| Cryptographie | Symétrique, asymétrique, hachage, signature, PKI, gestion des clés | Chiffrer : clé publique du destinataire ; signer : clé privée de l’émetteur |
| Sécurité applicative | OWASP Top 10, requêtes paramétrées, API, bases de données | Prévenir par conception ; vérifier les autorisations côté serveur |
| Vulnérabilités | Scan, test d’intrusion, CVSS, délais de correction, exceptions | CVSS n’est pas le risque : tenir compte de l’exposition et de l’exploitation |
| Journalisation et détection | Journaux centralisés et protégés, SIEM, SOC | Les journaux sont la preuve : hors du contrôle de ceux qu’ils surveillent |
| Réponse aux incidents | Préparer, détecter, confiner, éradiquer, rétablir, enseignements ; preuves numériques | L’auditeur n’agit pas en opérationnel ; il escalade les expositions actives |
| Sensibilisation et menaces | Hameçonnage, ingénierie sociale, veille, ATT&CK | La sensibilisation se mesure par des résultats |

### 2.3 Formules à connaître

```latex
D = \frac{MTBF}{MTBF + MTTR}
```

```latex
ALE = SLE \times ARO \qquad SLE = AV \times EF
```

| Notion | Lecture et exemple |
| --- | --- |
| Disponibilité | MTBF = 1 000 h, MTTR = 4 h : 1 000 ÷ 1 004 ≈ 99,60 % |
| RTO (Recovery Time Objective) | Durée maximale d’interruption acceptable |
| RPO (Recovery Point Objective) | Quantité maximale de données perdues acceptable, exprimée en temps |
| ALE | Perte annuelle attendue = perte par événement × fréquence annuelle ; exemple : AV 500 000, EF 40 % donne SLE 200 000 ; ARO 0,25 donne ALE 50 000 |
| Lien RPO et sauvegarde | Sauvegarde quotidienne : RPO d’environ 24 h ; réplication en continu : RPO proche de zéro |
| Taux de correctifs | Conformes ÷ total ; objectif de la politique à comparer |

## 3. Tableaux comparatifs, pièges et étude de cas intégrée

### 3.1 Tableaux comparatifs

| Notion A | Notion B | Différence clé |
| --- | --- | --- |
| Incident | Problème | L’incident se traite pour rétablir le service ; le problème pour supprimer la cause |
| PCA | PRA | Le plan de continuité couvre le métier ; le plan de reprise couvre le rétablissement informatique |
| RTO | RPO | Durée d’interruption acceptable contre perte de données acceptable |
| Site chaud | Site froid | Le chaud est prêt à basculer vite et coûte cher ; le froid exige un délai long et coûte peu |
| Sauvegarde | Archivage | La sauvegarde sert à restaurer ; l’archivage conserve des données pour une durée requise |
| Authentification | Autorisation | Prouver qui l’on est contre déterminer ce que l’on peut faire |
| Chiffrement | Hachage | Réversible avec clé contre empreinte à sens unique |
| IDS | IPS | Détecte et alerte contre peut bloquer en ligne |
| Scan de vulnérabilités | Test d’intrusion | Automatisé et large contre exploitation encadrée par un testeur |
| Contrôle préventif | Contrôle détectif | Empêche contre repère après coup |

### 3.2 Pièges transversaux

- Proposer une solution technique (site chaud, outil de sécurité) avant d’avoir vérifié le besoin métier validé par le BIA.
- Confondre RTO et RPO, ou continuité et reprise.
- Croire qu’une certification du fournisseur remplace les contrôles du client.
- Faire agir l’auditeur à la place de la direction (restaurer, confiner, notifier, accepter).
- Oublier de signaler sans délai une exposition active ou une échéance légale dépassée.
- Se contenter d’un plan écrit sans preuve de test.

### 3.3 Étude de cas intégrée : Société de Transport Fluvial (STF)

**Contexte.** La STF gère la billetterie et la logistique de 12 ports fluviaux. Son ERP est hébergé chez un fournisseur cloud. La direction demande une assurance sur la résilience et la sécurité avant le renouvellement du contrat. Vous êtes auditeur interne.

**Faits relevés :**

1. Le BIA approuvé par la direction fixe pour l’ERP un RTO de 4 heures et un RPO de 1 heure.
2. L’ERP est sauvegardé une fois par jour ; le dernier test de restauration date de deux ans ; le site de secours est un site froid dont la mise en service demande environ 72 heures.
3. Le contrat garantit une disponibilité de 99,5 % par mois ; le mois dernier (30 jours), la disponibilité mesurée est de 98,9 % ; aucune pénalité n’a été réclamée.
4. Quatre comptes d’administration du cloud sont partagés par six personnes, sans authentification multifacteur.
5. Les journaux d’administration sont conservés dans la console du fournisseur et peuvent être effacés par les administrateurs.
6. Aucun exercice de crise n’a eu lieu depuis le dernier incident (un rançongiciel il y a un an).

**Questions :**

1. Quels écarts chiffrés apparaissent entre besoins et capacités ?
2. Calculez l’arrêt autorisé par le contrat et l’arrêt réel.
3. Quelle est la première action de l’auditeur ?
4. Classez les constats et recommandez.

**Corrigé détaillé :**

**Q1 – Écarts.** RPO : besoin de 1 heure contre sauvegarde quotidienne, soit jusqu’à 24 heures de données perdues (23 heures d’écart). RTO : besoin de 4 heures contre environ 72 heures avec le site froid (68 heures d’écart). Le test de restauration vieux de deux ans ne prouve pas que ces délais soient même atteignables.

**Q2 – Disponibilité.** Un mois de 30 jours compte 30 × 24 = 720 heures. Arrêt autorisé : 0,5 % × 720 = 3,6 heures. Arrêt réel : (100 − 98,9) % × 720 = 1,1 % × 720 = 7,92 heures. Dépassement : 7,92 − 3,6 = 4,32 heures. Le niveau de service contractuel n’est pas respecté et l’organisation n’exerce pas ses droits (pas de pénalité réclamée). Les pénalités ne compensent d’ailleurs pas l’impact métier.

**Q3 – Première action.** Aucune exposition active ni échéance légale dépassée n’est documentée : la bonne démarche est de confirmer avec le propriétaire du processus et la direction que le RTO de 4 heures et le RPO de 1 heure approuvés restent les besoins actuels, puis de présenter l’écart. Recommander une solution (par exemple site chaud) avant cette confirmation serait prématuré. En parallèle, l’auditeur signale dès maintenant le risque de comptes partagés sans MFA, qui relève d’un accès privilégié à l’ensemble de l’environnement.

**Q4 – Classement et recommandations.**

| Rang | Constat | Justification |
| --- | --- | --- |
| 1 | Écart RTO et RPO, restauration non testée, aucun exercice (1, 2, 6) | Une interruption ou un rançongiciel ferait perdre jusqu’à 24 h de données et 72 h de service, contre 1 h et 4 h tolérées |
| 2 | Comptes d’administration partagés sans MFA (4) | Perte d’imputabilité et risque de prise de contrôle total |
| 3 | Journaux effaçables (5) | Perte de la preuve en cas d’incident |
| 4 | Disponibilité contractuelle non respectée et pénalités non réclamées (3) | Écart de gestion du fournisseur, impact modéré comparé aux précédents |

Recommandations : (1) aligner les capacités sur le BIA ou faire réviser formellement les objectifs par la direction (réplication fréquente, site de reprise adapté, test de restauration semestriel) ; (2) comptes nominatifs, MFA et coffre-fort pour les accès privilégiés ; (3) journaux envoyés vers un système hors du contrôle des administrateurs ; (4) exercice de crise annuel et suivi des niveaux de service avec réclamation systématique des pénalités et clause de droit d’audit lors du renouvellement.

## 4. QCM de révision (Domaines 4 et 5)

### 4.1 QCM de 15 questions (une seule meilleure réponse)

Les questions Q1 à Q7 portent sur le Domaine 4, Q8 à Q15 sur le Domaine 5.

**Q1.** Quelle analyse détermine les objectifs RTO, RPO et les priorités de reprise ?

- A. Le plan de test informatique.
- B. L’analyse d’impact sur l’activité (BIA).
- C. La politique de sauvegarde.
- D. L’inventaire du matériel.

**Q2.** L’objectif de perte de données (RPO) est d’une heure, mais les sauvegardes sont quotidiennes. Quelle conclusion s’impose ?

- A. La situation est conforme.
- B. La situation est conforme si un test annuel est réalisé.
- C. Il suffit d’augmenter la bande passante.
- D. La situation n’est pas conforme : le RPO exige une réplication ou des sauvegardes bien plus fréquentes.

**Q3.** Quelle est la meilleure preuve de la capacité de reprise d’une organisation ?

- A. Un plan rédigé et approuvé.
- B. Un contrat de site de secours signé.
- C. Les résultats documentés d’un test de restauration ou de bascule.
- D. La déclaration du responsable informatique.

**Q4.** Quelle est la différence entre incident et problème ?

- A. L’incident vise à rétablir le service ; le problème vise à traiter la cause.
- B. L’incident traite la cause ; le problème rétablit le service.
- C. Il n’y en a pas.
- D. L’incident concerne uniquement la sécurité.

**Q5.** Comment traiter un changement d’urgence ?

- A. Sans aucune trace.
- B. Selon une procédure d’urgence, avec documentation et approbation a posteriori.
- C. Il est toujours interdit.
- D. Il est toujours réalisé sans test ni retour arrière.

**Q6.** Un système a un MTBF de 400 heures et un MTTR de 8 heures. Quelle est sa disponibilité ?

- A. 92,0 %.
- B. 95,0 %.
- C. Environ 98,04 %.
- D. 99,5 %.

**Q7.** Quelle solution convient à un objectif de reprise (RTO) très court ?

- A. Un site froid.
- B. Aucune solution n’existe.
- C. Une sauvegarde mensuelle.
- D. Un site chaud avec réplication.

**Q8.** Quel est le rôle du propriétaire d’un actif informationnel ?

- A. Décider de la classification et des droits d’accès, et répondre de la protection selon la valeur de l’actif.
- B. Administrer techniquement tous les systèmes.
- C. Auditer l’actif.
- D. Fournir l’hébergement.

**Q9.** Que signifie le principe du moindre privilège ?

- A. Donner tous les droits pour gagner du temps.
- B. Accorder des droits selon l’ancienneté.
- C. N’accorder que les droits nécessaires aux tâches, avec revue périodique.
- D. Donner les mêmes droits à tous.

**Q10.** Avec quelle clé un émetteur signe-t-il numériquement un document ?

- A. Sa clé publique.
- B. Sa clé privée.
- C. La clé publique du destinataire.
- D. La clé privée du destinataire.

**Q11.** En modèle IaaS, de quoi le client est-il en général responsable ?

- A. Du centre de données.
- B. De l’hyperviseur.
- C. De l’alimentation électrique du site.
- D. Du système d’exploitation, des correctifs, de la configuration, des identités et des données.

**Q12.** Quelle est la mesure la plus efficace contre les injections SQL ?

- A. Des requêtes paramétrées avec validation côté serveur.
- B. Le masquage des messages d’erreur seul.
- C. La limitation de longueur des champs seule.
- D. Un antivirus sur les postes.

**Q13.** L’auditeur découvre des données sensibles accessibles publiquement en production. Que fait-il ?

- A. Il attend le rapport final.
- B. Il corrige lui-même la configuration.
- C. Il escalade immédiatement à la direction et conserve la preuve.
- D. Il attend le prochain comité d’audit.

**Q14.** Que faut-il pour que des journaux soient une preuve fiable ?

- A. Les conserver sur chaque serveur sans protection.
- B. Les centraliser hors du contrôle des administrateurs, avec intégrité protégée et horloges synchronisées.
- C. Les imprimer chaque mois.
- D. Les supprimer après une semaine.

**Q15.** Quel indicateur reflète le mieux l’efficacité d’un programme de sensibilisation ?

- A. Le nombre de présentations.
- B. Le nombre de salariés convoqués.
- C. La durée des sessions.
- D. L’évolution des taux de clic et de signalement lors de simulations d’hameçonnage.

### 4.2 Grille de réponses (à consulter après avoir répondu)

| Question | Réponse | Question | Réponse | Question | Réponse |
| --- | --- | --- | --- | --- | --- |
| Q1 | B | Q6 | C | Q11 | D |
| Q2 | D | Q7 | D | Q12 | A |
| Q3 | C | Q8 | A | Q13 | C |
| Q4 | A | Q9 | C | Q14 | B |
| Q5 | B | Q10 | B | Q15 | D |

### 4.3 Corrigé justifié de chaque option

**Q1 – B.** Le BIA évalue les impacts dans le temps et fonde RTO, RPO et priorités. A, C et D en découlent ou n’y contribuent pas.

**Q2 – D.** Une sauvegarde quotidienne peut perdre jusqu’à 24 heures de données. A et B ignorent l’écart ; C ne change rien à la fréquence.

**Q3 – C.** Seul un test documenté prouve la capacité. A et B montrent l’intention ; D est une déclaration.

**Q4 – A.** L’incident se traite par le rétablissement, le problème par la cause. B l’inverse ; C et D sont faux.

**Q5 – B.** L’urgence reste encadrée. A et D suppriment le contrôle ; C est irréaliste.

**Q6 – C.** 400 ÷ (400 + 8) = 400 ÷ 408 ≈ 0,9804. Les autres valeurs ne correspondent pas à ce calcul.

**Q7 – D.** Un RTO court demande une capacité déjà prête. A et C sont trop lents ; B est faux.

**Q8 – A.** Le propriétaire décide ; l’informatique administre (B) ; l’auditeur contrôle (C) ; l’hébergeur fournit un service (D).

**Q9 – C.** Le moindre privilège limite l’exposition. A, B et D sont contraires au principe.

**Q10 – B.** On signe avec sa clé privée ; chacun vérifie avec la clé publique. A est inverse ; C et D concernent le chiffrement pour le destinataire.

**Q11 – D.** En IaaS, le fournisseur gère l’infrastructure physique et la virtualisation (A, B, C) ; le client gère la pile au-dessus.

**Q12 – A.** Les requêtes paramétrées séparent code et données. B et C ne corrigent pas la cause ; D est sans rapport.

**Q13 – C.** Une exposition active se signale sans attendre. A et D retardent ; B n’est pas le rôle de l’auditeur.

**Q14 – B.** Centralisation, protection et horodatage cohérent donnent la fiabilité. A, C et D la détruisent ou la limitent.

**Q15 – D.** Les résultats comportementaux mesurent l’effet. A, B et C mesurent l’activité.

## 5. Évaluation, livrable, organisation, suivi et sources

### 5.1 Évaluation de fin de module (sur 100)

Répondez par écrit et envoyez vos réponses dans la conversation ; le corrigé et la notation détaillée vous seront donnés après votre envoi. Durée conseillée : 90 minutes. Seuil pédagogique : 70/100 (seuil interne, distinct du seuil officiel ISACA).

**Partie A – 10 questions à choix multiples (40 points, 4 points chacune).** Choisissez 10 questions parmi Q1 à Q15 sans consulter la grille, avec au moins quatre questions par domaine. Pour des questions inédites, demandez : « évaluation Module 23, partie A inédite ».

**Partie B – Questions courtes (30 points, 3 × 10).**

1. Expliquez comment le BIA conduit au RTO, au RPO, au choix d’un site de secours et à la stratégie de sauvegarde (10 points).
2. Présentez cinq contrôles d’un accès privilégié sécurisé et la preuve d’audit de chacun (10 points).
3. Décrivez les phases de réponse à un incident de sécurité et les situations où l’auditeur doit escalader sans attendre (10 points).

**Partie C – Mini-cas (30 points).** Un centre de données présente un MTBF de 600 heures et un MTTR de 6 heures. L’objectif de perte de données (RPO) est de 30 minutes alors que les sauvegardes sont faites toutes les 4 heures. Un risque de panne majeure est évalué : valeur de l’actif 2 000 000, facteur d’exposition 25 %, fréquence annuelle 0,2. Une mesure coûtant 60 000 par an ramènerait la fréquence à 0,05. Travail demandé : calculez la disponibilité (4 points) ; commentez l’écart de RPO (4 points) ; calculez l’ALE avant et après la mesure et jugez sa rentabilité (10 points) ; rédigez deux recommandations structurées (critère, cause, effet, recommandation) (12 points).

### 5.2 Livrable professionnel : fiches de révision et journal des erreurs

Produisez : (a) deux fiches d’une page, une par domaine, avec concepts clés, règles de décision, pièges et formules ; (b) le journal des erreurs commencé au Module 22, mis à jour avec vos erreurs du QCM de ce module, classées par cause (notion ignorée, confusion, mot mal lu, raisonnement de gestionnaire, précipitation).

| Domaine | Nombre d’erreurs | Cause dominante | Notions à retravailler | Date de révision |
| --- | --- | --- | --- | --- |
| D1 | À compléter | À compléter | À compléter | À compléter |
| D2 | À compléter | À compléter | À compléter | À compléter |
| D3 | À compléter | À compléter | À compléter | À compléter |
| D4 | À compléter | À compléter | À compléter | À compléter |
| D5 | À compléter | À compléter | À compléter | À compléter |

### 5.3 Organisation de la semaine (10 heures)

| Bloc | Durée | Contenu |
| --- | --- | --- |
| Cours de révision | 3 h | Sections 2.1 à 2.3 |
| Référentiels et vocabulaire | 2 h | Glossaires des Modules 12 à 21 |
| Cas pratiques | 2 h | Étude de cas STF et Partie C |
| QCM et exercices | 2 h | QCM de 15 questions, puis évaluation 5.1 |
| Synthèse | 1 h | Fiches de révision et journal des erreurs |

### 5.4 Suivi de progression

| Élément | État |
| --- | --- |
| Compétences acquises | À établir après votre évaluation |
| Compétences à renforcer | À établir après votre évaluation |
| Score et analyse des erreurs | Aucune réponse reçue pour le moment |
| Livrable (fiches et journal) | Non réalisé |
| Statut du module | **Non validé** (en attente d’évaluation ou de confirmation explicite) |
| Module suivant | Module 24 – Examens blancs, analyse des erreurs, stratégie de temps et plan de révision final |

### 5.5 Bibliographie et sources officielles

- ISACA, *CISA Review Manual* (Domaines 4 et 5) et exigences de l’examen sur isaca.org.
- ISO 22301 et ISO/IEC 20000-1 ; ITIL 4 ; NIST SP 800-34.
- ISO/IEC 27001:2022 et 27002:2022 ; NIST CSF 2.0 ; NIST SP 800-53, 800-61 et 800-207.
- OWASP ; CIS Controls ; MITRE ATT&CK.

*Les références sont citées de mémoire, sans vérification en ligne pour ce module ; vérifiez les éditions en vigueur. Les poids des domaines (26 % chacun) proviennent de la description officielle de l’examen consultée précédemment.*
