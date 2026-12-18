# Formation CISA – Semaine 17 – Module 17

Dec 18, 2026 · @Ben Ali Cherif

## 1. Statut, fiche pédagogique et introduction

La semaine 17 ouvre l’Unité 5 (domaine 5, Protection of Information Assets, 26 %) avec la gouvernance de la sécurité, la classification de l’information, la propriété et le cycle de vie des actifs. Intitulé issu de votre plan. Statut : Modules 1 à 16 non validés (évaluations en attente).

| Rubrique | Contenu |
| --- | --- |
| Module | Module 17 – Gouvernance de la sécurité, classification, propriété et cycle de vie des actifs |
| Domaine CISA | Domaine 5 – Protection of Information Assets (26 %) |
| Durée | 10 heures (semaine 17) |
| Prérequis | Modules 6 et 7 (gouvernance, risques, politiques) |
| Niveau | Intermédiaire |

**Objectifs mesurables.** À la fin du module, vous serez capable de :

1. Expliquer les objectifs de sécurité (confidentialité, intégrité, disponibilité) et les notions complémentaires (authenticité, non-répudiation, imputabilité).
2. Décrire l’organisation de la sécurité : rôles du conseil, de la direction, du RSSI, des propriétaires, des dépositaires et des utilisateurs.
3. Décrire un système de management de la sécurité de l’information (SMSI) selon ISO/IEC 27001.
4. Construire un schéma de classification à 4 niveaux et les règles de protection associées.
5. Distinguer propriétaire, dépositaire et utilisateur d’une information, et leurs responsabilités.
6. Auditer le cycle de vie d’un actif, de la création à la destruction.

**Compétences visées.** Évaluation d’un dispositif de gouvernance de la sécurité ; lecture d’une politique de classification ; contrôle d’un inventaire des actifs informationnels.

### Pourquoi ce sujet est important pour un auditeur

Le domaine 5 pèse 26 % de l’examen. Il commence par une question simple : sait-on quels actifs informationnels on possède, qui en est responsable et quel niveau de protection ils exigent ? Sans inventaire ni classification, les contrôles techniques sont mal dimensionnés : trop faibles sur les données sensibles, trop coûteux sur les données publiques. À l’examen, retenez que la classification est décidée par le propriétaire de l’information (le métier), pas par la DSI, et que la responsabilité ultime de la sécurité revient à la direction.

## 2. Cours théorique et référentiels

La sécurité de l’information se gouverne comme un risque métier : la direction fixe les règles, les propriétaires classent leurs informations, et les contrôles sont proportionnés à cette classification tout au long du cycle de vie.

### Chapitre 1 – Les objectifs de sécurité

| Objectif | Anglais | Définition | Menace typique |
| --- | --- | --- | --- |
| Confidentialité | Confidentiality | Seules les personnes autorisées accèdent à l’information | Fuite, vol de données |
| Intégrité | Integrity | L’information est exacte, complète et non modifiée sans autorisation | Fraude, altération |
| Disponibilité | Availability | L’information est accessible quand on en a besoin | Panne, rançongiciel, déni de service |
| Authenticité | Authenticity | L’origine de l’information ou l’identité d’un acteur est vérifiée | Usurpation d’identité |
| Non-répudiation | Non-repudiation | Un acteur ne peut nier une action qu’il a faite | Contestation d’un ordre de paiement |
| Imputabilité | Accountability | Chaque action est attribuable à une personne identifiée | Comptes partagés |

La triade confidentialité-intégrité-disponibilité (CIA en anglais, DIC en français) est la base. Selon l’actif, un objectif domine : la disponibilité pour un système de régulation du trafic, l’intégrité pour la comptabilité, la confidentialité pour les dossiers médicaux.

### Chapitre 2 – La gouvernance de la sécurité

