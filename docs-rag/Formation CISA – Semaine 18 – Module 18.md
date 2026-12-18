# Formation CISA – Semaine 18 – Module 18

Dec 18, 2026 · @Ben Ali Cherif

## 1. Statut, fiche pédagogique et introduction

**Statut : module non validé.** Aucune évaluation n’a encore été soumise ; le module ne sera déclaré validé qu’après correction de vos réponses ou confirmation explicite de votre part. Le seuil de 70/100 est un seuil pédagogique interne à cette formation ; il n’est pas le seuil officiel de réussite de l’ISACA (note d’examen mise à l’échelle de 200 à 800, réussite à 450).

### 1.1 Fiche pédagogique

| Rubrique | Contenu |
| --- | --- |
| Formation | CISA – ISACA, audit des systèmes d’information, niveau intermédiaire |
| Unité | Unité 5 – Protection des actifs informationnels (Domaine 5, 26 % de l’examen) |
| Module | Module 18 – Gestion des identités et des accès (IAM), authentification, autorisation, privilèges, séparation des tâches (SoD) |
| Semaine | 18 sur 24 (10 h : 3 h cours, 2 h référentiels et vocabulaire, 2 h cas pratiques, 2 h QCM, 1 h synthèse) |
| Prérequis | Module 17 (classification, propriété des actifs, SMSI) ; Module 3 (contrôles internes) |
| Livrable | Programme de travail d’audit IAM et matrice de revue des droits |
| Évaluation | QCM de 15 questions + évaluation de fin de module sur 100 (seuil pédagogique 70/100) |

### 1.2 Objectifs d’apprentissage

À la fin du module, vous saurez :

1. Distinguer identification, authentification, autorisation, traçabilité (AAA) et expliquer leur rôle dans la protection des actifs.
2. Décrire le cycle de vie d’une identité (arrivée, mouvement, départ) et les contrôles associés.
3. Comparer les modèles de contrôle d’accès (DAC, MAC, RBAC, ABAC) et les facteurs d’authentification.
4. Évaluer la gestion des accès privilégiés, des comptes génériques, de service et d’urgence.
5. Identifier les conflits de séparation des tâches (SoD) et proposer des contrôles compensatoires.
6. Concevoir des tests d’audit (revue des droits, échantillonnage, analyse de journaux) et en rédiger les constats.

### 1.3 Introduction : pourquoi ce sujet compte pour l’auditeur

Les identités sont devenues le principal périmètre de sécurité : dans l’informatique en nuage et le télétravail, le pare-feu ne protège plus à lui seul. Une grande partie des incidents graves (vol d’identifiants, comptes privilégiés détournés, droits excessifs conservés après un changement de poste) provient d’une gestion défaillante des accès. Les fraudes internes reposent souvent sur un cumul de droits incompatibles.

Pour l’auditeur, l’IAM est un domaine à forte valeur : il relie la gouvernance (qui est propriétaire de l’actif, M17), le contrôle interne (séparation des tâches, M3) et la preuve technique (listes de droits, journaux). L’auditeur ne configure pas les droits : il évalue si la direction a défini un principe (moindre privilège, besoin d’en connaître), l’a mis en œuvre, et le contrôle de façon périodique, avec des preuves vérifiables.

**Question directrice de l’examen :** face à un accès, demandez-vous toujours *qui l’a approuvé, sur quelle base, qui le revoit, et comment le prouve-t-on ?*

## 2. Cours théorique et référentiels

### 2.1 Les concepts fondamentaux

| Notion | Définition | Question d’audit associée |
| --- | --- | --- |
| Identification | Déclarer qui l’on est (identifiant, nom de compte) | Chaque identifiant est-il unique et rattaché à une personne ou à un système connu ? |
| Authentification | Prouver cette identité (mot de passe, jeton, biométrie) | Le niveau de preuve est-il proportionné au risque de l’actif ? |
| Autorisation | Déterminer ce que l’identité authentifiée peut faire | Les droits correspondent-ils au besoin professionnel approuvé ? |
| Traçabilité (accountability) | Rattacher chaque action à une identité | Les journaux permettent-ils de retrouver qui a fait quoi, quand ? |
| Moindre privilège (least privilege) | Accorder le minimum de droits nécessaire à la tâche | Existe-t-il des droits dont la personne n’a plus besoin ? |
| Besoin d’en connaître (need-to-know) | Limiter l’accès aux informations nécessaires à la fonction | Qui décide du besoin, et est-ce documenté ? |
| Séparation des tâches (SoD) | Empêcher qu’une seule personne contrôle un processus de bout en bout | Une personne peut-elle créer ET approuver, ou développer ET déployer ? |

### 2.2 Les facteurs d’authentification

