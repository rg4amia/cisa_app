# Formation CISA – Semaine 20 – Module 20

Dec 18, 2026 · @Ben Ali Cherif

## 1. Statut, fiche pédagogique et introduction

**Statut : module non validé.** Aucune évaluation n’a encore été soumise ; le module ne sera déclaré validé qu’après correction de vos réponses ou confirmation explicite de votre part. Le seuil de 70/100 est un seuil pédagogique interne ; ce n’est pas le seuil officiel de réussite de l’ISACA (note mise à l’échelle de 200 à 800, réussite à 450).

### 1.1 Fiche pédagogique

| Rubrique | Contenu |
| --- | --- |
| Formation | CISA – ISACA, audit des systèmes d’information, niveau intermédiaire |
| Unité | Unité 5 – Protection des actifs informationnels (Domaine 5, 26 % de l’examen) |
| Module | Module 20 – Sécurité applicative, bases de données, API, vulnérabilités et développement sécurisé |
| Semaine | 20 sur 24 (10 h : 3 h cours, 2 h référentiels et vocabulaire, 2 h cas pratiques, 2 h QCM, 1 h synthèse) |
| Prérequis | Module 10 (cycle de développement et contrôles applicatifs), Modules 18 et 19 |
| Livrable | Programme de travail d’audit de la sécurité applicative et grille de priorisation des vulnérabilités |
| Évaluation | QCM de 15 questions + évaluation de fin de module sur 100 (seuil pédagogique 70/100) |

### 1.2 Objectifs d’apprentissage

À la fin du module, vous saurez :

1. Reconnaître les grandes familles de vulnérabilités applicatives (liste OWASP Top 10) et les contrôles qui y répondent.
2. Évaluer la sécurité d’une base de données : comptes, droits, chiffrement, masquage, journaux d’audit.
3. Auditer la sécurité d’une API : authentification, autorisation, validation, limitation de débit, inventaire.
4. Distinguer analyse de vulnérabilités, test d’intrusion et outils SAST, DAST, SCA, et exploiter un score CVSS avec discernement.
5. Évaluer un cycle de développement sécurisé (modélisation des menaces, revue de code, gestion des secrets, chaîne d’approvisionnement logicielle, DevSecOps).
6. Formuler des constats hiérarchisés par risque, avec preuves et recommandations.

### 1.3 Introduction : pourquoi ce sujet compte pour l’auditeur

Les applications sont le point de contact entre les données de l’organisation et le monde extérieur. Une grande partie des violations de données passent par une faille applicative, une API trop permissive ou une base de données insuffisamment protégée. L’auditeur CISA n’est pas un testeur d’intrusion : son rôle est de vérifier que l’organisation a mis en place un processus pour prévenir, détecter et corriger les vulnérabilités, et que ce processus produit des résultats probants.

Le module relie trois modules déjà vus : les contrôles applicatifs et le cycle de développement (Module 10), la gestion des changements (Module 11) et la gestion des accès (Module 18). À l’examen, les questions demandent souvent la **meilleure première action** ou le **contrôle le plus efficace** : privilégiez la prévention par conception (valider côté serveur, requêtes paramétrées, moindre privilège) plutôt que la détection tardive.

## 2. Cours théorique et référentiels

### 2.1 Les familles de vulnérabilités applicatives (OWASP Top 10)

L’OWASP (Open Worldwide Application Security Project) publie une liste des dix risques les plus répandus des applications web. La liste de l’édition 2021 est la plus connue ; vérifiez si une édition plus récente est parue avant de la citer.

| Risque | Idée | Contrôle principal |
| --- | --- | --- |
| A01 – Contrôle d’accès défaillant | Un utilisateur accède à des données ou fonctions non autorisées (par exemple en changeant un identifiant dans une requête) | Vérification des droits côté serveur à chaque requête, refus par défaut |
| A02 – Défaillances cryptographiques | Données sensibles non ou mal protégées | Chiffrement au repos et en transit, gestion des clés |
| A03 – Injection | Des données saisies sont interprétées comme des commandes (SQL, système, scripts) | Requêtes paramétrées, validation et encodage |
| A04 – Conception non sécurisée | Absence de sécurité dès la conception | Modélisation des menaces, exigences de sécurité |
| A05 – Mauvaise configuration de sécurité | Paramètres par défaut, services inutiles, messages d’erreur trop bavards | Durcissement, revue de configuration |
| A06 – Composants vulnérables et obsolètes | Bibliothèques tierces non corrigées | Inventaire des composants (SCA), mise à jour |
| A07 – Défaillances d’identification et d’authentification | Mots de passe faibles, sessions mal gérées | MFA, gestion de session sécurisée |
| A08 – Défaillances d’intégrité des logiciels et des données | Mises à jour ou pipelines non vérifiés | Signature, contrôle de la chaîne de livraison |
| A09 – Défaillances de journalisation et de supervision | Attaques non détectées | Journaux utiles, alertes, revue |
| A10 – Falsification de requête côté serveur (SSRF) | Le serveur est amené à appeler des ressources internes | Liste d’autorisation des destinations, segmentation |

