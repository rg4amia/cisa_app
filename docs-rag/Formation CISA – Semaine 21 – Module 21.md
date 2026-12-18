# Formation CISA – Semaine 21 – Module 21

Dec 18, 2026 · @Ben Ali Cherif

## 1. Statut, fiche pédagogique et introduction

**Statut : module non validé.** Aucune évaluation n’a encore été soumise ; le module ne sera déclaré validé qu’après correction de vos réponses ou confirmation explicite de votre part. Le seuil de 70/100 est un seuil pédagogique interne ; ce n’est pas le seuil officiel de réussite de l’ISACA (note mise à l’échelle de 200 à 800, réussite à 450).

### 1.1 Fiche pédagogique

| Rubrique | Contenu |
| --- | --- |
| Formation | CISA – ISACA, audit des systèmes d’information, niveau intermédiaire |
| Unité | Unité 5 – Protection des actifs informationnels (Domaine 5, 26 % de l’examen) |
| Module | Module 21 – Journalisation, surveillance, détection, réponse aux incidents, sensibilisation et gestion des menaces |
| Semaine | 21 sur 24 (10 h : 3 h cours, 2 h référentiels et vocabulaire, 2 h cas pratiques, 2 h QCM, 1 h synthèse) |
| Prérequis | Modules 13 (incidents), 15 (continuité), 18 à 20 |
| Livrable | Politique de journalisation et plan de réponse aux incidents (modèle) |
| Évaluation | QCM de 15 questions + évaluation de fin de module sur 100 (seuil pédagogique 70/100) |

### 1.2 Objectifs d’apprentissage

À la fin du module, vous saurez :

1. Définir ce qu’il faut journaliser, où le centraliser et comment protéger les journaux.
2. Décrire le rôle d’un SIEM et d’un centre opérationnel de sécurité (SOC), et évaluer l’efficacité de la détection.
3. Expliquer les phases de la réponse aux incidents de sécurité et le rôle de l’auditeur.
4. Distinguer événement, incident, violation de données et crise, et les obligations de notification.
5. Évaluer un programme de sensibilisation et de formation.
6. Situer la gestion de la veille sur les menaces et les modèles d’attaque (par exemple MITRE ATT&CK).

### 1.3 Introduction : pourquoi ce sujet compte pour l’auditeur

Aucune prévention n’est parfaite : la valeur de la sécurité dépend aussi de la capacité à détecter vite et à réagir correctement. Les enquêtes sur les violations de données montrent souvent un délai de plusieurs semaines ou mois entre la compromission et sa découverte. Les journaux sont aussi la **preuve** de l’auditeur : un journal non fiable invalide les conclusions sur les accès, les changements et les incidents.

Ce module clot l’Unité 5. Il relie la journalisation (Modules 18 à 20), la gestion des incidents d’exploitation (Module 13) et la continuité (Module 15). À l’examen, restez fidèle à l’ordre logique : **préparer, détecter, contenir, éradiquer, rétablir, tirer les enseignements**, et à la distinction entre ce que fait la direction et ce que constate l’auditeur.

## 2. Cours théorique et référentiels

### 2.1 Journalisation : quoi, où, combien de temps

| Question | Bonne pratique | Point d’audit |
| --- | --- | --- |
| Que journaliser ? | Authentifications (réussies et échouées), actions privilégiées, modifications de droits, accès aux données sensibles, changements de configuration, événements des pare-feu et des applications | La politique définit les événements par criticité d’actif ; les systèmes critiques sont tous couverts |
| Où les stocker ? | Collecte centralisée, hors du contrôle de ceux qui sont surveillés | Les administrateurs ne peuvent pas modifier ou effacer les journaux |
| Comment les protéger ? | Contrôle d’accès, intégrité (empreintes, stockage en écriture unique), chiffrement du transport | Preuve d’intégrité, droits restreints |
| Synchronisation | Horloge commune (NTP) sur tous les systèmes | Écarts d’horloge qui rendent la corrélation impossible |
| Durée de conservation | Selon les besoins d’enquête, la réglementation et la politique de rétention | Durée documentée et appliquée ; arbitrage avec la protection des données personnelles |
| Revue | Alertes et revues périodiques par des personnes qualifiées | Preuves de revue, suivi des anomalies |