On distingue trois familles : ce que l’on **sait** (mot de passe, code PIN), ce que l’on **possède** (jeton matériel, application d’authentification, carte à puce, téléphone), ce que l’on **est** (empreinte, visage, iris). Une authentification **multifacteur (MFA)** combine au moins deux familles différentes ; deux mots de passe successifs ne constituent pas du MFA.

| Mécanisme | Force | Faiblesses typiques | Point d’audit |
| --- | --- | --- | --- |
| Mot de passe seul | Faible à moyenne | Réutilisation, hameçonnage, devinette, force brute | Politique de longueur, verrouillage, interdiction des mots de passe compromis |
| MFA par SMS | Moyenne | Détournement de carte SIM, interception | Acceptable pour risque modéré, pas pour comptes privilégiés |
| Application TOTP ou notification | Bonne | Fatigue de notifications (push bombing) | Correspondance de numéros, limite de tentatives |
| Jeton matériel FIDO2 / clé de sécurité | Très bonne | Perte du jeton, coût | Procédure de remplacement et de révocation |
| Biométrie | Variable | Taux de faux rejets (FRR) et de fausses acceptations (FAR), non révocable | Seuils de réglage, protection des gabarits, respect des lois sur les données personnelles |
| Authentification fondée sur le risque | Bonne | Règles mal calibrées | Revue des règles adaptatives (lieu, appareil, comportement) |

**Fédération et authentification unique (SSO).** Le SSO réduit le nombre de mots de passe et centralise le contrôle, mais crée un point unique de défaillance et de compromission : l’auditeur vérifie la protection du fournisseur d’identité (IdP), la durée des sessions et la couverture MFA. Les protocoles usuels sont SAML 2.0, OAuth 2.0 (délégation d’autorisation), OpenID Connect (authentification sur OAuth) et Kerberos en environnement Windows.

### 2.3 Les modèles de contrôle d’accès

| Modèle | Principe | Avantage | Limite |
| --- | --- | --- | --- |
| DAC (Discretionary Access Control) | Le propriétaire de la ressource décide des droits | Souple | Dérive des droits, peu homogène |
| MAC (Mandatory Access Control) | Le système impose des règles selon des étiquettes de classification | Très strict, adapté au classifié | Rigide, lourd à administrer |
| RBAC (Role-Based Access Control) | Les droits sont attachés à des rôles, les personnes reçoivent des rôles | Lisible, auditable, facilite la SoD | Prolifération de rôles (role explosion) |
| ABAC (Attribute-Based Access Control) | Décision selon des attributs (poste, lieu, heure, sensibilité) | Fin et dynamique | Complexité de conception et de test |

L’auditeur privilégie la **cohérence avec la classification** vue au Module 17 : plus un actif est sensible, plus l’accès doit être restreint, approuvé par le propriétaire et revu souvent.

### 2.4 Le cycle de vie des identités (Joiner – Mover – Leaver)

1. **Arrivée (joiner)** : demande formalisée, approbation par le responsable et, si nécessaire, par le propriétaire de l’application, création du compte avec les droits du rôle.
2. **Mouvement (mover)** : à chaque changement de poste, retrait des anciens droits et attribution des nouveaux. C’est le point faible habituel : l’accumulation de droits (privilege creep).
3. **Départ (leaver)** : désactivation rapide, retrait des jetons et accès distants, récupération du matériel, traitement des comptes partagés dont la personne connaît le secret.
4. **Revue périodique (recertification)** : les propriétaires confirment ou retirent les droits ; fréquence plus élevée pour les accès sensibles et privilégiés.

La **source d’autorité** est en général le système RH : un compte qui n’a plus de correspondance RH est un compte orphelin, risque majeur. Le rapprochement des listes de comptes avec les listes RH est un test d’audit classique.

### 2.5 Comptes particuliers et accès privilégiés

| Type de compte | Risque principal | Contrôle attendu |
| --- | --- | --- |
| Administrateur nominatif | Usage permanent à des fins courantes | Compte distinct du compte quotidien, MFA, approbation, revue |
| Compte générique ou partagé | Perte de traçabilité | Interdit ou strictement encadré (coffre-fort, enregistrement de session) |
| Compte de service | Mot de passe jamais changé, droits excessifs | Propriétaire désigné, mot de passe long et géré, connexion interactive interdite |
| Compte d’urgence (break-glass) | Usage abusif | Coffre-fort, double validation, alerte à chaque usage, revue après usage |
| Compte de fournisseur | Accès non supprimé en fin de contrat | Durée limitée, supervision, approbation interne |
| Compte dormant | Reprise par un attaquant | Désactivation automatique après une période d’inactivité définie |

La **gestion des accès privilégiés (PAM)** réunit : coffre-fort de secrets, élévation de privilèges à la demande et limitée dans le temps (just-in-time), enregistrement des sessions, rotation automatique des mots de passe. L’auditeur contrôle la complétude de l’inventaire des comptes privilégiés : un coffre-fort qui ne couvre qu’une partie des comptes donne une fausse assurance.