**Principe d’audit.** L’auditeur ne cherche pas à retrouver chaque faille : il vérifie que l’organisation a un processus qui couvre ces familles (exigences, formation, revue, tests) et que les résultats sont suivis jusqu’à la correction.

### 2.2 Sécurité des bases de données

| Thème | Pratique attendue | Preuve d’audit |
| --- | --- | --- |
| Comptes et droits | Comptes nominatifs, moindre privilège, comptes applicatifs sans connexion interactive, comptes par défaut supprimés | Liste des comptes et des rôles, paramètres du système de gestion de base de données (SGBD) |
| Administrateurs de base de données (DBA) | Accès privilégié encadré, activités journalisées hors de leur contrôle | Journaux d’audit centralisés, revue indépendante |
| Chiffrement | Chiffrement des données au repos (TDE, colonnes sensibles), en transit | Paramètres, gestion des clés |
| Masquage et anonymisation | Données de test masquées ou synthétiques | Procédure de production des jeux de test |
| Journalisation | Accès aux tables sensibles, modifications de schéma, échecs de connexion | Paramètres d’audit, extraits |
| Correctifs et configuration | Versions supportées, durcissement | Rapports de conformité |
| Sauvegarde et restauration | Sauvegardes chiffrées et testées (Module 14) | Journaux de tests de restauration |
| Accès direct | Modifications de données en production par des canaux contrôlés (demande approuvée, double validation) | Registre des interventions directes |

### 2.3 Sécurité des API

Une interface de programmation (API) expose des fonctions et des données à d’autres systèmes ou applications. Elle est souvent plus exposée que l’interface visible, et elle multiplie les points d’entrée.

- **Inventaire** : connaître toutes les API (y compris anciennes versions et API non documentées, dites « fantômes »).
- **Authentification** : jetons (OAuth 2.0, OpenID Connect), clés d’API protégées, expiration et révocation.
- **Autorisation** : vérification au niveau de l’objet (cet utilisateur peut-il voir *cet* enregistrement ?) et au niveau de la fonction, côté serveur.
- **Validation** des entrées selon un schéma ; limitation du débit (rate limiting) et quotas contre les abus.
- **Minimisation des données** renvoyées (ne pas renvoyer plus que nécessaire).
- **Passerelle d’API** : point central d’authentification, de journalisation et de filtrage.
- **Journalisation et supervision** des appels, détection d’usages anormaux.
- **Tests** : l’API fait partie du périmètre des tests de sécurité (point souvent oublié).

### 2.4 Gestion des vulnérabilités

| Élément | Description |
| --- | --- |
| CVE (Common Vulnerabilities and Exposures) | Identifiant public d’une vulnérabilité connue |
| CWE (Common Weakness Enumeration) | Catalogue des types de faiblesses de conception ou de code |
| CVSS (Common Vulnerability Scoring System) | Score de gravité de 0 à 10 : 0,1 à 3,9 faible ; 4,0 à 6,9 moyenne ; 7,0 à 8,9 élevée ; 9,0 à 10,0 critique |
| Analyse de vulnérabilités | Outil automatisé qui repère des vulnérabilités connues, avec des faux positifs possibles |
| Test d’intrusion | Tentative autorisée et encadrée d’exploiter des failles, par un testeur qualifié, pour démontrer l’impact |
| Programme de prime aux bogues | Des chercheurs externes signalent des failles selon des règles définies |

**CVSS n’est pas le risque.** Le score mesure la gravité technique ; le risque dépend aussi de l’exposition (Internet ou interne), de l’exploitation connue, de la criticité de l’actif et des contrôles en place. L’auditeur vérifie que l’organisation priorise sur cette base et fixe des délais de correction par niveau de gravité (par exemple critique : jours ; élevée : semaines), avec une procédure d’exception formelle approuvée par le propriétaire du risque.

### 2.5 Types de tests de sécurité applicative