Un journal qui n’est jamais lu n’est qu’un coût de stockage : l’auditeur vérifie autant la **revue et le traitement** que la collecte.

### 2.2 SIEM, SOC et moyens de détection

- **SIEM (Security Information and Event Management)** : collecte, normalise, corrèle les journaux et génère des alertes selon des règles ou des analyses de comportement.
- **SOC (Security Operations Center)** : équipe, processus et outils qui surveillent et traitent les alertes, en interne ou externalisé (service géré, MSSP). En cas d’externalisation, la responsabilité finale reste à l’organisation : vérifier le contrat, les délais, les rapports et le droit d’audit.
- **IDS / IPS, EDR** (voir Module 19), **analyse du comportement des utilisateurs et des entités (UEBA)**, **leurres (honeypots)**, **intégrité des fichiers**.
- **Qualité de la détection** : trop de faux positifs fatiguent l’équipe, trop peu de règles laissent passer des attaques. L’auditeur examine le réglage (tuning), les cas d’usage couverts, les tests de détection (exercices d’attaque simulée).

**Indicateurs usuels :** délai moyen de détection (MTTD), délai moyen de réponse ou de confinement (MTTR dans ce contexte), taux de faux positifs, part des systèmes critiques couverts, nombre d’incidents par type.

### 2.3 Réponse aux incidents de sécurité

Définitions : un **événement** est une occurrence observable ; un **incident** est un événement qui compromet ou menace la confidentialité, l’intégrité ou la disponibilité ; une **violation de données** est un incident impliquant un accès ou une divulgation non autorisés de données ; une **crise** appelle une gouvernance exceptionnelle (Module 15).

| Phase (cycle inspiré de NIST SP 800-61) | Contenu | Point d’audit |
| --- | --- | --- |
| 1. Préparation | Politique, équipe, rôles, outils, contacts, exercices | Plan approuvé, testé, à jour ; équipe formée |
| 2. Détection et analyse | Qualification, classification de gravité, portée | Critères de gravité, délais de qualification |
| 3. Confinement | Isoler pour limiter l’impact (coupure réseau, désactivation de comptes) | Décisions tracées, arbitrage entre preuve et continuité |
| 4. Éradication | Supprimer la cause (logiciel malveillant, faille, comptes piratés) | Vérification de l’éradication complète |
| 5. Rétablissement | Restaurer les services depuis des sauvegardes saines, surveiller | Restauration validée, surveillance renforcée |
| 6. Activités post-incident | Retour d’expérience, mise à jour des mesures | Comptes rendus, actions suivies jusqu’à clôture |

**Points d’attention pour l’examen :**

- La **première action** face à un incident est de l’identifier et de l’évaluer selon le plan, puis de le confiner ; l’auditeur n’intervient pas dans le traitement, il évalue le plan et son application a posteriori (sauf mission de conseil convenue).
- **Preuves numériques (investigation)** : préserver l’état, travailler sur des copies, calculer des empreintes (hachage), tenir une **chaîne de conservation** (qui a eu la preuve, quand), respecter l’ordre de volatilité (mémoire avant disque). Une preuve mal conservée peut être irrecevable.
- **Communication** : porte-parole désigné, information de la direction, des autorités et des personnes concernées selon la loi (le RGPD, par exemple, prévoit une notification à l’autorité dans un délai de 72 heures après la prise de connaissance d’une violation de données personnelles ; la loi ivoirienne et le secteur d’activité peuvent imposer d’autres règles).
- **Rançongiciels** : sauvegardes hors ligne testées, décision de paiement relevant de la direction avec avis juridique ; aucune assurance de récupération.

### 2.4 Sensibilisation et formation

Les personnes sont une cible et une défense. Un programme efficace est continu, adapté aux rôles (administrateurs, finance, direction), mesuré et lié à la politique de sécurité. Mesures : taux de participation, résultats de simulations d’hameçonnage (taux de clic, taux de signalement), nombre d’incidents liés à l’erreur humaine, évolution dans le temps. L’auditeur vérifie que les nouveaux arrivants sont formés dans un délai défini et que les signalements sont encouragés, non sanctionnés.