### 2.6 La séparation des tâches (SoD)

La SoD vise à ce qu’aucune personne ne puisse à la fois initier, approuver et enregistrer une opération sensible, ni développer et mettre en production sans contrôle. Exemples de combinaisons incompatibles :

- créer un fournisseur et valider ses paiements ;
- développer un programme et le déployer en production ;
- administrer la base de données et superviser ses journaux d’audit ;
- attribuer des droits et les utiliser.

Lorsque la taille de l’organisation rend la SoD impossible, on recourt à des **contrôles compensatoires** : supervision par la hiérarchie, revue des journaux par un tiers indépendant, double approbation, rapprochements. L’auditeur évalue que le contrôle compensatoire est réellement exécuté et conservé comme preuve, pas seulement prévu.

### 2.7 Journalisation et revue des accès

Les journaux d’authentification et d’administration doivent être protégés contre la modification, centralisés et conservés selon la politique. L’auditeur examine : échecs de connexion répétés, connexions hors horaires, élévations de privilèges, création et modification de comptes, usage des comptes d’urgence. La surveillance détaillée relève du Module 21, mais la **revue des accès** reste le contrôle détectif central de l’IAM.

### 2.8 Démarche d’audit de l’IAM

| Étape | Action de l’auditeur | Preuve type |
| --- | --- | --- |
| 1. Comprendre | Étudier la politique d’accès, les rôles, les applications critiques | Politique, organigramme, schéma des flux d’identités |
| 2. Évaluer la conception | Les contrôles couvrent-ils le risque (approbation, MFA, revue) ? | Procédures, matrice des rôles |
| 3. Tester l’efficacité | Échantillonner arrivées, départs, changements ; comparer comptes et RH | Demandes approuvées, extractions de comptes, dates de désactivation |
| 4. Analyser les privilèges | Lister administrateurs, comptes de service, comptes partagés | Export des groupes privilégiés, rapport PAM |
| 5. Conclure | Mesurer l’écart, évaluer le risque, recommander | Constat avec critère, cause, effet, recommandation |

L’auditeur obtient des extractions **fiables** : il vérifie que la liste fournie est complète et produite directement par le système (ou la produit lui-même sous supervision) afin d’éviter un biais de sélection par l’audité.

### 2.9 Référentiels applicables

| Référentiel | Apport pour l’IAM | Applicabilité |
| --- | --- | --- |
| ISO/IEC 27001:2022 (annexe A) et ISO/IEC 27002:2022 | Mesures sur le contrôle d’accès, la gestion des identités, l’authentification, les droits d’accès, les accès privilégiés | Certifiable, référence mondiale |
| NIST SP 800-63 (Digital Identity Guidelines) | Niveaux d’assurance d’identité et d’authentification | Volontaire, très détaillé sur l’authentification |
| NIST SP 800-53 (famille AC, IA) | Catalogue de mesures de contrôle d’accès et d’identification | Volontaire, usage fédéral américain |
| NIST CSF 2.0 (fonction Protect) | Gestion des identités et du contrôle d’accès | Cadre d’organisation du risque |
| COBIT 2019 (DSS05) | Gestion des services de sécurité, dont les droits d’accès | Gouvernance et gestion des TI |
| CIS Controls | Contrôles prioritaires sur les comptes et le contrôle d’accès | Mesures pratiques priorisées |
| COSO (ICIF 2013) | Séparation des tâches et activités de contrôle | Contrôle interne de l’information financière |
| RGPD et loi ivoirienne n° 2013-450 | Limitation des accès aux données personnelles, traçabilité | Obligatoire selon la juridiction et la nature des données |

*Les numéros de mesures et les éditions sont cités de mémoire : vérifiez les versions en vigueur avant tout usage professionnel.*

## 3. Exemples, étude de cas et travaux pratiques

### 3.1 Exemples professionnels réalistes

**Exemple A – Mouvement interne non traité.** Une comptable passe du service des achats au service de la trésorerie. Elle conserve ses droits de saisie des commandes fournisseurs et reçoit ceux de validation des paiements. Risque : elle peut créer une commande fictive et en approuver le paiement. Contrôle manquant : retrait des anciens droits lors du mouvement. Meilleure première action de l’auditeur : extraire les droits de la personne et vérifier la demande de changement, puis étendre le test à un échantillon de mouvements de la période.

**Exemple B – Compte de service au mot de passe ancien.** Une application de paie se connecte à la base de données avec un compte de service dont le mot de passe n’a pas changé depuis six ans et que trois anciens prestataires connaissent. Risque : accès direct aux données de paie hors de toute traçabilité. L’auditeur recommande un propriétaire nommé, un mot de passe géré par un coffre-fort, la rotation et l’interdiction de la connexion interactive.