| Type | Principe | Moment | Limites |
| --- | --- | --- | --- |
| SAST (Static Application Security Testing) | Analyse du code source sans l’exécuter | Très tôt, dans le pipeline | Faux positifs, ne voit pas l’exécution |
| DAST (Dynamic Application Security Testing) | Test de l’application en fonctionnement, de l’extérieur | Pré-production | Couverture limitée, ne voit pas le code |
| IAST (Interactive) | Instrumentation pendant les tests | Tests fonctionnels | Mise en œuvre spécifique |
| SCA (Software Composition Analysis) | Inventaire des bibliothèques tierces et de leurs vulnérabilités et licences | En continu | Dépend de la base de vulnérabilités |
| Revue de code | Examen humain, notamment des zones sensibles | Avant fusion | Coûteuse, dépend de la compétence |
| Test d’intrusion | Exploitation encadrée | Avant mise en production et périodiquement | Photographie à un instant donné |

L’auditeur vérifie le **périmètre** (les API et les composants exposés sont-ils inclus ?), l’**indépendance et la compétence** de l’équipe, l’**autorisation écrite** préalable, le **suivi des résultats** et l**e nouveau test (retest)** après correction.

### 2.6 Développement sécurisé et DevSecOps

1. **Exigences de sécurité** dès le cadrage (confidentialité, authentification, journalisation).
2. **Modélisation des menaces** pendant la conception (par exemple méthode STRIDE : usurpation, altération, répudiation, divulgation d’information, déni de service, élévation de privilèges).
3. **Standards de codage sécurisé et formation** des développeurs.
4. **Contrôles automatisés dans le pipeline** d’intégration et de livraison continues (CI/CD) : SAST, SCA, détection de secrets, analyse des images de conteneurs (approche « décaler vers la gauche », shift left).
5. **Gestion des secrets** : aucun mot de passe, jeton ou clé dans le code ni dans les dépôts ; coffre-fort, rotation, révocation des secrets exposés.
6. **Séparation des environnements** (développement, test, production) et des rôles ; mise en production par un processus de changement approuvé (Module 11).
7. **Données de test** masquées, anonymisées ou synthétiques.
8. **Chaîne d’approvisionnement logicielle** : inventaire des composants (nomenclature logicielle, SBOM), provenance, signature des livrables.
9. **Exploitation** : journalisation applicative, supervision, correctifs, plan de réponse aux incidents.

### 2.7 Démarche d’audit de la sécurité applicative

| Étape | Action de l’auditeur | Preuve type |
| --- | --- | --- |
| 1. Comprendre | Identifier les applications critiques, leur exposition, les données traitées | Inventaire applicatif, classification (Module 17) |
| 2. Évaluer le processus | Existence de normes de développement sécurisé, de tests, de gestion des vulnérabilités | Politiques, rapports d’outils |
| 3. Tester | Échantillon de livraisons : tests de sécurité réalisés avant mise en production ? vulnérabilités critiques corrigées dans le délai ? | Tickets, rapports de scan, journaux de pipeline |
| 4. Examiner les bases et les API | Droits, journaux, chiffrement, couverture des tests | Configurations, extractions |
| 5. Conclure | Mesurer les écarts, prioriser selon le risque, recommander | Constats structurés |

### 2.8 Référentiels applicables

| Référentiel | Apport | Applicabilité |
| --- | --- | --- |
| OWASP Top 10 | Sensibilisation aux risques web | Volontaire, très répandu |
| OWASP ASVS | Exigences de vérification de la sécurité applicative par niveaux | Volontaire |
| OWASP SAMM | Modèle de maturité du développement sécurisé | Volontaire |
| NIST SP 800-218 (SSDF) | Pratiques de développement logiciel sécurisé | Volontaire, exigé dans certains contextes publics américains |
| ISO/IEC 27034 | Sécurité des applications | Volontaire |
| ISO/IEC 27002:2022 | Mesures sur le codage sécurisé, les tests de sécurité, la séparation des environnements | Complément de 27001 |
| COBIT 2019 (BAI03, BAI06, DSS05) | Solutions, changements, services de sécurité | Gouvernance TI |
| CVSS (FIRST), CVE et CWE (MITRE) | Langage commun des vulnérabilités | Usage mondial |
| PCI DSS | Exigences de sécurité pour les données de cartes de paiement, dont le développement sécurisé | Obligatoire contractuellement pour les entités concernées |

*Numéros et éditions cités de mémoire : vérifiez les versions en vigueur avant tout usage professionnel.*

## 3. Exemples, étude de cas et travaux pratiques

### 3.1 Exemples professionnels réalistes

**Exemple A – Identifiant modifiable.** Dans une application de suivi de commandes, l’URL contient le numéro de commande. Un client qui modifie ce numéro voit la commande d’un autre. La faille ne vient pas d’un manque de chiffrement mais d’un contrôle d’accès absent côté serveur. L’auditeur demande les exigences de sécurité de l’application, les tests réalisés et le résultat du dernier test d’intrusion.