**Ingénierie sociale** : hameçonnage (phishing), hameçonnage ciblé (spear phishing), fraude au président, appel frauduleux (vishing), message frauduleux (smishing), usurpation d’identité. Contrôles : formation, vérification par un second canal pour les virements et changements de coordonnées, filtrage de la messagerie, authentification multifacteur.

### 2.5 Gestion des menaces

- **Veille sur les menaces (threat intelligence)** : informations sur les acteurs, techniques et indicateurs de compromission ; utile si elle est pertinente pour le secteur et traduite en actions (règles de détection, priorités de correctifs).
- **MITRE ATT&CK** : base de connaissances des tactiques et techniques d’attaque, utile pour cartographier la couverture de détection. **Cyber Kill Chain** : modèle en étapes (reconnaissance, armement, livraison, exploitation, installation, commande et contrôle, actions sur objectifs).
- **Types de menaces** : rançongiciel, menace persistante avancée (APT), menace interne (malveillante ou accidentelle), déni de service distribué (DDoS), compromission de la chaîne d’approvisionnement, exploitation de vulnérabilités connues.
- **Chasse aux menaces (threat hunting)** : recherche proactive de signes de compromission non détectés par les alertes.
- **Exercices** : tests sur table, simulation d’attaque (red team), exercices croisés (purple team).

### 2.6 Démarche d’audit

| Étape | Action de l’auditeur | Preuve type |
| --- | --- | --- |
| 1. Comprendre | Actifs critiques, sources de journaux, organisation du SOC et de la réponse | Cartographie, organigramme |
| 2. Évaluer la conception | La politique de journalisation couvre-t-elle les risques ? Le plan de réponse est-il complet ? | Politique, plan, matrice des rôles |
| 3. Tester la collecte | Choisir des systèmes critiques et vérifier que leurs journaux arrivent dans le SIEM | Capture de la console, requêtes |
| 4. Tester la détection | Rejouer des événements autorisés et vérifier l’alerte et le délai de traitement | Résultats des tests, tickets |
| 5. Examiner des incidents passés | Échantillon d’incidents : qualification, délais, confinement, retour d’expérience | Dossiers d’incident |
| 6. Conclure | Écarts, risque, recommandation | Constats structurés |

### 2.7 Référentiels applicables

| Référentiel | Apport | Applicabilité |
| --- | --- | --- |
| NIST SP 800-61 | Guide de gestion des incidents | Volontaire |
| NIST SP 800-92 | Gestion des journaux | Volontaire |
| ISO/IEC 27035 | Gestion des incidents de sécurité | Volontaire |
| ISO/IEC 27001:2022 et 27002:2022 | Mesures de journalisation, surveillance, gestion des incidents, sensibilisation | Certifiable |
| NIST CSF 2.0 | Fonctions Détecter, Répondre, Rétablir | Cadre volontaire |
| MITRE ATT&CK | Cartographie des techniques d’attaque | Volontaire |
| COBIT 2019 (DSS02, DSS05) | Gestion des incidents et services de sécurité | Gouvernance TI |
| RGPD, loi ivoirienne n° 2013-450 | Notification des violations, protection des données de journaux | Obligatoire selon la juridiction |

*Numéros et éditions cités de mémoire : vérifiez les versions en vigueur avant tout usage professionnel.*

## 3. Exemples, étude de cas et travaux pratiques

### 3.1 Exemples professionnels réalistes

**Exemple A – Journaux locaux.** Sur un serveur de bases de données, les journaux ne sont conservés que localement et l’administrateur peut les effacer. Après une modification suspecte de données, il est impossible de démontrer qui a agi. Contrôle manquant : centralisation hors du contrôle des administrateurs et protection de l’intégrité.

**Exemple B – Alerte ignorée.** Le SIEM génère une alerte sur 300 échecs de connexion suivis d’une réussite pour un compte d’administrateur. L’alerte reste sans réponse pendant trois jours car aucune procédure de traitement n’existe pour le week-end. Contrôle manquant : couverture horaire du traitement des alertes, échelle de gravité et délais de qualification.

**Exemple C – Fraude au président.** Un comptable reçoit un courriel urgent, apparemment du directeur général, demandant un virement confidentiel. Il l’exécute. Contrôles manquants : vérification par un second canal, double validation des virements exceptionnels, sensibilisation ciblée de la fonction finance.