**Exemple C – MFA partiel.** Une entreprise impose le MFA aux employés accédant à la messagerie, mais pas aux administrateurs du domaine, car « ils ont des mots de passe longs ». L’auditeur constate que le contrôle est inversé par rapport au risque : plus les droits sont élevés, plus l’authentification doit être forte.

### 3.2 Étude de cas : Société Minière du Nord (SMN)

**Contexte.** La SMN emploie 1 200 personnes dans trois sites. Le comité d’audit demande une mission sur la gestion des accès à l’ERP financier et à l’annuaire central (Active Directory). Vous êtes auditeur interne. Le DSI affirme que « les accès sont maîtrisés » et fournit une extraction de l’annuaire.

**Faits relevés lors de la mission :**

1. L’annuaire contient 1 340 comptes actifs ; le système RH liste 1 200 salariés actifs.
2. Sur un échantillon de 25 départs de l’année, 6 comptes ont été désactivés plus de 30 jours après la date de départ ; 2 n’étaient pas encore désactivés.
3. Neuf comptes appartiennent au groupe des administrateurs du domaine, dont trois comptes génériques (admin\_dba, admin\_erp, support1) utilisés par plusieurs personnes.
4. Le MFA est obligatoire pour l’accès distant (VPN) mais pas pour les administrateurs ni pour l’ERP.
5. Un développeur de l’ERP dispose du droit de modifier les programmes en production et du droit de créer des fournisseurs.
6. Une revue des droits devait avoir lieu chaque année ; la dernière date de vingt-six mois et n’a couvert que le service informatique.
7. L’extraction de l’annuaire a été préparée par l’administrateur du service informatique.

**Questions :**

1. Quel écart quantifiable apparaît entre l’annuaire et le système RH, et comment le traiter ?
2. Quelle est la fiabilité de l’extraction fournie ?
3. Classez les constats par priorité de risque et justifiez.
4. Quelles recommandations formuler, et à qui ?
5. Que pouvez-vous conclure de l’échantillon de départs ?

**Corrigé détaillé :**

**Q1 – Écart.** 1 340 − 1 200 = 140 comptes sans correspondance apparente avec un salarié actif, soit 11,7 % de l’effectif RH (140 ÷ 1 200 ; ou 10,4 % des comptes de l’annuaire). Ce n’est pas encore un constat de fraude : l’écart peut inclure des comptes de service, de prestataires, de boîtes partagées ou de personnes absentes. L’auditeur demande la ventilation des 140 comptes par type et par propriétaire, identifie ceux sans propriétaire (comptes orphelins) et teste en priorité ceux qui ont des droits élevés ou une connexion récente.

**Q2 – Fiabilité de l’extraction.** Faible. Elle a été produite par un administrateur dont les comptes font partie du périmètre audité : risque d’omission ou de filtrage. Action : demander à l’audité de refaire l’extraction sous la supervision de l’auditeur, ou l’obtenir directement par un accès en lecture seule, avec une trace (date, requête, hachage du fichier). Tant que la complétude n’est pas établie, les conclusions restent provisoires.

**Q3 – Priorités.**

| Rang | Constat | Justification |
| --- | --- | --- |
| 1 | Développeur pouvant modifier la production et créer des fournisseurs (point 5) | Conflit de SoD majeur : risque de fraude financière non détectable |
| 2 | Comptes administrateurs génériques sans MFA (points 3 et 4) | Perte de traçabilité sur les droits les plus élevés ; compromission = contrôle total |
| 3 | Comptes de départ désactivés tardivement ou pas du tout (point 2) | Accès possibles par d’anciens employés ; risque de fuite ou de sabotage |
| 4 | 140 comptes sans correspondance RH (point 1) | Risque réel mais à qualifier avant de conclure |
| 5 | Revue des droits en retard et incomplète (point 6) | Cause racine : contrôle détectif défaillant qui explique les autres constats |

Le point 6 est classé en cause racine, mais son rang de risque immédiat est inférieur aux expositions directes de fraude et d’accès privilégié.

**Q4 – Recommandations.**

- *À la direction générale et au propriétaire de l’ERP* : retirer immédiatement l’un des deux droits incompatibles du développeur ; si c’est impossible, mettre en place un contrôle compensatoire (revue mensuelle par la direction financière des fournisseurs créés et des modifications de production).
- *Au DSI* : supprimer les comptes génériques ou les placer dans un coffre-fort avec enregistrement des sessions ; exiger le MFA pour tout compte privilégié et pour l’ERP ; formaliser la procédure de départ avec un délai maximal (par exemple 24 heures pour les comptes sensibles).
- *Aux RH et aux propriétaires d’applications* : lier la désactivation à la date de départ saisie dans le système RH ; relancer une revue annuelle complète des droits, signée par les propriétaires.
- *Rôle de l’auditeur* : il recommande ; la direction choisit les solutions et accepte, le cas échéant, le risque résiduel.