| Acteur | Rôle |
| --- | --- |
| Conseil d’administration | Responsabilité ultime ; fixe l’appétence au risque ; supervise |
| Direction générale | Approuve la stratégie et la politique de sécurité, alloue les ressources |
| Comité de sécurité (ou des risques) | Coordonne, arbitre, suit les indicateurs ; réunit métiers, DSI, juridique, RH, RSSI |
| RSSI (CISO) | Conçoit le programme de sécurité, conseille, surveille, rend compte ; idéalement indépendant des équipes d’exploitation |
| Propriétaire de l’information (data / information owner) | Responsable métier ; classe l’information, définit les accès autorisés, accepte les risques résiduels |
| Dépositaire (custodian) | Souvent la DSI ; applique les contrôles décidés par le propriétaire (sauvegardes, droits, chiffrement) |
| Utilisateur | Respecte les règles, signale les incidents |
| Délégué à la protection des données (DPO) | Veille à la conformité du traitement des données personnelles, lorsque la loi l’exige |
| Audit interne | Évalue de façon indépendante l’efficacité du dispositif |

**Stratégie et programme de sécurité.** Alignés sur la stratégie de l’organisation et sur son appétence au risque ; feuille de route pluriannuelle ; budget ; indicateurs (pourcentage d’actifs classés, couverture des correctifs, taux de sensibilisation, délai de traitement des incidents).

**Politique de sécurité.** Approuvée par la direction, déclinée en politiques thématiques (accès, classification, chiffrement, poste de travail, télétravail, fournisseurs), normes et procédures (Module 7).

### Chapitre 3 – Le système de management de la sécurité de l’information (SMSI)

**Définition – SMSI (ISMS, information security management system).** Ensemble de politiques, processus, responsabilités et ressources qui permet d’établir, mettre en œuvre, maintenir et améliorer en continu la sécurité de l’information. ISO/IEC 27001 en fixe les exigences, certifiables.

**Structure d’ISO/IEC 27001:2022 :** clauses 4 à 10 obligatoires (contexte, leadership, planification dont appréciation et traitement des risques, support, fonctionnement, évaluation des performances dont audit interne et revue de direction, amélioration) ; Annexe A de 93 mesures réparties en 4 thèmes (organisationnelles, liées aux personnes, physiques, technologiques). La **déclaration d’applicabilité (SoA, statement of applicability)** indique les mesures retenues ou exclues et pourquoi.

**Cycle PDCA (Planifier, Déployer, Contrôler, Agir).** Logique d’amélioration continue des systèmes de management.

**Certification.** Une certification ISO 27001 atteste que le SMSI respecte la norme sur un périmètre donné ; elle ne garantit pas l’absence de failles. L’auditeur vérifie toujours le périmètre et la déclaration d’applicabilité.

### Chapitre 4 – Inventaire et propriété des actifs

**Actif informationnel (information asset).** Information ou ressource qui la traite, ayant de la valeur pour l’organisation : bases de données, documents, applications, matériels, services cloud, mais aussi connaissances des personnes.

**Inventaire.** Identifiant, description, propriétaire, dépositaire, localisation, classification, dépendances, obligations légales. Sans inventaire, pas de classification ; sans classification, pas de protection proportionnée.

**Propriété.** Chaque actif a un propriétaire nommé, de niveau suffisant pour décider. Le propriétaire peut déléguer des tâches, pas sa responsabilité.

### Chapitre 5 – La classification de l’information

**Objectif.** Attribuer à chaque information un niveau de sensibilité qui détermine les règles de protection.

**Exemple de schéma à 4 niveaux :**

| Niveau | Exemples | Règles de protection |
| --- | --- | --- |
| Public | Plaquette commerciale, offres d’emploi | Aucune restriction de diffusion ; intégrité contrôlée avant publication |
| Interne | Annuaire, procédures | Réservé aux salariés et prestataires sous contrat |
| Confidentiel | Contrats, données clients, bulletins de paie | Accès selon le besoin d’en connaître ; chiffrement en transit et sur supports amovibles ; marquage |
| Secret / très confidentiel | Projets de fusion, clés cryptographiques, données de santé sensibles | Liste nominative d’accès ; chiffrement systématique ; journalisation ; interdiction des supports personnels |

**Principes :** le propriétaire classe ; la classification est revue périodiquement (une information peut perdre sa sensibilité, par exemple après une annonce publique) ; l’agrégation de données peu sensibles peut créer une information sensible ; le marquage (label) et le traitement (handling) découlent du niveau ; un schéma trop complexe n’est pas appliqué.