### 3.2 Étude de cas : Banque Ivoire Digitale (BID)

**Contexte.** BID est une banque en ligne de 500 salariés. Après un incident de rançongiciel l’année dernière, la direction demande une évaluation de ses capacités de détection et de réponse. Vous êtes auditeur interne.

**Faits relevés :**

1. Le SIEM reçoit les journaux de 140 des 220 serveurs classés critiques.
2. Les journaux locaux des serveurs peuvent être effacés par les administrateurs ; la durée de conservation réelle est de 30 jours, la politique prévoit 12 mois.
3. Le SOC reçoit 12 000 alertes par mois, dont 9 600 sont des faux positifs ; le délai moyen de détection des incidents est de 21 jours.
4. Lors du rançongiciel, la décision de confinement a pris 9 heures ; il n’y a pas eu de retour d’expérience ; le plan de réponse n’a pas été testé depuis trois ans.
5. Les simulations d’hameçonnage montrent 28 % de clics (cible : moins de 10 %) et 5 % de signalements ; 58 % des salariés ont suivi la formation annuelle.
6. Une violation de données personnelles a été découverte lundi à 08 h 00. Le délégué à la protection des données n’a été informé que jeudi à 14 h 00 et, à la date de l’audit, l’autorité n’a pas encore été notifiée. La réglementation applicable impose une notification sous 72 heures.

**Questions :**

1. Quelle est la première action de l’auditeur ?
2. Calculez les indicateurs utiles.
3. Classez les constats par priorité de risque.
4. Quelles recommandations formuler ?

**Corrigé détaillé :**

**Q1 – Première action.** Le point 6 comporte une échéance légale dépassée : de lundi 08 h 00 à jeudi 14 h 00, il s’est écoulé 3 jours et 6 heures, soit 78 heures, ce qui dépasse déjà 72 heures. L’auditeur **escalade immédiatement** à la direction, au délégué à la protection des données et au service juridique pour qu’ils décident de la notification. Il ne notifie pas lui-même l’autorité (c’est la responsabilité de l’organisation), mais il conserve les faits datés et documente l’escalade.

**Q2 – Indicateurs.**

| Indicateur | Calcul | Résultat |
| --- | --- | --- |
| Couverture des journaux des serveurs critiques | 140 ÷ 220 | 63,6 % (80 serveurs non couverts) |
| Taux de faux positifs | 9 600 ÷ 12 000 | 80 % (2 400 alertes utiles ou à qualifier) |
| Délai entre découverte et information du délégué | lundi 08 h à jeudi 14 h | 78 heures |
| Formation suivie | 58 % | 42 % non formés |

**Q3 – Classement.**

| Rang | Constat | Justification |
| --- | --- | --- |
| 1 | Notification de violation en retard (6) | Échéance légale dépassée, sanctions et atteinte aux personnes |
| 2 | Journaux effaçables et conservation de 30 jours au lieu de 12 mois (2) | Perte de la preuve et de l’imputabilité, non-respect de la politique |
| 3 | 36,4 % des serveurs critiques hors du SIEM (1) | Angle mort de la détection |
| 4 | Plan non testé, confinement lent, pas de retour d’expérience (4) | Capacité de réponse non éprouvée et absence d’apprentissage |
| 5 | Délai de détection de 21 jours et 80 % de faux positifs (3) | Détection tardive, saturation du SOC |
| 6 | Résultats de sensibilisation insuffisants (5) | Risque humain élevé, à traiter par programme ciblé |

**Q4 – Recommandations.**

- *Immédiat (direction, DPO, juridique)* : évaluer et réaliser la notification, documenter les causes du retard et la chaîne d’information.
- *Court terme* : envoyer tous les journaux critiques vers le SIEM en lecture seule pour les administrateurs, aligner la conservation sur la politique, étendre la collecte aux 80 serveurs manquants selon la criticité.
- *Moyen terme* : régler les règles de détection (réduire les faux positifs) et mesurer le délai de détection ; tester le plan de réponse chaque année (exercice sur table puis technique) ; imposer un retour d’expérience après chaque incident significatif ; formation ciblée pour les fonctions à risque et indicateurs suivis par la direction.

### 3.3 Travaux pratiques (en laboratoire, sur votre propre machine ou une machine de test)