**Q5 – Échantillon de départs.** 8 écarts sur 25 (6 retards + 2 non désactivés) = 32 % ; ce taux décrit l’échantillon. Une extrapolation statistique n’est possible que si l’échantillon est représentatif et sélectionné selon une méthode définie (voir Module 4). Même sans extrapolation, un taux d’exceptions aussi élevé suffit à conclure que le contrôle de départ n’est pas efficace et à justifier un test élargi.

### 3.3 Travaux pratiques (en laboratoire, sur des données fictives ou votre propre environnement autorisé)

**TP1 – Rapprochement annuaire / RH (tableur).**

1. Créez deux feuilles : « RH » (matricule, nom, statut, date de départ) et « Annuaire » (identifiant, matricule, dernière connexion, groupes). Utilisez 40 lignes fictives incluant des anomalies que vous placez volontairement.
2. Ajoutez une colonne « Correspondance RH » avec RECHERCHEV (ou RECHERCHEX) sur le matricule ; filtrez les résultats #N/A.
3. Calculez le nombre de comptes actifs sans correspondance, et ceux dont la dernière connexion est postérieure à la date de départ.
4. Rédigez un constat de cinq lignes (critère, constat, cause, effet, recommandation).

**TP2 – Revue des comptes sur une machine Linux de laboratoire.** Sur une machine virtuelle personnelle (jamais sur un système de production sans autorisation écrite) :

1. Listez les comptes : `getent passwd`, puis ceux ayant un interpréteur de connexion.
2. Identifiez les membres du groupe d’administration : `getent group sudo` (ou `wheel` selon la distribution).
3. Repérez les dernières connexions : `lastlog`.
4. Documentez dans un tableau : compte, rôle supposé, dernier accès, risque, preuve (copie de la sortie).

**TP3 – Matrice de séparation des tâches.** Construisez une matrice de 8 rôles × 8 activités d’un processus achats-paiements, marquez les combinaisons incompatibles et proposez pour chaque conflit un contrôle préventif ou compensatoire.

## 4. Vocabulaire, synthèse et QCM

### 4.1 Vocabulaire bilingue

| Français | Anglais (CISA) |
| --- | --- |
| Gestion des identités et des accès | Identity and Access Management (IAM) |
| Authentification multifacteur | Multifactor Authentication (MFA) |
| Authentification unique | Single Sign-On (SSO) |
| Moindre privilège | Least privilege |
| Besoin d’en connaître | Need-to-know |
| Séparation des tâches | Segregation (separation) of duties (SoD) |
| Contrôle compensatoire | Compensating control |
| Gestion des accès privilégiés | Privileged Access Management (PAM) |
| Recertification des droits | Access recertification / access review |
| Accumulation de droits | Privilege creep |
| Compte orphelin | Orphan account |
| Compte dormant | Dormant account |
| Compte de service | Service account |
| Compte d’urgence | Break-glass / emergency account |
| Contrôle d’accès fondé sur les rôles | Role-Based Access Control (RBAC) |
| Contrôle d’accès fondé sur les attributs | Attribute-Based Access Control (ABAC) |
| Fournisseur d’identité | Identity Provider (IdP) |
| Imputabilité | Accountability |
| Non-répudiation | Non-repudiation |
| Arrivée, mouvement, départ | Joiner, Mover, Leaver (JML) |

### 4.2 À retenir pour l’examen

- Authentification = prouver l’identité ; autorisation = définir les droits ; ne pas les confondre.
- MFA = au moins deux familles de facteurs différentes (savoir, posséder, être).
- Plus les droits sont élevés, plus l’authentification, l’approbation et la revue doivent être stricts.
- Les mouvements internes sont la source habituelle d’accumulation de droits ; les départs, celle de comptes orphelins.
- Les comptes génériques détruisent l’imputabilité.
- La SoD s’évalue sur les droits cumulés d’une personne ; en cas d’impossibilité, on exige un contrôle compensatoire réellement exécuté.
- L’auditeur vérifie la complétude et l’intégrité des extractions avant de s’y fier.
- La revue des droits est réalisée par ceux qui connaissent le besoin métier (propriétaires), pas par l’informatique seule.

### 4.3 Pièges fréquents

- Choisir la réponse techniquement la plus forte alors que la question demande la meilleure première action de l’auditeur (comprendre et recueillir des preuves avant de recommander).
- Croire que l’auditeur corrige ou désactive lui-même un compte : c’est une action de la direction.
- Penser que le SSO ou le coffre-fort « résout » le risque : ils déplacent le point de concentration à protéger.
- Prendre la politique écrite pour une preuve d’efficacité.
- Oublier que la biométrie est un facteur « être » non révocable et touche aux données personnelles.