**Critères de classification :** valeur, sensibilité, obligations légales et contractuelles, impact d’une divulgation, d’une altération ou d’une indisponibilité.

### Chapitre 6 – Le cycle de vie de l’information et des actifs

| Étape | Contrôles |
| --- | --- |
| Création ou acquisition | Classification dès la création, inscription à l’inventaire |
| Stockage | Chiffrement selon le niveau, contrôle d’accès, sauvegarde |
| Utilisation | Besoin d’en connaître, journalisation, poste de travail sécurisé |
| Partage et transfert | Règles par niveau, chiffrement, accords de confidentialité, prévention des fuites (DLP) |
| Archivage | Conservation selon le calendrier (Module 14) |
| Destruction | Effacement sécurisé ou destruction certifiée, tracée |

**Prévention des fuites de données (DLP, data loss prevention).** Outils qui détectent et bloquent l’envoi d’informations sensibles (numéros de carte, marquage « confidentiel ») par courriel, Web ou support amovible ; leur efficacité dépend de la classification.

### Référentiels associés

| Référentiel | Rôle | Applicabilité |
| --- | --- | --- |
| ISO/IEC 27001:2022 | Exigences du SMSI, Annexe A | Certification |
| ISO/IEC 27002:2022 | Recommandations de mise en œuvre des 93 mesures | Volontaire |
| ISO/IEC 27014 | Gouvernance de la sécurité de l’information | Volontaire |
| NIST Cybersecurity Framework 2.0 | Fonctions Gouverner, Identifier, Protéger, Détecter, Répondre, Rétablir | Volontaire |
| COBIT 2019 – APO13 (sécurité), BAI09 (actifs), DSS05 (services de sécurité) | Critères d’audit | Volontaire |
| NIST FIPS 199 | Catégorisation des systèmes selon l’impact | Obligatoire pour l’administration fédérale américaine |
| Lois sur la protection des données (RGPD, loi ivoirienne n° 2013-450, etc.) | Exigences sur les données personnelles | Obligatoire selon le champ d’application |

## 3. Exemples, étude de cas et travaux pratiques

### Exemples professionnels

**Exemple A – La DSI qui classe tout.** Dans une société d’assurance, la DSI a classifié toutes les bases « confidentiel » par précaution. Résultat : les règles sont jugées inapplicables et contournées (envois sur messageries personnelles). Constat : classification décidée par le dépositaire et non par les propriétaires, schéma non proportionné. Recommandation : faire classer chaque base par son propriétaire métier, selon des critères documentés.

**Exemple B – La certification au périmètre étroit.** Un prestataire met en avant sa certification ISO 27001. L’auditeur lit le certificat : le périmètre ne couvre que le service de messagerie interne, pas l’hébergement acheté par le client. La certification n’apporte donc aucune assurance sur le service concerné.

**Exemple C – Le RSSI rattaché à l’exploitation.** Le RSSI d’une banque est rattaché au responsable de la production informatique, qui refuse d’appliquer des correctifs pendant les périodes de forte activité. Les alertes du RSSI ne remontent pas à la direction. Recommandation : rattachement du RSSI à la direction générale ou à la direction des risques, et reporting régulier au comité des risques.

### Étude de cas – Office National des Statistiques

L’étude porte sur la gouvernance de la sécurité et la classification dans un organisme public. Durée conseillée : 2 heures.

**Contexte.** Un office public de statistiques (fictif) collecte des données de recensement (identité, adresse, composition des ménages, revenus) et publie des statistiques agrégées. 350 agents, dont 40 à la DSI.

**Document 1 – Gouvernance.** Pas de comité de sécurité. La politique de sécurité date de 2016, signée par l’ancien DSI. Le RSSI est un administrateur réseau à mi-temps sur cette fonction.

**Document 2 – Inventaire.** L’inventaire recense le matériel mais aucune base de données. Aucun propriétaire n’est nommé pour les données du recensement.

**Document 3 – Pratiques observées.** Les fichiers individuels du recensement sont partagés par courriel non chiffré avec des chercheurs universitaires. Des tableaux « agrégés » publiés par commune contiennent des cellules de 1 ou 2 ménages. Les anciens disques des enquêteurs sont donnés à une association après formatage.