**TP1 – Lire des journaux d’authentification (Linux).** Sur une machine virtuelle personnelle :

1. Consultez les journaux du service d’accès distant : `journalctl -u ssh --since "1 hour ago"` (ou le fichier `/var/log/auth.log` selon la distribution).
2. Comptez les tentatives échouées par adresse : `grep "Failed password" /var/log/auth.log | awk '{print $(NF-3)}' | sort | uniq -c | sort -rn | head`.
3. Notez : période analysée, nombre total, adresses les plus fréquentes, hypothèse (test personnel, bruit d’Internet), action de détection que vous proposeriez (seuil d’alerte).

**TP2 – Exercice sur table (rançongiciel).** Avec un binôme, jouez ce scénario : à 08 h, un serveur de fichiers affiche des fichiers chiffrés. Répondez par écrit : qui décide ? quels systèmes isoler ? quelles preuves préserver ? quand prévenir la direction, le délégué à la protection des données, les assureurs ? quelles sauvegardes utiliser ? Notez les décisions et les points flous du plan.

**TP3 – Calcul d’indicateurs.** Créez dans un tableur une feuille de 30 incidents fictifs (date de début, date de détection, date de confinement, gravité). Calculez le délai moyen de détection et de confinement par gravité, puis rédigez un constat si le délai des incidents critiques dépasse l’objectif de 24 heures.

## 4. Vocabulaire, synthèse et QCM

### 4.1 Vocabulaire bilingue

| Français | Anglais (CISA) |
| --- | --- |
| Gestion des informations et des événements de sécurité | Security Information and Event Management (SIEM) |
| Centre opérationnel de sécurité | Security Operations Center (SOC) |
| Événement / incident de sécurité | Security event / incident |
| Violation de données | Data breach |
| Délai moyen de détection | Mean Time To Detect (MTTD) |
| Délai moyen de réponse | Mean Time To Respond (MTTR) |
| Faux positif / faux négatif | False positive / false negative |
| Réglage des règles de détection | Tuning |
| Confinement | Containment |
| Éradication | Eradication |
| Retour d’expérience | Lessons learned / post-incident review |
| Chaîne de conservation des preuves | Chain of custody |
| Investigation numérique | Digital forensics |
| Veille sur les menaces | Threat intelligence |
| Chasse aux menaces | Threat hunting |
| Indicateur de compromission | Indicator of Compromise (IoC) |
| Hameçonnage | Phishing |
| Ingénierie sociale | Social engineering |
| Rançongiciel | Ransomware |
| Menace persistante avancée | Advanced Persistent Threat (APT) |
| Équipe rouge / bleue / violette | Red / blue / purple team |

### 4.2 À retenir pour l’examen

- Les journaux ne sont une preuve que s’ils sont centralisés, protégés, horodatés de façon cohérente et revus.
- Ordre de la réponse : préparer, détecter et analyser, confiner, éradiquer, rétablir, tirer les enseignements.
- L’auditeur ne dirige pas la réponse : il évalue la conception, l’application et le retour d’expérience.
- Une exposition active ou une échéance légale dépassée se signalent sans attendre le rapport final.
- Pour les preuves : copie, empreinte, chaîne de conservation, ordre de volatilité.
- Trop de faux positifs dégradent la détection : régler et prioriser.
- La sensibilisation se mesure par des résultats (clics, signalements), pas seulement par la participation.
- Externaliser le SOC ne transfère pas la responsabilité finale.

### 4.3 Pièges fréquents

- Restaurer ou éradiquer avant d’avoir analysé et préservé les preuves.
- Confondre événement, incident et violation de données.
- Préférer un nouvel outil à une procédure testée et connue.
- Penser que la détection dépend uniquement de la technologie, sans effectif ni processus.
- Faire intervenir l’auditeur dans la décision opérationnelle (confinement, paiement, notification).

### 4.4 QCM de 15 questions (une seule meilleure réponse)

**Q1.** Quel moyen garantit le mieux que les journaux serviront de preuve fiable ?

- A. Un volume de journaux le plus grand possible.
- B. Une centralisation hors du contrôle des administrateurs et une protection de leur intégrité.
- C. Une mise en forme en couleurs.
- D. Une rédaction en anglais.