### 4.4 QCM de 15 questions (une seule meilleure réponse)

**Q1.** Lors d’un audit, 12 comptes d’anciens employés sont encore actifs. Quelle est la meilleure première action de l’auditeur ?

- A. Désactiver immédiatement les 12 comptes.
- B. Déterminer si ces comptes ont été utilisés après le départ et examiner le processus de départ.
- C. Recommander l’achat d’une solution IAM.
- D. Conclure à une fraude et alerter les autorités.

**Q2.** Laquelle de ces combinaisons constitue une authentification multifacteur ?

- A. Mot de passe et question secrète.
- B. Mot de passe et code PIN.
- C. Deux mots de passe distincts.
- D. Mot de passe et clé de sécurité matérielle FIDO2.

**Q3.** Dans une petite entreprise de six personnes, la même personne saisit et approuve les paiements. Quelle recommandation est la plus appropriée ?

- A. Interdire tout paiement jusqu’à l’embauche d’une personne supplémentaire.
- B. Accepter la situation, la taille de l’entreprise la justifiant.
- C. Mettre en place un contrôle compensatoire : revue mensuelle des paiements par le dirigeant et rapprochement bancaire par une tierce personne.
- D. Donner à l’auditeur le droit d’approuver les paiements.

**Q4.** Quel est le principal risque d’un compte administrateur générique utilisé par plusieurs personnes ?

- A. La perte de traçabilité des actions.
- B. Un coût de licence plus élevé.
- C. La lenteur des connexions.
- D. L’incompatibilité avec le chiffrement.

**Q5.** L’audité remet à l’auditeur une liste des comptes actifs qu’il a préparée lui-même. Que doit faire l’auditeur avant de s’y fier ?

- A. L’accepter, car elle est signée par le responsable.
- B. Vérifier sa complétude et son exactitude, par exemple en la faisant extraire sous supervision.
- C. L’ignorer et se limiter à des entretiens.
- D. Demander aux ressources humaines de la modifier.

**Q6.** Dans quelle situation l’accumulation de droits (privilege creep) est-elle la plus probable ?

- A. Lors de l’arrivée d’un nouvel employé.
- B. Lors du départ d’un employé.
- C. Lors des changements de poste sans retrait des anciens droits.
- D. Lors du changement périodique de mot de passe.

**Q7.** Quel contrôle est le plus approprié pour un compte de service utilisé par une application ?

- A. Partager le mot de passe avec toute l’équipe technique.
- B. Désactiver la journalisation pour alléger le système.
- C. Choisir un mot de passe simple pour éviter les pannes.
- D. Désigner un propriétaire, gérer le secret dans un coffre-fort et interdire la connexion interactive.

**Q8.** Un compte d’urgence (break-glass) donne des droits très élevés. Quel contrôle est le meilleur ?

- A. Conservation dans un coffre-fort, alerte à chaque usage et revue après usage.
- B. Mot de passe connu de toute l’équipe d’exploitation.
- C. Exclusion de ce compte de la journalisation.
- D. Usage quotidien pour accroître la rapidité.

**Q9.** Qui est le mieux placé pour réaliser une recertification des droits d’accès à une application métier ?

- A. L’audit interne seul.
- B. Les administrateurs système.
- C. Les propriétaires de l’application et les responsables hiérarchiques, qui connaissent le besoin professionnel.
- D. Le fournisseur de l’application.

**Q10.** Quel est le principal risque que l’auditeur doit considérer avec l’authentification unique (SSO) ?

- A. Elle augmente le nombre de mots de passe à retenir.
- B. Elle concentre le risque sur le fournisseur d’identité : une compromission ouvre l’accès à de nombreux systèmes.
- C. Elle supprime le besoin de journalisation.
- D. Elle est incompatible avec les contrôles par rôles.

**Q11.** Dans quel modèle le propriétaire d’une ressource décide-t-il lui-même de qui peut y accéder ?

- A. MAC.
- B. RBAC.
- C. ABAC.
- D. DAC.

**Q12.** Un rôle « Comptable » inclut des droits d’administration de la base de données. Quelle conclusion initiale est la plus pertinente ?

- A. Le rôle est mal conçu : il viole le moindre privilège et peut créer un conflit de séparation des tâches.
- B. La situation est normale pour un rôle financier.
- C. Il s’agit d’un problème de réseau.
- D. C’est la preuve d’une fraude.

**Q13.** Quelle particularité de la biométrie doit être prise en compte par l’auditeur ?

- A. Le facteur peut être changé facilement en cas de compromission.
- B. Aucune réglementation ne s’applique.
- C. Le gabarit biométrique n’est pas révocable : sa protection et la conformité aux règles sur les données personnelles sont essentielles.
- D. Les taux d’erreur sont nuls.