**Questions.**

1. Identifiez les faiblesses de gouvernance.
2. Proposez un schéma de classification pour les données de l’office et classez 5 types d’information.
3. Quels risques présentent les pratiques du document 3 ?
4. Qui doit être propriétaire des données du recensement ?
5. Formulez vos recommandations priorisées.

**Corrigé.**

*Q1.* Politique obsolète et approuvée au mauvais niveau ; absence de comité de sécurité ; RSSI sans temps, sans indépendance (administrateur réseau, donc juge de son propre travail) et sans accès à la direction ; aucun propriétaire des données ; inventaire limité au matériel.

*Q2.* Public : statistiques agrégées validées pour publication, méthodologie. Interne : procédures, plannings d’enquête. Confidentiel : fichiers anonymisés pour la recherche, sous convention. Secret / très confidentiel : fichiers individuels nominatifs du recensement, clés de correspondance entre identifiants et identités.

*Q3.* Envoi de données individuelles par courriel non chiffré : fuite de données personnelles, non-conformité à la loi et au secret statistique. Cellules de 1 ou 2 ménages : réidentification possible des personnes (risque d’agrégation et d’inférence). Disques simplement formatés : données récupérables par des outils gratuits.

*Q4.* Le directeur de la production statistique (ou du recensement), responsable métier, et non la DSI, qui est dépositaire.

*Q5.* Immédiat : arrêter les envois non chiffrés ; récupérer ou faire détruire les copies transmises, en lien avec le DPO ; cesser la cession des disques et faire effacer de façon certifiée ou détruire ceux qui restent. Court terme : nommer les propriétaires ; adopter une politique de classification ; règles de secret statistique (seuils minimaux de publication) ; plateforme sécurisée d’accès pour les chercheurs, sous convention. Moyen terme : politique de sécurité approuvée par le directeur général ; comité de sécurité ; RSSI à temps plein, rattaché à la direction générale ; inventaire des actifs informationnels.

Barème indicatif (sur 20) : Q1 : 4 ; Q2 : 4 ; Q3 : 4 ; Q4 : 2 ; Q5 : 6.

### Travaux pratiques

**TP 1 – Inventaire et classification (1 h 15).** Pour une organisation que vous connaissez, constituez un inventaire de 15 actifs informationnels (bases, documents, applications, services cloud). Colonnes : identifiant, description, propriétaire (fonction), dépositaire, localisation, niveau DIC (1 à 4 pour chaque critère), classification, obligations légales. Validation : chaque actif a un propriétaire métier ; les niveaux sont justifiés en une phrase.

**TP 2 – Lecture d’une déclaration d’applicabilité (45 min).** À partir de la liste des 93 mesures de l’Annexe A de l’ISO/IEC 27001:2022 (disponible dans de nombreux supports publics), construisez une déclaration d’applicabilité simplifiée pour l’office : choisissez 20 mesures, indiquez applicable ou non, justification, état de mise en œuvre. Validation : toute exclusion est justifiée par l’absence du risque correspondant, pas par le coût seul.

## 4. Vocabulaire, à retenir et QCM

### Vocabulaire bilingue

| Français | Anglais CISA |
| --- | --- |
| Confidentialité, intégrité, disponibilité | Confidentiality, integrity, availability (CIA) |
| Non-répudiation | Non-repudiation |
| Imputabilité | Accountability |
| Système de management de la sécurité de l’information | Information security management system (ISMS) |
| Déclaration d’applicabilité | Statement of applicability (SoA) |
| Responsable de la sécurité des SI | Chief information security officer (CISO) |
| Propriétaire de l’information | Information / data owner |
| Dépositaire | Custodian |
| Actif informationnel | Information asset |
| Classification de l’information | Information classification |
| Marquage | Labeling |
| Règles de manipulation | Handling rules |
| Besoin d’en connaître | Need to know |
| Agrégation | Aggregation |
| Prévention des fuites de données | Data loss prevention (DLP) |
| Délégué à la protection des données | Data protection officer (DPO) |