**Q2.** Une alerte de sécurité vient d’être détectée. Quelle est la première action appropriée de l’équipe de réponse ?

- A. Restaurer immédiatement toutes les sauvegardes.
- B. Informer les médias.
- C. Éradiquer sans analyse préalable.
- D. Qualifier et classer l’incident selon le plan, puis le confiner.

**Q3.** Quel est le rôle approprié de l’auditeur interne pendant un incident en cours ?

- A. Diriger les opérations de confinement.
- B. Décider du paiement d’une rançon.
- C. Ne pas diriger la réponse ; évaluer ensuite le plan, son application et le retour d’expérience.
- D. Effacer les journaux pour simplifier l’analyse.

**Q4.** Comment traiter un disque suspect dans le cadre d’une investigation ?

- A. Travailler sur une copie, calculer des empreintes et tenir une chaîne de conservation.
- B. Éteindre et redémarrer la machine plusieurs fois.
- C. Nettoyer les fichiers suspects avant analyse.
- D. Partager le disque librement entre équipes.

**Q5.** Quelle est la fonction principale d’un SIEM ?

- A. Remplacer le pare-feu.
- B. Collecter, normaliser et corréler les journaux de plusieurs sources pour générer des alertes.
- C. Chiffrer les données des postes.
- D. Sauvegarder les bases de données.

**Q6.** Le SOC reçoit 80 % de faux positifs. Quelle recommandation est la meilleure ?

- A. Désactiver toutes les alertes.
- B. Ajouter du personnel sans modifier les règles.
- C. Régler les règles de détection, prioriser selon la criticité et mesurer l’effet.
- D. Ignorer le problème.

**Q7.** Quel indicateur mesure le mieux l’efficacité d’un programme de sensibilisation ?

- A. Le nombre de diapositives.
- B. La durée de la formation.
- C. Le nombre de courriels envoyés aux salariés.
- D. L’évolution dans le temps du taux de clic et du taux de signalement lors de simulations d’hameçonnage.

**Q8.** Une organisation externalise son SOC. Que doit retenir l’auditeur ?

- A. La responsabilité finale reste à l’organisation ; il faut vérifier le contrat, les délais, les rapports et le droit d’audit.
- B. La responsabilité est entièrement transférée au prestataire.
- C. Aucune revue n’est nécessaire.
- D. L’audit du prestataire est toujours impossible.

**Q9.** Quelle est la conséquence principale d’horloges non synchronisées entre les systèmes ?

- A. Aucune conséquence.
- B. Un chiffrement plus faible.
- C. La corrélation des événements et la chronologie de l’enquête deviennent peu fiables.
- D. Une augmentation de la bande passante.

**Q10.** Quelle activité est essentielle après la clôture d’un incident significatif ?

- A. Oublier l’incident rapidement.
- B. Un retour d’expérience dont les actions sont suivies jusqu’à clôture.
- C. Changer le nom des systèmes concernés.
- D. Supprimer les preuves pour libérer de l’espace.

**Q11.** Quel contrôle est le plus efficace contre la fraude au président ?

- A. Un antivirus.
- B. Un pare-feu plus performant.
- C. Le chiffrement des disques.
- D. La vérification par un second canal et la double validation des virements exceptionnels.

**Q12.** L’auditeur apprend qu’une violation de données personnelles n’a pas été notifiée dans le délai légal. Que fait-il ?

- A. Il escalade immédiatement à la direction, au délégué à la protection des données et au service juridique.
- B. Il attend le rapport final.
- C. Il notifie lui-même l’autorité.
- D. Il supprime ce constat du dossier.

**Q13.** À quoi sert MITRE ATT&CK pour l’organisation ?

- A. À calculer des scores CVSS.
- B. À chiffrer les données.
- C. À cartographier les techniques d’attaque et évaluer la couverture de détection.
- D. À gérer les congés du personnel.

**Q14.** Comment définir la durée de conservation des journaux ?

- A. La plus longue possible, sans limite.
- B. Selon les besoins d’enquête, la réglementation et la protection des données personnelles, de façon documentée.
- C. 24 heures pour tous les systèmes.
- D. Aucune règle n’est nécessaire.

**Q15.** Le plan de réponse aux incidents n’a jamais été testé. Quelle recommandation est la meilleure ?