**Q14.** Quel test est le plus convaincant pour juger l’efficacité du processus d’attribution des accès ?

- A. Lire la politique d’accès.
- B. Sélectionner un échantillon de comptes créés et vérifier pour chacun la demande approuvée correspondante.
- C. Interroger l’administrateur sur sa pratique.
- D. Vérifier que l’outil de gestion des accès est installé.

**Q15.** Un conflit de séparation des tâches ne peut pas être supprimé ; la direction met en place un contrôle compensatoire. Que doit évaluer en priorité l’auditeur ?

- A. Le coût du contrôle.
- B. L’ancienneté de la documentation.
- C. Le nombre de pages de la procédure.
- D. Que le contrôle est réellement exécuté par une personne indépendante et que des preuves sont conservées.

### 4.5 Grille de réponses (à consulter après avoir répondu)

| Question | Réponse | Question | Réponse | Question | Réponse |
| --- | --- | --- | --- | --- | --- |
| Q1 | B | Q6 | C | Q11 | D |
| Q2 | D | Q7 | D | Q12 | A |
| Q3 | C | Q8 | A | Q13 | C |
| Q4 | A | Q9 | C | Q14 | B |
| Q5 | B | Q10 | B | Q15 | D |

### 4.6 Corrigé justifié de chaque option

**Q1 – B.** A est une action de gestion : l’auditeur ne modifie pas le système et l’usage éventuel du compte serait alors masqué. C est une solution prématurée avant d’avoir compris la cause. D est une conclusion sans preuve. B recueille les faits (usage après départ) et évalue le processus.

**Q2 – D.** A et B combinent deux facteurs de connaissance. C est un seul facteur répété. D associe un facteur de connaissance et un facteur de possession.

**Q3 – C.** A est irréaliste et disproportionné ; B ignore le risque ; D compromet l’indépendance de l’auditeur. C est le contrôle compensatoire classique d’une petite structure.

**Q4 – A.** Le compte partagé empêche de savoir qui a agi. Les autres options ne sont pas le risque central de contrôle.

**Q5 – B.** Une preuve produite par l’audité peut être incomplète ou filtrée ; la signature (A) n’en prouve pas la complétude. C abandonne la preuve documentaire. D est inadéquat et risqué.

**Q6 – C.** L’arrivée (A) crée des droits, le départ (B) crée des comptes orphelins, le changement de mot de passe (D) n’affecte pas les droits. L’accumulation provient des mouvements.

**Q7 – D.** A, B et C dégradent la sécurité et la traçabilité. D applique responsabilité, protection du secret et restriction d’usage.

**Q8 – A.** B, C et D rendent l’usage incontrôlable. A concilie disponibilité en urgence et contrôle détectif.

**Q9 – C.** Les propriétaires savent qui a besoin de quoi. A réduit l’auditeur à un acteur du contrôle, ce qui nuit à son indépendance. B auto-évalue les droits qu’ils administrent. D ne connaît pas le besoin interne.

**Q10 – B.** Le SSO réduit les mots de passe (A est faux), n’exclut pas la journalisation (C) et s’intègre avec RBAC (D). La concentration du risque est le point d’attention.

**Q11 – D.** DAC : discrétionnaire. MAC : règles imposées par le système. RBAC : par rôles. ABAC : par attributs.

**Q12 – A.** B normalise un droit excessif ; C est hors sujet ; D conclut sans preuve (un droit excessif est un risque, pas une fraude avérée).

**Q13 – C.** A est faux (non révocable) ; B est faux (données sensibles dans de nombreuses lois) ; D est faux (FAR et FRR existent).

**Q14 – B.** Le test de détail avec échantillon fournit une preuve d’efficacité. A et D ne prouvent que l’existence ; C est une preuve verbale, la plus faible.

**Q15 – D.** Un contrôle compensatoire n’a de valeur que s’il est exécuté, indépendant et documenté. Le coût, l’ancienneté ou la longueur de la procédure ne mesurent pas son efficacité.

## 5. Évaluation, livrable, organisation, suivi et sources

### 5.1 Évaluation de fin de module (sur 100)

Répondez par écrit et envoyez vos réponses dans la conversation ; le corrigé et la notation détaillée vous seront donnés après votre envoi. Durée conseillée : 90 minutes. Seuil pédagogique : 70/100 (seuil interne à la formation, distinct du seuil officiel ISACA).

**Partie A – 10 questions à choix multiples (40 points, 4 points chacune).** Reprenez les questions Q1 à Q15 du QCM ci-dessus dont vous avez le moins mémorisé la réponse : choisissez-en 10 sans consulter la grille, puis indiquez-les avec vos réponses. (Pour un examen vraiment neuf, demandez-moi 10 nouvelles questions : « évaluation Module 18, partie A inédite ».)