**Exemple B – Secret dans le code.** Un développeur a enregistré un mot de passe de base de données dans un fichier de configuration commité dans le dépôt, accessible à 80 personnes. Le retrait du fichier ne suffit pas : l’historique conserve le secret. Mesures : considérer le secret comme compromis et le renouveler, mettre en place un coffre-fort et une détection automatique de secrets dans le pipeline.

**Exemple C – Composant obsolète.** Une bibliothèque de journalisation embarquée dans quinze applications présente une vulnérabilité critique publique. L’organisation n’a pas d’inventaire des composants et ne sait pas quelles applications sont touchées. Contrôle manquant : analyse de composition logicielle (SCA) et nomenclature logicielle (SBOM).

### 3.2 Étude de cas : FinSahel Pay

**Contexte.** FinSahel Pay est une entreprise de paiement mobile de 250 salariés et 2,4 millions de clients. Son application mobile utilise des API hébergées dans le cloud. Le conseil d’administration demande une assurance sur la sécurité avant une levée de fonds. Vous êtes auditeur interne.

**Faits relevés :**

1. Le dernier test d’intrusion, annuel, a couvert le site web mais pas les API.
2. L’analyse de vulnérabilités du trimestre liste 312 vulnérabilités dont 18 critiques et 74 élevées. La politique impose la correction des critiques sous 15 jours ; 11 des 18 dépassent ce délai, sans exception formelle.
3. Lors d’un test autorisé par la direction, un auditeur a constaté qu’un utilisateur connecté peut consulter les transactions d’un autre en modifiant l’identifiant dans la requête de l’API de production.
4. Le moteur de recherche de l’application construit ses requêtes SQL par concaténation de texte saisi.
5. Des identifiants de la base de production figurent dans le dépôt de code, accessible à 35 développeurs et 12 prestataires.
6. L’environnement de test contient une copie de la base de production non masquée (2,4 millions d’enregistrements).
7. Les DBA ont le droit de modifier et de supprimer les journaux d’audit de la base.

**Questions :**

1. Quelle est la première action de l’auditeur ?
2. Classez les constats par priorité de risque.
3. Calculez les indicateurs de délai de correction et de gravité.
4. Quelles causes communes expliquent ces constats ?
5. Quelles recommandations formuler, et à qui ?

**Corrigé détaillé :**

**Q1 – Première action.** Le point 3 décrit une faille présente en production, exploitable par tout client et touchant des données financières. L’auditeur **escalade immédiatement** à la direction et au responsable de la sécurité, sans attendre le rapport final, en conservant la preuve (date, requête, résultat, limites du test). La direction décide des mesures de contrôle et de l’éventuelle notification ; l’auditeur ne corrige pas la faille et ne poursuit pas de tests intrusifs en dehors du périmètre autorisé.

**Q2 – Classement.**

| Rang | Constat | Justification |
| --- | --- | --- |
| 1 | Accès à des transactions d’autres clients via l’API (3) | Exposition en production, impact immédiat sur 2,4 millions de clients |
| 2 | Injection SQL potentielle dans la recherche (4) | Risque d’extraction ou de modification massive de données |
| 3 | Identifiants de production dans le dépôt (5) | Accès direct à la base pour de nombreuses personnes, dont des externes |
| 4 | Copie de production non masquée en test (6) | Exposition de données réelles hors de l’environnement protégé |
| 5 | Vulnérabilités critiques hors délai (2) | Processus de correction défaillant, sans exception approuvée |
| 6 | DBA pouvant modifier les journaux (7) | Perte de fiabilité de la preuve et de l’imputabilité |
| 7 | Tests d’intrusion sans les API (1) | Cause de la non-détection des constats 3 et 4 |

Le point 1 est une cause racine ; son rang de risque immédiat est inférieur aux failles déjà exploitables.

**Q3 – Indicateurs.** Délai : 11 ÷ 18 ≈ 61,1 % des vulnérabilités critiques dépassent le délai. Gravité : 18 + 74 = 92 vulnérabilités critiques ou élevées sur 312, soit environ 29,5 %. Ces taux décrivent la photographie du trimestre ; l’auditeur compare aux trimestres précédents (tendance) et regarde l’exposition (Internet ou interne) avant de conclure sur le risque.

**Q4 – Causes communes.** Absence d’exigences de sécurité et de formation au codage sécurisé (points 3 et 4), pas de contrôles automatisés dans le pipeline (SAST, détection de secrets), périmètre de test incomplet (point 1), gouvernance des exceptions absente (point 2) et séparation des rôles insuffisante autour de la base (points 6 et 7).

**Q5 – Recommandations.**