- A. Le rallonger.
- B. Attendre un incident réel pour le vérifier.
- C. L’archiver dans un coffre.
- D. Organiser des exercices réguliers (sur table puis techniques) et mettre le plan à jour selon les enseignements.

### 4.5 Grille de réponses (à consulter après avoir répondu)

| Question | Réponse | Question | Réponse | Question | Réponse |
| --- | --- | --- | --- | --- | --- |
| Q1 | B | Q6 | C | Q11 | D |
| Q2 | D | Q7 | D | Q12 | A |
| Q3 | C | Q8 | A | Q13 | C |
| Q4 | A | Q9 | C | Q14 | B |
| Q5 | B | Q10 | B | Q15 | D |

### 4.6 Corrigé justifié de chaque option

**Q1 – B.** La fiabilité dépend de la protection et de l’indépendance, non du volume (A) ni de la forme (C, D).

**Q2 – D.** A, B et C sont prématurés : on qualifie d’abord, on confine ensuite, on éradique et on rétablit après analyse.

**Q3 – C.** A et B sont des décisions de la direction ; un auditeur qui les prend perd son indépendance. D détruit la preuve.

**Q4 – A.** La copie et l’empreinte préservent la valeur probante. B, C et D altèrent ou exposent la preuve.

**Q5 – B.** Le SIEM ne remplace ni le pare-feu (A), ni le chiffrement (C), ni la sauvegarde (D).

**Q6 – C.** Le réglage traite la cause. A supprime la détection ; B augmente le coût sans résoudre ; D laisse le problème.

**Q7 – D.** Les résultats comportementaux mesurent l’effet. A, B et C mesurent l’activité, pas l’efficacité.

**Q8 – A.** L’organisation reste responsable de la protection de ses données ; B, C et D sont faux ou contraires aux bonnes pratiques.

**Q9 – C.** Sans horodatage cohérent, la chronologie est discutable. A, B et D sont sans rapport.

**Q10 – B.** L’amélioration continue est l’objectif de la phase post-incident. A, C et D la contredisent.

**Q11 – D.** La fraude exploite la confiance humaine : un second canal et la double validation réduisent le risque. A, B et C ne traitent pas la méthode.

**Q12 – A.** Une échéance légale dépassée demande une escalade immédiate. B retarde ; C usurpe la responsabilité de l’organisation ; D est contraire à l’éthique.

**Q13 – C.** ATT&CK décrit les techniques adverses : on s’en sert pour mesurer ce que la détection couvre. A, B et D sont sans rapport.

**Q14 – B.** La durée est un arbitrage documenté. A mène à une conservation excessive de données personnelles ; C est insuffisant ; D est une absence de gouvernance.

**Q15 – D.** Un plan non testé est une hypothèse. A, B et C ne le valident pas.

## 5. Évaluation, livrable, suivi, bilan de l’Unité 5 et sources

### 5.1 Évaluation de fin de module (sur 100)

Répondez par écrit et envoyez vos réponses dans la conversation ; le corrigé et la notation détaillée vous seront donnés après votre envoi. Durée conseillée : 90 minutes. Seuil pédagogique : 70/100 (seuil interne, distinct du seuil officiel ISACA).

**Partie A – 10 questions à choix multiples (40 points, 4 points chacune).** Choisissez 10 questions parmi Q1 à Q15 sans consulter la grille et indiquez vos réponses. Pour des questions inédites, demandez : « évaluation Module 21, partie A inédite ».

**Partie B – Questions courtes (30 points, 3 × 10).**

1. Présentez les six phases d’une réponse à incident et le point de contrôle de l’auditeur pour chacune (10 points).
2. Citez cinq événements qu’une politique de journalisation doit couvrir et trois mesures de protection des journaux (10 points).
3. Proposez quatre indicateurs de performance d’un SOC et expliquez comment les interpréter sans se laisser tromper (10 points).