### À retenir

- La responsabilité ultime de la sécurité est au niveau du conseil et de la direction.
- Le propriétaire métier classe l’information et accepte le risque résiduel ; le dépositaire applique les contrôles.
- Pas de classification sans inventaire ; pas de protection proportionnée sans classification.
- Une certification ISO 27001 vaut pour son périmètre et sa déclaration d’applicabilité.
- Le RSSI doit être indépendant des équipes qu’il contrôle et avoir accès à la direction.
- L’agrégation de données peu sensibles peut créer une information sensible.

### Pièges fréquents

- Laisser la DSI classer les données métier.
- Croire qu’un formatage efface les données.
- Juger une certification sans lire son périmètre.
- Multiplier les niveaux de classification au point de les rendre inapplicables.

### QCM – modèle examen (15 questions)

Temps cible : 23 minutes.

**Q1.** Qui doit déterminer la classification d’une base de données clients ?

- A. Le DSI
- B. Le RSSI
- C. L’administrateur de la base
- D. Le propriétaire métier des données

**Q2.** La responsabilité ULTIME de la sécurité de l’information incombe :

- A. au conseil d’administration et à la direction générale
- B. au RSSI
- C. à la DSI
- D. aux utilisateurs

**Q3.** Le rôle du dépositaire (custodian) est :

- A. de classer l’information
- B. d’accepter les risques résiduels
- C. d’appliquer les contrôles décidés par le propriétaire
- D. d’auditer la sécurité

**Q4.** Quel est le PRÉALABLE à une classification efficace ?

- A. L’achat d’un outil DLP
- B. Un inventaire des actifs informationnels avec leurs propriétaires
- C. Une certification ISO 27001
- D. Un test d’intrusion

**Q5.** Un prestataire met en avant sa certification ISO/IEC 27001. Que doit vérifier l’auditeur EN PRIORITÉ ?

- A. La date de création du prestataire
- B. Le nombre de salariés certifiés
- C. Le logo de l’organisme certificateur
- D. Le périmètre de la certification et la déclaration d’applicabilité

**Q6.** Le risque d’agrégation désigne :

- A. la création d’une information sensible par la combinaison d’informations peu sensibles
- B. la saturation d’un serveur
- C. la concentration des fournisseurs
- D. la duplication des sauvegardes

**Q7.** La déclaration d’applicabilité (SoA) d’un SMSI :

- A. est le certificat ISO
- B. est la politique de sécurité
- C. liste les mesures de l’Annexe A retenues ou exclues, avec leur justification
- D. est le rapport d’audit externe

**Q8.** Pour un système comptable, l’objectif de sécurité généralement PRIORITAIRE est :

- A. la disponibilité immédiate
- B. l’intégrité
- C. l’anonymat
- D. la confidentialité absolue

**Q9.** Quel mécanisme assure le MIEUX la non-répudiation d’un ordre de paiement ?

- A. Une signature électronique reposant sur un certificat personnel
- B. Un mot de passe partagé
- C. Un pare-feu
- D. Une sauvegarde quotidienne

**Q10.** Le RSSI est rattaché au responsable de la production informatique. Le risque PRINCIPAL est :

- A. un coût plus élevé
- B. une baisse de la disponibilité
- C. une hausse des incidents
- D. un manque d’indépendance et des alertes qui ne remontent pas à la direction

**Q11.** Des disques ayant contenu des données nominatives sont donnés après un simple formatage. Le risque PRINCIPAL est :

- A. une perte financière mineure
- B. une panne matérielle
- C. la récupération des données par un tiers
- D. une non-conformité aux licences

**Q12.** Qui accepte le risque résiduel portant sur une information ?

- A. L’administrateur système
- B. Le propriétaire de l’information
- C. L’auditeur
- D. Le fournisseur

**Q13.** L’efficacité d’un outil de prévention des fuites de données (DLP) dépend PRINCIPALEMENT :

- A. de la classification et du marquage des informations
- B. de la vitesse du réseau
- C. du nombre d’utilisateurs
- D. de la marque de l’outil

**Q14.** La classification d’une information doit être revue :