- *Immédiat (direction et responsable de la sécurité)* : corriger l’autorisation côté serveur, analyser les journaux pour détecter des accès anormaux passés, renouveler les identifiants exposés.
- *Court terme* : requêtes paramétrées dans la recherche ; masquer les données de test ; envoyer les journaux d’audit de la base vers un système centralisé hors du contrôle des DBA ; établir une procédure d’exception avec approbation du propriétaire du risque.
- *Moyen terme* : modélisation des menaces et exigences de sécurité dans le cycle de développement ; SAST, SCA et détection de secrets dans le pipeline ; inclure les API dans le périmètre des tests d’intrusion ; indicateurs de délai de correction suivis par la direction.

### 3.3 Travaux pratiques (en laboratoire, sur applications volontairement vulnérables installées localement)

**TP1 – Requête concaténée ou paramétrée (Python, base en mémoire).** Sur votre propre ordinateur, exécutez ce script, qui ne touche aucune donnée réelle :

```python
import sqlite3
con = sqlite3.connect(":memory:")
con.execute("create table users(name text, role text)")
con.execute("insert into users values ('alice','admin'), ('bob','user')")
saisie = "x' OR '1'='1"
# Version vulnérable : concaténation
print(con.execute("select * from users where name='" + saisie + "'").fetchall())
# Version sûre : requête paramétrée
print(con.execute("select * from users where name=?", (saisie,)).fetchall())
```

Expliquez en cinq lignes pourquoi les deux résultats diffèrent et quel contrôle un auditeur demanderait.

**TP2 – Observation d’un contrôle d’accès défaillant dans un laboratoire.** Installez en local une application volontairement vulnérable conçue pour l’apprentissage (par exemple OWASP Juice Shop dans un conteneur sur votre propre machine). Identifiez une fonction où un identifiant est modifiable, documentez la requête et le résultat, puis rédigez un constat (critère, constat, cause, effet, recommandation). N’exécutez jamais ce type de test sur une application dont vous n’êtes pas propriétaire sans autorisation écrite.

**TP3 – Grille de priorisation des vulnérabilités.** Créez un tableau de 12 vulnérabilités fictives avec : score CVSS, exposition (Internet ou interne), exploitation connue (oui ou non), criticité de l’actif (1 à 3), contrôles existants. Définissez une règle de priorité (par exemple P1 : exposition Internet et exploitation connue) et justifiez pourquoi une vulnérabilité de score 7,5 peut passer avant une autre de 9,1.

## 4. Vocabulaire, synthèse et QCM

### 4.1 Vocabulaire bilingue

| Français | Anglais (CISA) |
| --- | --- |
| Contrôle d’accès défaillant | Broken access control |
| Injection | Injection |
| Requête paramétrée (préparée) | Parameterized (prepared) statement |
| Validation des entrées | Input validation |
| Analyse statique du code | Static Application Security Testing (SAST) |
| Analyse dynamique | Dynamic Application Security Testing (DAST) |
| Analyse de composition logicielle | Software Composition Analysis (SCA) |
| Nomenclature logicielle | Software Bill of Materials (SBOM) |
| Test d’intrusion | Penetration test |
| Analyse de vulnérabilités | Vulnerability scan / assessment |
| Modélisation des menaces | Threat modeling |
| Revue de code | Code review |
| Gestion des secrets | Secrets management |
| Interface de programmation | Application Programming Interface (API) |
| Limitation de débit | Rate limiting |
| Passerelle d’API | API gateway |
| Masquage de données | Data masking |
| Données de test synthétiques | Synthetic test data |
| Décaler vers la gauche | Shift left |
| Exception formelle (acceptation du risque) | Risk acceptance / formal exception |
| Chiffrement transparent de base de données | Transparent Data Encryption (TDE) |

### 4.2 À retenir pour l’examen

- La sécurité se prévient par conception : validation côté serveur, requêtes paramétrées, moindre privilège, autorisation à chaque requête.
- Un pare-feu applicatif ou un message d’erreur masqué ne corrige pas une faille de code.
- SAST analyse le code ; DAST teste l’application en fonctionnement ; SCA inventorie les composants tiers.
- Un scan identifie des vulnérabilités connues ; un test d’intrusion encadré en démontre l’exploitation.
- CVSS mesure la gravité technique, pas le risque : tenir compte de l’exposition, de l’exploitation connue et de la criticité de l’actif.
- Les secrets ne doivent jamais être dans le code ; un secret exposé est renouvelé.
- Les données de test sont masquées ou synthétiques.
- Les journaux d’audit de la base doivent être hors du contrôle de ceux qu’ils surveillent.
- Les API font partie du périmètre des tests de sécurité.
- Un délai dépassé sans exception formelle est un écart de gouvernance, pas seulement un retard technique.

### 4.3 Pièges fréquents