**Partie C – Mini-cas (30 points).** La Clinique Horizon (350 salariés) présente : (1) 80 serveurs critiques dont 60 envoient leurs journaux au SIEM ; (2) 5 000 alertes par mois dont 3 500 faux positifs ; (3) une violation de données découverte mardi à 09 h 00, transmise au délégué à la protection des données vendredi à 09 h 00 ; (4) aucun exercice de réponse aux incidents depuis deux ans. Travail demandé : calculez la couverture, le taux de faux positifs et le délai d’information du délégué (6 points) ; indiquez votre première action et sa justification (6 points) ; classez les constats par risque (8 points) ; rédigez deux recommandations structurées (critère, cause, effet, recommandation) (10 points).

### 5.2 Livrable professionnel : politique de journalisation et plan de réponse

Produisez un document de trois à quatre pages comprenant : (a) une politique de journalisation d’une page (périmètre, événements, centralisation, protection, conservation, revue, responsabilités) ; (b) un plan de réponse aux incidents selon le modèle suivant.

| Phase | Objectif | Responsable | Action clé | Délai cible | Preuve |
| --- | --- | --- | --- | --- | --- |
| Préparation | Être prêt | Responsable de la sécurité | Plan, annuaire de crise, exercices | Annuel | Plan approuvé, comptes rendus d’exercice |
| Détection et analyse | Qualifier | SOC | Classer la gravité | Selon gravité | Ticket, classification |
| Confinement | Limiter l’impact | Équipe de réponse | Isoler, désactiver | Selon gravité | Journal des décisions |
| Éradication | Supprimer la cause | Exploitation, sécurité | Nettoyer, corriger | À définir | Rapport technique |
| Rétablissement | Reprendre le service | Exploitation | Restaurer, surveiller | Selon RTO | Test de reprise |
| Post-incident | Apprendre | Direction | Retour d’expérience | Sous 30 jours | Actions suivies |

### 5.3 Organisation de la semaine (10 heures)

| Bloc | Durée | Contenu |
| --- | --- | --- |
| Cours | 3 h | Sections 2.1 à 2.6 |
| Référentiels et vocabulaire | 2 h | Section 2.7 et tableau 4.1 |
| Cas pratiques | 2 h | Étude de cas BID, TP1 à TP3 |
| QCM et exercices | 2 h | QCM de 15 questions, puis évaluation 5.1 |
| Synthèse | 1 h | Sections 4.2 et 4.3, livrable 5.2 |

### 5.4 Suivi de progression

| Élément | État |
| --- | --- |
| Compétences acquises | À établir après votre évaluation |
| Compétences à renforcer | À établir après votre évaluation |
| Score et analyse des erreurs | Aucune réponse reçue pour le moment |
| Livrable (politique et plan) | Non réalisé |
| Notions à réviser | Chronologie de la réponse, preuves numériques, notification des violations |
| Statut du module | **Non validé** (en attente d’évaluation ou de confirmation explicite) |
| Module suivant | Module 22 – Révision structurée des Domaines 1, 2 et 3 |

### 5.5 Bilan de l’Unité 5 (Modules 17 à 21)

| Module | Thème | Statut |
| --- | --- | --- |
| 17 | Gouvernance de la sécurité, classification, cycle de vie des actifs | Non validé |
| 18 | IAM, authentification, privilèges, SoD | Non validé |
| 19 | Sécurité physique, réseau, systèmes, cloud, chiffrement | Non validé |
| 20 | Sécurité applicative, bases de données, API, vulnérabilités | Non validé |
| 21 | Journalisation, détection, réponse aux incidents, menaces | Non validé |

Fil conducteur de l’unité : classer les actifs (M17), contrôler qui y accède (M18), protéger les couches techniques (M19 et M20), puis détecter et répondre (M21). Les cinq statuts passeront à « validé » module par module, après vos évaluations.

### 5.6 Bibliographie et sources officielles

- ISACA, *CISA Review Manual* (Domaine 5) et exigences de l’examen sur isaca.org.
- NIST SP 800-61 (gestion des incidents) et SP 800-92 (gestion des journaux).
- ISO/IEC 27035 ; ISO/IEC 27001:2022 et 27002:2022.
- MITRE ATT&CK (attack.mitre.org).
- Textes sur la protection des données applicables : RGPD, loi ivoirienne n° 2013-450.

*Les références sont citées de mémoire, sans vérification en ligne pour ce module ; vérifiez les éditions en vigueur et les délais légaux. Le poids du Domaine 5 (26 %) provient de la description officielle de l’examen consultée précédemment.*