- A. jamais
- B. uniquement lors d’un audit
- C. périodiquement et lorsque sa sensibilité change
- D. chaque jour

**Q15.** En auditant la gouvernance de la sécurité, que doit vérifier l’auditeur EN PREMIER ?

- A. La configuration des pare-feu
- B. L’existence d’une politique approuvée par la direction et la définition des rôles et responsabilités
- C. La longueur des mots de passe
- D. Le nombre d’antivirus installés

### Grille de réponses

| Q | Rép. | Q | Rép. | Q | Rép. |
| --- | --- | --- | --- | --- | --- |
| 1 | D | 6 | A | 11 | C |
| 2 | A | 7 | C | 12 | B |
| 3 | C | 8 | B | 13 | A |
| 4 | B | 9 | A | 14 | C |
| 5 | D | 10 | D | 15 | B |

Score sur 15. 11 et plus : seuil pédagogique de 70 % atteint.

### Corrigé justifié

- **Q1 – D.** Le propriétaire connaît la valeur et la sensibilité de ses données. A et C sont dépositaires. B conseille.
- **Q2 – A.** La sécurité est un risque métier, porté au plus haut niveau. B, C et D ont des responsabilités déléguées.
- **Q3 – C.** Le dépositaire exécute. A et B relèvent du propriétaire, D de l’audit.
- **Q4 – B.** On ne classe que ce que l’on connaît, avec un responsable. A, C et D viennent après ou sont indépendants.
- **Q5 – D.** Une certification ne vaut que pour son périmètre. A, B et C ne renseignent pas sur la couverture.
- **Q6 – A.** Définition. B, C et D sont d’autres notions.
- **Q7 – C.** Définition de la SoA. A, B et D sont d’autres documents.
- **Q8 – B.** Des comptes exacts et non altérés sont l’enjeu principal. A et D comptent aussi mais moins. C est hors sujet.
- **Q9 – A.** La signature liée à un certificat personnel prouve l’auteur. B empêche l’imputabilité. C et D sont sans rapport.
- **Q10 – D.** Le RSSI contrôle l’entité à laquelle il rend compte. A, B et C ne sont pas établis.
- **Q11 – C.** Un formatage laisse les données récupérables. A sous-estime l’enjeu. B et D sont hors sujet.
- **Q12 – B.** Le propriétaire décide pour son actif, dans les limites de l’appétence. A, C et D n’ont pas cette autorité.
- **Q13 – A.** L’outil ne protège que ce qu’il sait reconnaître. B, C et D sont secondaires.
- **Q14 – C.** La sensibilité évolue. A et B sont insuffisants. D est irréaliste.
- **Q15 – B.** La gouvernance précède les contrôles techniques. A, C et D viennent ensuite.

## 5. Évaluation, livrable, organisation et suivi

### Évaluation de fin de module (/100)

Validation à 70/100, seuil pédagogique interne et non seuil ISACA. Durée : 1 h 30. Envoyez-moi vos réponses pour correction.

**Partie A – 10 questions à choix multiples (40 points, 4 par question).**

1. Le comité de sécurité doit réunir : A. uniquement la DSI ; B. les métiers, la DSI, le juridique, les RH et le RSSI ; C. les fournisseurs ; D. l’auditeur avec droit de vote.
2. L’imputabilité exige principalement : A. des comptes nominatifs et une journalisation ; B. un antivirus ; C. une sauvegarde ; D. un pare-feu.
3. Les clauses 4 à 10 d’ISO/IEC 27001 sont : A. facultatives ; B. obligatoires pour la certification ; C. des recommandations techniques ; D. l’Annexe A.
4. L’Annexe A d’ISO/IEC 27001:2022 compte : A. 114 mesures ; B. 93 mesures en 4 thèmes ; C. 40 objectifs ; D. 17 principes.
5. Une information « confidentielle » envoyée à l’extérieur doit, selon un schéma usuel : A. être envoyée librement ; B. être chiffrée et transmise selon les règles de manipulation de son niveau ; C. être imprimée ; D. être déclassée.
6. Le propriétaire d’un actif peut déléguer : A. sa responsabilité ; B. des tâches opérationnelles, mais pas sa responsabilité ; C. rien ; D. sa responsabilité à l’auditeur.
7. Un indicateur pertinent de gouvernance de la sécurité est : A. le pourcentage d’actifs critiques ayant un propriétaire et une classification ; B. le nombre de serveurs ; C. le prix des pare-feu ; D. la marque des postes.
8. Le cycle PDCA signifie : A. Protéger, Détecter, Corriger, Alerter ; B. Planifier, Déployer, Contrôler, Agir ; C. Politique, Données, Contrôle, Audit ; D. Prévenir, Défendre, Contenir, Analyser.
9. La revue de direction d’un SMSI est réalisée par : A. l’auditeur externe ; B. la direction, à intervalles planifiés ; C. les utilisateurs ; D. le fournisseur.
10. Les clés cryptographiques maîtres sont généralement classées : A. publiques ; B. internes ; C. au plus haut niveau de sensibilité ; D. sans classification.