- Choisir un contrôle détectif (surveillance) alors que la question appelle une correction à la source.
- Confondre score élevé et risque élevé pour l’organisation.
- Penser que HTTPS suffit à protéger une API.
- Croire que l’auditeur doit corriger ou exploiter la faille ; il constate, escalade et recommande.
- Oublier la dimension de gouvernance (exceptions, délais, propriétaire du risque).

### 4.4 QCM de 15 questions (une seule meilleure réponse)

**Q1.** Un utilisateur modifie l’identifiant dans l’URL et consulte la commande d’un autre client. De quel type de faille s’agit-il ?

- A. Une injection.
- B. Un contrôle d’accès défaillant.
- C. Une mauvaise configuration réseau.
- D. Une journalisation insuffisante.

**Q2.** Quelle mesure est la plus efficace contre les injections SQL ?

- A. Masquer les messages d’erreur.
- B. Installer uniquement un pare-feu applicatif.
- C. Limiter la longueur des champs de saisie.
- D. Utiliser des requêtes paramétrées et valider les entrées côté serveur.

**Q3.** Que fait un outil SAST ?

- A. Il teste l’application en fonctionnement depuis l’extérieur.
- B. Il identifie les bibliothèques tierces vulnérables.
- C. Il analyse le code source sans exécuter l’application.
- D. Il vérifie la configuration du réseau.

**Q4.** À quoi sert une analyse de composition logicielle (SCA) ?

- A. À identifier les composants tiers vulnérables et leurs licences.
- B. À mesurer la charge supportée par l’application.
- C. À chiffrer la base de données.
- D. À gérer les comptes des utilisateurs.

**Q5.** L’auditeur découvre un mot de passe de base de données dans un dépôt de code partagé. Quelle recommandation est la meilleure ?

- A. Restreindre l’accès à un seul développeur et conserver le mot de passe.
- B. Renouveler le secret exposé, utiliser un coffre-fort de secrets et détecter automatiquement les secrets dans le pipeline.
- C. Renommer le dépôt.
- D. Chiffrer le disque du poste du développeur.

**Q6.** Que faut-il faire des données de production pour alimenter un environnement de test ?

- A. Les copier telles quelles, c’est plus rapide.
- B. Les copier, si les testeurs sont de confiance.
- C. Les masquer ou les anonymiser, ou utiliser des données synthétiques.
- D. Supprimer les tests.

**Q7.** Une vulnérabilité a un score CVSS de base de 9,8. Quelle est sa gravité qualitative ?

- A. Faible.
- B. Moyenne.
- C. Élevée.
- D. Critique.

**Q8.** Les DBA peuvent supprimer les journaux d’audit de la base. Quel contrôle est le plus approprié ?

- A. Envoyer les journaux vers un système centralisé hors du contrôle des DBA, avec revue indépendante.
- B. Donner aussi ce droit aux développeurs.
- C. Désactiver la journalisation pour éviter les conflits.
- D. Archiver les journaux sur le même serveur.

**Q9.** Quel contrôle est essentiel pour qu’un client authentifié ne puisse pas accéder aux données d’un autre via une API ?

- A. Le seul usage de HTTPS.
- B. Stocker une clé secrète dans l’application mobile.
- C. Vérifier côté serveur, à chaque requête, l’autorisation au niveau de l’objet et de la fonction.
- D. Garder la documentation de l’API confidentielle.

**Q10.** Le test d’intrusion annuel couvre le site web mais pas les API exposées. Que conclut l’auditeur ?

- A. La couverture est satisfaisante.
- B. La couverture est insuffisante : le périmètre doit inclure les API et composants exposés selon le risque.
- C. Le test d’intrusion est inutile.
- D. Il n’existe aucune vulnérabilité sur les API.

**Q11.** Quelle pratique correspond à une approche DevSecOps ?

- A. Effectuer les tests de sécurité uniquement après la mise en production.
- B. Séparer entièrement l’équipe de sécurité de celle de développement.
- C. Supprimer les revues de code pour gagner du temps.
- D. Intégrer des contrôles automatisés (SAST, SCA, détection de secrets) dans le pipeline dès le début.

**Q12.** Quand la modélisation des menaces est-elle la plus utile ?

- A. Pendant la conception, avant le développement.
- B. Après la mise en production.
- C. Uniquement après un incident.
- D. Elle n’est jamais nécessaire.

**Q13.** Des vulnérabilités critiques dépassent le délai de correction, l’équipe invoquant des contraintes de livraison. Que doit vérifier l’auditeur en premier lieu ?

- A. Qu’il faut accepter le retard.
- B. Qu’il faut retirer ces vulnérabilités du rapport.
- C. L’existence d’une exception formelle approuvée par le propriétaire du risque, avec mesures compensatoires et échéance.
- D. Qu’il faut corriger lui-même les vulnérabilités.