**Partie B – Questions courtes (30 points, 3 × 10).**

1. Expliquez la différence entre authentification et autorisation, et donnez un exemple d’échec de chacune (10 points).
2. Décrivez trois tests d’audit permettant d’évaluer l’efficacité du processus de départ (leaver) et la preuve attendue pour chacun (10 points).
3. Une entreprise ne peut pas séparer les rôles de développement et de déploiement. Proposez deux contrôles compensatoires et précisez comment l’auditeur en vérifie l’exécution (10 points).

**Partie C – Mini-cas (30 points).** La société Atlas Distribution (400 salariés) utilise un ERP. Vous relevez : (1) 55 comptes actifs sans correspondance RH sur 470 comptes ; (2) un compte « erp\_batch » utilisé par 4 personnes pour lancer des traitements de nuit ; (3) pas de MFA pour les administrateurs ; (4) une revue des droits réalisée uniquement par le service informatique. Travail demandé : calculez le pourcentage de comptes sans correspondance (4 points) ; classez les constats par risque avec justification (10 points) ; rédigez deux recommandations structurées (critère, cause, effet, recommandation) (10 points) ; indiquez comment vous fiabiliseriez la liste des comptes (6 points).

### 5.2 Livrable professionnel : programme de travail d’audit IAM

Produisez un document de deux à trois pages contenant un programme de travail utilisable, selon le modèle suivant.

| Réf. | Objectif de contrôle | Risque | Test proposé | Preuve attendue | Taille de l’échantillon | Résultat |
| --- | --- | --- | --- | --- | --- | --- |
| IAM-01 | Les accès sont attribués sur demande approuvée | Droits non autorisés | Échantillon de créations de comptes rapproché des demandes | Demande, approbation, droits attribués | À définir selon le risque | À compléter |
| IAM-02 | Les comptes des partants sont désactivés à temps | Accès non autorisé d’anciens agents | Comparaison liste RH des départs et dates de désactivation | Extraction RH, extraction annuaire | Population complète si possible | À compléter |
| IAM-03 | Les droits privilégiés sont limités et suivis | Compromission totale | Revue de la liste des administrateurs et de l’usage du coffre-fort | Export des groupes, journaux PAM | Population complète | À compléter |
| IAM-04 | La séparation des tâches est respectée | Fraude, erreur | Analyse de la matrice de conflits sur les droits cumulés | Matrice SoD, extraction des droits | Population complète des utilisateurs de l’ERP | À compléter |
| IAM-05 | Les droits sont revus périodiquement | Accumulation de droits | Examen des revues, des signatures et du suivi des retraits | Rapports de revue signés | Dernières revues | À compléter |

Ajoutez une page de conclusion avec trois constats rédigés selon la structure critère, constat, cause, effet, recommandation.

### 5.3 Organisation de la semaine (10 heures)

| Bloc | Durée | Contenu |
| --- | --- | --- |
| Cours | 3 h | Sections 2.1 à 2.8 |
| Référentiels et vocabulaire | 2 h | Section 2.9 et tableau 4.1 |
| Cas pratiques | 2 h | Étude de cas SMN, TP1 à TP3 |
| QCM et exercices | 2 h | QCM de 15 questions, puis évaluation 5.1 |
| Synthèse | 1 h | Section 4.2, 4.3 et livrable 5.2 |

### 5.4 Suivi de progression

| Élément | État |
| --- | --- |
| Compétences acquises | À établir après votre évaluation |
| Compétences à renforcer | À établir après votre évaluation |
| Score et analyse des erreurs | Aucune réponse reçue pour le moment |
| Livrable (programme de travail IAM) | Non réalisé |
| Notions à réviser | Séparation des tâches, comptes privilégiés, fiabilité des extractions |
| Statut du module | **Non validé** (en attente d’évaluation ou de confirmation explicite) |
| Module suivant | Module 19 – Sécurité physique, réseaux, systèmes, cloud, chiffrement et architecture |

### 5.5 Bibliographie et sources officielles

- ISACA, *CISA Review Manual* (Domaine 5) et exigences de l’examen sur isaca.org.
- ISACA, COBIT 2019, domaine DSS05 (Managed Security Services).
- ISO/IEC 27001:2022 et ISO/IEC 27002:2022 (mesures de contrôle d’accès et d’identité).
- NIST SP 800-63 (Digital Identity Guidelines) et NIST SP 800-53 (familles AC et IA).
- CIS Critical Security Controls.
- COSO, Internal Control – Integrated Framework (2013).

*Les références sont citées de mémoire, sans vérification en ligne pour ce module ; vérifiez les éditions en vigueur. Les poids du Domaine 5 (26 %) proviennent de la description officielle de l’examen consultée précédemment.*