**Partie B – Questions courtes (30 points).**

1. Distinguez propriétaire, dépositaire et utilisateur, avec leurs responsabilités. (10 pts)
2. Proposez un schéma de classification à 4 niveaux avec 3 règles de protection par niveau. (10 pts)
3. Décrivez les étapes du cycle de vie de l’information et un contrôle clé pour chacune. (10 pts)

**Partie C – Mini-cas (30 points).** Une ONG internationale gère des données de bénéficiaires vulnérables (réfugiés). Les fichiers circulent sur des clés USB entre bureaux. Aucune classification n’existe. Le responsable informatique est aussi chargé de la sécurité. (1) Identifiez les risques, en tenant compte de la sensibilité particulière des personnes concernées. (10 pts) (2) Proposez une gouvernance de la sécurité adaptée à une ONG. (10 pts) (3) Proposez les règles de classification et de manipulation des données de bénéficiaires. (10 pts)

Le corrigé vous sera donné après réception de vos réponses.

### Livrable professionnel : politique de classification de l’information

Rédigez la politique de classification de l’Office National des Statistiques (2 à 3 pages) : objet ; rôles (propriétaire, dépositaire, utilisateur, RSSI, DPO) ; niveaux et critères ; règles de marquage et de manipulation par niveau (stockage, transmission, impression, supports amovibles, destruction) ; règles de secret statistique pour la publication ; revue de la classification ; sanctions. Annexe : registre de 10 actifs classés. Validation : chaque niveau a des règles concrètes et vérifiables ; la politique est approuvable par le directeur général.

### Organisation de la semaine (10 heures)

| Séance | Activité | Durée |
| --- | --- | --- |
| 1 | Cours, chapitres 1 à 3 (objectifs, gouvernance, SMSI) | 1 h 30 |
| 2 | Cours, chapitres 4 à 6 (actifs, classification, cycle de vie) | 1 h 30 |
| 3 | Référentiels (ISO 27001/27002, NIST CSF 2.0) et vocabulaire, TP 2 | 2 h |
| 4 | Étude de cas Office National des Statistiques, TP 1 | 2 h |
| 5 | QCM 15 questions et analyse des erreurs | 1 h 30 |
| 6 | Livrable, évaluation /100, synthèse | 1 h 30 |

### Suivi de progression

| Élément | Statut |
| --- | --- |
| Modules 1 à 16 | Non validés : réponses et livrables en attente |
| Module 17 – QCM et évaluation | En attente |
| Livrable politique de classification | À produire |

**Module suivant (intitulé de votre plan) :** Module 18 – IAM, authentification, autorisation, privilèges, séparation des tâches et gestion des identités.

### Sources

- ISO/IEC 27001:2022 ; ISO/IEC 27002:2022 ; ISO/IEC 27014.
- NIST, Cybersecurity Framework 2.0 (2024) ; NIST FIPS 199, sur nist.gov.
- ISACA, COBIT 2019 (APO13, BAI09, DSS05) ; CISA Review Manual, 28e édition, chapitre 5.
- Loi ivoirienne n° 2013-450 relative à la protection des données à caractère personnel ; Règlement (UE) 2016/679.

Références citées de mémoire, sans recherche pour ce module : vérifiez les éditions et textes en vigueur.