**Q14.** Quelle est la différence principale entre un scan de vulnérabilités et un test d’intrusion ?

- A. Il n’y en a aucune.
- B. Le scan, automatisé, repère des vulnérabilités connues ; le test d’intrusion, mené par un testeur qualifié dans un périmètre autorisé, tente de les exploiter pour démontrer l’impact.
- C. Le test d’intrusion est toujours entièrement automatique.
- D. Le scan exige d’exploiter les failles.

**Q15.** Quelle organisation des environnements est la plus appropriée ?

- A. Développement et production sur le même serveur.
- B. Droits d’écriture en production pour tous les développeurs.
- C. Déploiement depuis le poste du développeur.
- D. Environnements séparés, avec mise en production par une équipe indépendante via un changement approuvé.

### 4.5 Grille de réponses (à consulter après avoir répondu)

| Question | Réponse | Question | Réponse | Question | Réponse |
| --- | --- | --- | --- | --- | --- |
| Q1 | B | Q6 | C | Q11 | D |
| Q2 | D | Q7 | D | Q12 | A |
| Q3 | C | Q8 | A | Q13 | C |
| Q4 | A | Q9 | C | Q14 | B |
| Q5 | B | Q10 | B | Q15 | D |

### 4.6 Corrigé justifié de chaque option

**Q1 – B.** L’utilisateur accède à une ressource qui ne lui est pas destinée : c’est le contrôle d’accès. A concerne l’interprétation de saisies comme commandes ; C et D ne décrivent pas la faille.

**Q2 – D.** La requête paramétrée sépare le code de la donnée. A et C ne corrigent pas la cause ; B est une protection complémentaire, non une correction de la faille.

**Q3 – C.** A décrit le DAST ; B le SCA ; D n’est pas l’objet d’un outil applicatif.

**Q4 – A.** Le SCA inventorie les composants tiers. B concerne les tests de charge ; C et D sont sans rapport.

**Q5 – B.** Un secret exposé est considéré compromis : il faut le renouveler, éviter la récidive par un coffre et une détection. A conserve le secret exposé ; C est inefficace ; D ne traite pas le dépôt.

**Q6 – C.** Copier des données réelles non masquées dans un environnement moins protégé augmente l’exposition (A et B). D n’est pas une solution.

**Q7 – D.** 9,0 à 10,0 correspond à critique. 0,1 à 3,9 faible ; 4,0 à 6,9 moyenne ; 7,0 à 8,9 élevée.

**Q8 – A.** La preuve doit être hors de portée de ceux qu’elle surveille. B élargit le risque ; C supprime la détection ; D laisse les journaux sous contrôle des DBA.

**Q9 – C.** HTTPS protège le transport mais pas l’autorisation (A) ; une clé dans l’application mobile peut être extraite (B) ; cacher la documentation n’est pas un contrôle (D).

**Q10 – B.** Le périmètre doit refléter l’exposition réelle. A est faux ; C est faux ; D est une conclusion sans test.

**Q11 – D.** DevSecOps intègre la sécurité tôt et en continu. A est trop tardif, B isole, C supprime un contrôle.

**Q12 – A.** Les décisions de conception sont les moins chères à corriger. B et C sont tardifs ; D est faux.

**Q13 – C.** Le retard peut être toléré seulement s’il fait l’objet d’une exception approuvée par le propriétaire du risque, avec mesures compensatoires. A légitime l’écart ; B porte atteinte à l’intégrité de l’audit ; D n’est pas le rôle de l’auditeur.

**Q14 – B.** A est faux ; C est faux (un testeur qualifié est requis) ; D inverse les rôles.

**Q15 – D.** La séparation des environnements et des rôles réduit les risques de fraude, d’erreur et de contournement. A, B et C les augmentent.

## 5. Évaluation, livrable, organisation, suivi et sources

### 5.1 Évaluation de fin de module (sur 100)

Répondez par écrit et envoyez vos réponses dans la conversation ; le corrigé et la notation détaillée vous seront donnés après votre envoi. Durée conseillée : 90 minutes. Seuil pédagogique : 70/100 (seuil interne, distinct du seuil officiel ISACA).

**Partie A – 10 questions à choix multiples (40 points, 4 points chacune).** Choisissez 10 questions parmi Q1 à Q15 sans consulter la grille et indiquez vos réponses. Pour des questions inédites, demandez : « évaluation Module 20, partie A inédite ».

**Partie B – Questions courtes (30 points, 3 × 10).**

1. Expliquez la différence entre SAST, DAST et SCA et précisez à quel moment du cycle de développement chacun intervient (10 points).
2. Pourquoi un score CVSS élevé ne suffit-il pas à définir la priorité de correction ? Citez quatre facteurs complémentaires (10 points).
3. Décrivez cinq contrôles que vous vérifieriez pour la sécurité d’une API publique et la preuve attendue pour chacun (10 points).

**Partie C – Mini-cas (30 points).** L’assureur Kora (600 salariés) présente : (1) 45 API en production dont 12 ne figurent pas dans l’inventaire ; (2) 20 vulnérabilités critiques, dont 14 corrigées dans le délai de 15 jours ; (3) un fichier de configuration contenant des identifiants de base de données dans le dépôt de code ; (4) des jeux de test issus de la production sans masquage. Travail demandé : calculez la part d’API hors inventaire et le taux de respect du délai, puis le nombre de corrections supplémentaires nécessaires pour atteindre 90 % (8 points) ; classez les constats par risque en justifiant (8 points) ; rédigez deux recommandations structurées (critère, cause, effet, recommandation) (10 points) ; indiquez deux tests de détail pour vérifier la correction (4 points).

### 5.2 Livrable professionnel : programme de travail et grille de priorisation

Produisez (a) un programme de travail d’audit de la sécurité applicative et (b) une grille de priorisation des vulnérabilités, selon le modèle suivant.

| Réf. | Objectif de contrôle | Risque | Test proposé | Preuve attendue | Résultat |
| --- | --- | --- | --- | --- | --- |
| APP-01 | Les exigences de sécurité sont définies dès la conception | Conception non sécurisée | Examen des exigences et de la modélisation des menaces de trois projets | Documents de conception, comptes rendus | À compléter |
| APP-02 | Les tests de sécurité précèdent la mise en production | Livraison de code vulnérable | Échantillon de livraisons rapproché des rapports SAST, DAST et SCA | Rapports, tickets de changement | À compléter |
| APP-03 | Les vulnérabilités sont corrigées dans les délais | Exploitation de failles connues | Analyse des délais de correction par gravité, des exceptions | Extraction de l’outil de suivi | À compléter |
| APP-04 | Les secrets sont gérés hors du code | Accès non autorisé aux systèmes | Analyse des dépôts et du pipeline | Rapport de détection de secrets, configuration du coffre | À compléter |
| APP-05 | Les API sont inventoriées, authentifiées et testées | API non protégées | Rapprochement inventaire et trafic de la passerelle | Inventaire, journaux de la passerelle | À compléter |
| APP-06 | Les journaux d’audit de la base sont protégés | Altération de la preuve | Examen des droits sur les journaux et de leur centralisation | Paramètres, droits | À compléter |

La grille de priorisation reprend le TP3 et fixe, pour chaque niveau de priorité (P1 à P4), un délai de correction cible et le niveau d’approbation requis pour une exception.

### 5.3 Organisation de la semaine (10 heures)

| Bloc | Durée | Contenu |
| --- | --- | --- |
| Cours | 3 h | Sections 2.1 à 2.7 |
| Référentiels et vocabulaire | 2 h | Section 2.8 et tableau 4.1 |
| Cas pratiques | 2 h | Étude de cas FinSahel Pay, TP1 à TP3 |
| QCM et exercices | 2 h | QCM de 15 questions, puis évaluation 5.1 |
| Synthèse | 1 h | Sections 4.2 et 4.3, livrable 5.2 |

### 5.4 Suivi de progression

| Élément | État |
| --- | --- |
| Compétences acquises | À établir après votre évaluation |
| Compétences à renforcer | À établir après votre évaluation |
| Score et analyse des erreurs | Aucune réponse reçue pour le moment |
| Livrable (programme de travail et grille) | Non réalisé |
| Notions à réviser | Priorisation au-delà du score CVSS, gestion des secrets, étendue des tests |
| Statut du module | **Non validé** (en attente d’évaluation ou de confirmation explicite) |
| Module suivant | Module 21 – Journalisation, surveillance, détection, réponse aux incidents, sensibilisation et gestion des menaces (clôture de l’Unité 5) |

### 5.5 Bibliographie et sources officielles

- ISACA, *CISA Review Manual* (Domaine 5) et exigences de l’examen sur isaca.org.
- OWASP : Top 10, ASVS, SAMM (owasp.org).
- NIST SP 800-218 (Secure Software Development Framework).
- ISO/IEC 27034 ; ISO/IEC 27002:2022.
- FIRST (CVSS) ; MITRE (CVE, CWE).
- PCI Security Standards Council, PCI DSS.

*Les références sont citées de mémoire, sans vérification en ligne pour ce module ; vérifiez les éditions en vigueur. Le poids du Domaine 5 (26 %) provient de la description officielle de l’examen consultée précédemment.*
