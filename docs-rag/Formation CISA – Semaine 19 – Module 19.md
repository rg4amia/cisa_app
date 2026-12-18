# Formation CISA – Semaine 19 – Module 19

Dec 18, 2026 · @Ben Ali Cherif

## 1. Statut, fiche pédagogique et introduction

**Statut : module non validé.** Aucune évaluation n’a encore été soumise ; le module ne sera déclaré validé qu’après correction de vos réponses ou confirmation explicite de votre part. Le seuil de 70/100 est un seuil pédagogique interne ; ce n’est pas le seuil officiel de réussite de l’ISACA (note mise à l’échelle de 200 à 800, réussite à 450).

### 1.1 Fiche pédagogique

| Rubrique | Contenu |
| --- | --- |
| Formation | CISA – ISACA, audit des systèmes d’information, niveau intermédiaire |
| Unité | Unité 5 – Protection des actifs informationnels (Domaine 5, 26 % de l’examen) |
| Module | Module 19 – Sécurité physique, réseaux, systèmes, cloud, chiffrement et architecture de sécurité |
| Semaine | 19 sur 24 (10 h : 3 h cours, 2 h référentiels et vocabulaire, 2 h cas pratiques, 2 h QCM, 1 h synthèse) |
| Prérequis | Modules 17 et 18 (classification, IAM) |
| Livrable | Liste de contrôle d’audit de l’infrastructure et fiche d’évaluation d’un fournisseur cloud |
| Évaluation | QCM de 15 questions + évaluation de fin de module sur 100 (seuil pédagogique 70/100) |

### 1.2 Objectifs d’apprentissage

À la fin du module, vous saurez :

1. Auditer les protections physiques et environnementales d’un centre de données ou d’un local technique.
2. Évaluer la segmentation, le filtrage et la supervision d’un réseau (pare-feu, DMZ, VPN, IDS/IPS, sans-fil).
3. Contrôler le durcissement, la gestion des correctifs et la protection des postes et serveurs.
4. Appliquer le modèle de responsabilité partagée à l’audit d’un environnement cloud.
5. Expliquer le chiffrement symétrique et asymétrique, le hachage, la signature, l’infrastructure à clés publiques (PKI) et la gestion des clés.
6. Juger une architecture de sécurité selon la défense en profondeur et le principe zéro confiance.

### 1.3 Introduction : pourquoi ce sujet compte pour l’auditeur

Les mesures d’infrastructure constituent les couches sur lesquelles reposent les applications et les données. Une faille de sécurité physique, un réseau à plat, un serveur non corrigé ou une clé de chiffrement mal protégée peuvent annuler les contrôles applicatifs les plus soignés. Au CISA, ces sujets sont abordés sous l’angle de l’évaluation : l’auditeur ne paramètre pas un pare-feu, il vérifie que la conception répond au risque, que la configuration correspond à la politique et que des preuves de fonctionnement existent.

Le module insiste sur les raisonnements de type « meilleure réponse » : face à plusieurs mesures techniquement valables, la réponse attendue est celle qui répond le mieux au risque identifié, de façon proportionnée et prouvable.

## 2. Cours théorique et référentiels

### 2.1 Sécurité physique et environnementale

L’objectif est d’empêcher l’accès non autorisé aux équipements et de préserver leur fonctionnement face aux aléas (incendie, eau, électricité, chaleur). Les mesures s’organisent en **zones** de sécurité successives : périmètre du site, bâtiment, zone technique, salle serveurs, baie.

| Famille | Mesures usuelles | Points de contrôle de l’auditeur |
| --- | --- | --- |
| Accès | Badges, biométrie, sas, gardiennage, vidéosurveillance | Liste des personnes autorisées, revue périodique, journaux d’accès, gestion des visiteurs accompagnés, retrait des badges des partants |
| Incendie | Détection précoce, extinction par gaz propre, portes coupe-feu | Maintenance et tests documentés, plan d’évacuation, formation du personnel |
| Électricité | Onduleurs (UPS), groupe électrogène, double alimentation | Tests de bascule, autonomie, entretien, niveau de carburant |
| Climatisation | Redondance, surveillance de température et d’humidité | Alertes, historique, contrats de maintenance |
| Eau et environnement | Détecteurs d’eau, évitement des canalisations, site hors zone inondable | Analyse de risque d’implantation, plans d’équipement |
| Matériel et supports | Inventaire, étiquetage, destruction sécurisée des supports | Certificats de destruction, effacement avant mise au rebut |

L’auditeur procède par **visite sur place**, observation, examen de registres et rapprochement des listes de badges avec les listes de personnel. Une porte maintenue ouverte, un visiteur non accompagné ou un badge non désactivé constituent des observations directes.

### 2.2 Sécurité des réseaux

- **Segmentation** : séparer les zones (utilisateurs, serveurs, administration, invités, objets connectés) afin de limiter les mouvements latéraux d’un attaquant.
- **Pare-feu** : filtre de paquets (sans mémoire), à états (stateful), applicatif et de nouvelle génération (NGFW). Test d’audit : revue des règles (règles trop larges « any-any », règles obsolètes, règle finale de refus par défaut), processus de changement des règles.
- **Zone démilitarisée (DMZ)** : zone intermédiaire pour les services exposés à Internet, isolée du réseau interne.
- **Réseau privé virtuel (VPN)** : tunnel chiffré (IPsec ou TLS) pour l’accès distant ou l’interconnexion de sites ; contrôle du MFA, des postes autorisés et de la journalisation.
- **IDS et IPS** : le système de détection d’intrusion (IDS) observe et alerte ; le système de prévention (IPS) est placé en ligne et peut bloquer. Le réglage et le traitement des alertes comptent plus que la simple installation.
- **Contrôle d’accès au réseau (NAC)** et **802.1X** : n’admettre que les appareils et identités autorisés.
- **Sans-fil** : WPA2 ou WPA3 en mode entreprise (802.1X) ; WEP est obsolète ; réseau invité isolé ; détection de bornes pirates (rogue access points).
- **Services d’infrastructure** : protection du DNS, de la synchronisation horaire, de la gestion réseau (SNMP v3, interdiction de Telnet).

### 2.3 Sécurité des systèmes et des postes

| Thème | Pratique attendue | Preuve d’audit |
| --- | --- | --- |
| Durcissement (hardening) | Configuration de base sécurisée : services inutiles désactivés, comptes par défaut supprimés | Référentiel de configuration, rapports de conformité (par exemple selon les CIS Benchmarks) |
| Gestion des correctifs | Inventaire, priorisation selon criticité et exposition, test, déploiement, vérification | Taux de correctifs critiques appliqués dans le délai, exceptions approuvées |
| Protection contre les codes malveillants | Antivirus et détection sur les terminaux (EDR), mises à jour | Couverture du parc, alertes traitées |
| Gestion des vulnérabilités | Analyses régulières, suivi des corrections | Rapports de scan, délais de résolution |
| Appareils mobiles | Gestion centralisée (MDM), chiffrement, effacement à distance | Politique BYOD, inventaire |
| Prise en charge des supports amovibles | Contrôle des ports, chiffrement | Paramètres, exceptions |

**Exemple de calcul d’audit.** Sur 480 serveurs, 298 ont reçu les correctifs critiques dans le délai de 30 jours : 298 ÷ 480 ≈ 62,1 %. Si la politique impose 95 %, il faudrait 0,95 × 480 = 456 serveurs conformes ; il en manque 158. L’auditeur s’intéresse ensuite aux causes (inventaire incomplet, fenêtres de maintenance, systèmes hérités) et au risque résiduel des serveurs exposés.

### 2.4 Cloud et responsabilité partagée

Dans le cloud, le fournisseur et le client se répartissent les responsabilités selon le modèle de service.

| Modèle | Fournisseur (en général) | Client (en général) |
| --- | --- | --- |
| IaaS (infrastructure) | Centre de données, matériel, virtualisation | Système d’exploitation, correctifs, réseau virtuel, applications, données, identités |
| PaaS (plateforme) | Plus la plateforme d’exécution et le système | Applications, données, identités, configuration |
| SaaS (logiciel) | Quasi toute la pile | Données, identités et accès, paramétrage |

Règle d’or : **le client reste toujours responsable de ses données, des identités et des accès, ainsi que de la bonne configuration de ses services.** Les incidents cloud majeurs viennent souvent d’erreurs de configuration (stockage ouvert au public, clés d’accès dans le code, droits trop larges) plutôt que de défaillances du fournisseur.

Points d’audit : contrat (localisation des données, droit d’audit, sortie, notification des incidents), rapports indépendants (SOC 2 Type II, ISAE 3402, certifications ISO 27001) lus avec leur périmètre et leurs exceptions, **contrôles complémentaires de l’entité utilisatrice**, gestion des clés, journalisation des activités, outils de gestion de la posture (CSPM) et de contrôle des accès (CASB), sauvegarde et réversibilité. Reportez-vous au Module 8 (fournisseurs) pour l’angle contractuel.

### 2.5 Cryptographie et gestion des clés

| Technique | Principe | Usage principal | Limites |
| --- | --- | --- | --- |
| Chiffrement symétrique (AES) | Une même clé pour chiffrer et déchiffrer | Chiffrement de volumes de données, rapide | Distribution et partage de la clé |
| Chiffrement asymétrique (RSA, courbes elliptiques) | Paire clé publique / clé privée | Échange de clés, signature | Plus lent, gestion de la clé privée |
| Hachage (SHA-256) | Empreinte à sens unique de taille fixe | Intégrité, stockage des mots de passe (avec sel) | Non réversible, choisir un algorithme non obsolète |
| Signature numérique | Empreinte chiffrée avec la clé privée de l’émetteur | Intégrité, authenticité, non-répudiation | Dépend de la confiance dans le certificat |
| Certificat et PKI | Une autorité de certification lie une clé publique à une identité | TLS, signature, VPN | Compromission de l’autorité, expiration |

**Raisonnements à maîtriser :**

- Pour qu’un expéditeur envoie un message confidentiel, il le chiffre avec la **clé publique du destinataire** ; seul le destinataire le déchiffre avec sa clé privée.
- Pour prouver l’origine, l’émetteur **signe avec sa clé privée** ; chacun vérifie avec la clé publique.
- **Nombre de clés** : en symétrique, n personnes qui communiquent deux à deux exigent n(n − 1) ÷ 2 clés (50 personnes : 1 225 clés) ; en asymétrique, 2n clés suffisent (100 clés). C’est pourquoi on combine les deux : l’asymétrique échange une clé de session symétrique (cas de TLS).
- Chiffrement au repos (disque, base de données) et en transit (TLS 1.2 ou 1.3 ; les anciennes versions SSL et TLS 1.0 à 1.1 sont déconseillées).
- **Gestion du cycle de vie des clés** : génération, distribution, stockage, rotation, révocation, destruction. Les clés doivent être séparées des données chiffrées, idéalement dans un module matériel de sécurité (HSM) ou un service de gestion de clés, avec séparation des rôles et double contrôle.
- Un chiffrement fort mal géré (clé perdue, clé stockée avec les données, absence de révocation) n’apporte pas d’assurance.

### 2.6 Principes d’architecture de sécurité

- **Défense en profondeur** : superposer des contrôles indépendants (physique, réseau, système, application, données, organisation) pour qu’une défaillance ne conduise pas à la compromission totale.
- **Zéro confiance (zero trust)** : ne jamais faire confiance implicitement à un utilisateur, un appareil ou un réseau ; vérifier chaque accès selon l’identité, l’état de l’appareil et le contexte (NIST SP 800-207).
- **Sécurité par conception** et **moindre privilège** dès la conception.
- **Simplicité et visibilité** : une architecture comprise, documentée et supervisée.
- **Point unique de défaillance** : identifier et redonder les éléments critiques (voir Module 12).

### 2.7 Démarche d’audit de l’infrastructure

1. **Comprendre** l’architecture : schémas réseau, inventaire des actifs, classification (Module 17).
2. **Identifier les risques** par couche et par actif critique.
3. **Évaluer la conception** des contrôles : correspondent-ils au risque ?
4. **Tester** : revue de configuration (pare-feu, systèmes), examen des rapports de scans, observation sur site, tests de détail.
5. **Conclure** et recommander, avec une hiérarchie des risques.

Les tests de pénétration et les analyses de vulnérabilité sont des sources d’assurance ; l’auditeur vérifie leur périmètre, l’indépendance et la qualification de l’équipe, l’autorisation écrite préalable et le suivi des résultats. Aucun test technique ne doit être réalisé sans autorisation.

### 2.8 Référentiels applicables

| Référentiel | Apport | Applicabilité |
| --- | --- | --- |
| ISO/IEC 27001:2022 et 27002:2022 | Mesures physiques, technologiques (réseau, cryptographie, configuration, journalisation) | Certifiable, mondial |
| NIST CSF 2.0 | Fonctions Gouverner, Identifier, Protéger, Détecter, Répondre, Rétablir | Cadre volontaire |
| NIST SP 800-53 | Catalogue détaillé de mesures | Volontaire, usage fédéral américain |
| NIST SP 800-207 | Architecture zéro confiance | Volontaire |
| NIST SP 800-57 | Gestion des clés cryptographiques | Volontaire |
| CIS Controls et CIS Benchmarks | Mesures prioritaires et configurations de référence | Pratique, très utilisé |
| COBIT 2019 (DSS05) | Services de sécurité gérés | Gouvernance TI |
| Cloud Security Alliance (CCM) | Matrice de contrôles cloud | Volontaire |
| ISO/IEC 27017 et 27018 | Sécurité cloud et données personnelles dans le cloud | Complément de 27001 |
| TIA-942 / Uptime Institute | Niveaux de résilience des centres de données | Pratique du secteur |

*Numéros et éditions cités de mémoire : vérifiez les versions en vigueur avant tout usage professionnel.*

## 3. Exemples, étude de cas et travaux pratiques

### 3.1 Exemples professionnels réalistes

**Exemple A – Salle serveurs et visiteurs.** Lors d’une visite, l’auditeur voit un technicien externe seul dans la salle serveurs ; le registre des visiteurs n’est pas rempli. Observation directe d’un contrôle d’accès non appliqué. L’auditeur consigne les faits (date, lieu, preuve) et élargit le test : rapprochement des journaux de badges avec les interventions planifiées.

**Exemple B – Règle de pare-feu « any-any ».** Une règle autorise tout le trafic depuis un réseau de prestataires vers le réseau de production, « temporairement » depuis dix-huit mois. Contrôle manquant : revue périodique des règles et expiration des règles temporaires. Recommandation : supprimer la règle, la remplacer par des flux nécessaires et mettre en place une revue semestrielle.

**Exemple C – Cloud mal configuré.** Une équipe crée un espace de stockage pour partager des fichiers avec un partenaire et l’ouvre au public par simplicité. Le fournisseur n’est pas en faute : la configuration relevait du client. L’auditeur vérifie l’existence d’une revue de configuration (CSPM), d’un contrôle des droits de création de ressources et d’une procédure d’approbation.

### 3.2 Étude de cas : Laboratoires Pharma-Ouest (LPO)

**Contexte.** LPO, laboratoire pharmaceutique de 900 salariés, conduit des essais cliniques et stocke des données de santé de patients volontaires. La direction a demandé un audit de l’infrastructure avant une inspection réglementaire. Vous êtes auditeur interne.

**Faits relevés :**

1. La salle serveurs est protégée par badge : 62 badges sont autorisés, dont 14 appartiennent à des prestataires dont le contrat est terminé. Il n’y a pas de registre des visiteurs.
2. Le réseau interne comporte un seul segment pour les postes, les serveurs de production et les caméras IP ; une règle de pare-feu autorise tout le trafic du Wi-Fi invités vers le réseau interne.
3. Sur 480 serveurs, 298 ont reçu les correctifs critiques dans les 30 jours ; la politique exige 95 %.
4. Un espace de stockage cloud contenant des résultats d’essais est en lecture publique depuis trois mois.
5. Les sauvegardes sont chiffrées en AES-256, mais la clé est enregistrée dans un fichier sur le même partage réseau que les sauvegardes, accessible à 9 administrateurs.
6. L’intranet accepte encore le protocole TLS 1.0.
7. Le fournisseur cloud remet un rapport SOC 2 Type II, dont le périmètre exclut la région utilisée par LPO.

**Questions :**

1. Quelle est la première action de l’auditeur et pourquoi ?
2. Classez les constats par priorité de risque.
3. Quel écart chiffré relevez-vous pour les correctifs et les badges ?
4. Que conclure sur le chiffrement des sauvegardes et sur le rapport SOC 2 ?
5. Quelles recommandations formuler ?

**Corrigé détaillé :**

**Q1 – Première action.** Le stockage public (point 4) est une exposition active de données de santé, à risque élevé pour les personnes et pour LPO (obligation de notification possible selon la loi applicable). L’auditeur n’attend pas le rapport final : il **escalade immédiatement** à la direction et au responsable de la sécurité pour que la direction prenne la mesure de confinement (fermeture de l’accès, analyse des accès passés). L’auditeur ne ferme pas lui-même le stockage, car la correction et la décision d’incident relèvent de la direction ; il conserve la preuve (capture de la configuration, dates) et documente l’escalade.

**Q2 – Classement.**

| Rang | Constat | Justification |
| --- | --- | --- |
| 1 | Stockage cloud public avec données de santé (4) | Exposition immédiate, données hautement sensibles |
| 2 | Clé de chiffrement stockée avec les sauvegardes (5) | Annule la protection : qui accède au partage obtient données et clé |
| 3 | Réseau à plat et règle Wi-Fi invités vers interne (2) | Un invité peut atteindre la production ; propagation latérale facilitée |
| 4 | Correctifs critiques insuffisants (3) | Vulnérabilités connues sur 38 % du parc |
| 5 | Badges de prestataires actifs, pas de registre (1) | Accès physique non autorisé possible |
| 6 | TLS 1.0 actif (6) | Faiblesse de configuration à corriger, impact moindre isolément |

**Q3 – Écarts chiffrés.** Correctifs : 298 ÷ 480 ≈ 62,1 % ; objectif 0,95 × 480 = 456 ; il manque 158 serveurs. Badges : 14 ÷ 62 ≈ 22,6 % de badges actifs appartiennent à des prestataires dont le contrat est terminé.

**Q4 – Chiffrement et SOC 2.** Le chiffrement AES-256 est robuste en soi, mais la gestion de la clé est défaillante : la protection de confidentialité est en pratique inefficace face à un accès au partage. Le rapport SOC 2 ne couvre pas la région utilisée : **il ne peut donc pas être invoqué comme assurance** pour l’environnement de LPO ; il faut obtenir un rapport au périmètre pertinent ou appliquer des contrôles compensatoires du côté client. Par ailleurs, même un rapport pertinent ne remplace pas les contrôles que le client doit réaliser (point 4 est une erreur de configuration côté client).

**Q5 – Recommandations.**

- *Immédiat (direction et DSI)* : retirer l’accès public, analyser les journaux d’accès, évaluer l’obligation de notification avec le juriste et le délégué à la protection des données.
- *Court terme* : déplacer la clé vers un coffre ou un module matériel avec séparation des rôles ; désactiver les badges des prestataires partis et instaurer un registre des visiteurs ; supprimer la règle Wi-Fi invités vers interne ; désactiver TLS 1.0 et 1.1.
- *Moyen terme* : segmenter le réseau (postes, production, administration, caméras) ; plan de rattrapage des correctifs avec échéances et exceptions approuvées ; contrôle de configuration cloud (CSPM) et approbation de toute exposition publique ; obtenir une assurance équivalente sur le périmètre réellement utilisé.

### 3.3 Travaux pratiques (en laboratoire, sur votre propre machine ou une machine de test autorisée)

**TP1 – Chiffrement, hachage et signature avec OpenSSL.** Sur votre propre ordinateur, créez un fichier `notes.txt` sans données réelles, puis :

1. Calculez l’empreinte : `openssl dgst -sha256 notes.txt`. Modifiez une lettre du fichier et recalculez : constatez que l’empreinte change.
2. Chiffrez en symétrique : `openssl enc -aes-256-cbc -pbkdf2 -salt -in notes.txt -out notes.enc`, puis déchiffrez avec l’option `-d`.
3. Générez une paire de clés : `openssl genpkey -algorithm RSA -out priv.pem -pkeyopt rsa_keygen_bits:3072`, puis extrayez la clé publique : `openssl pkey -in priv.pem -pubout -out pub.pem`.
4. Signez : `openssl dgst -sha256 -sign priv.pem -out sig.bin notes.txt` ; vérifiez : `openssl dgst -sha256 -verify pub.pem -signature sig.bin notes.txt`. Modifiez le fichier et vérifiez de nouveau.
5. Rédigez cinq lignes expliquant quelles propriétés (confidentialité, intégrité, authenticité, non-répudiation) ont été démontrées.

**TP2 – Inventaire des services d’une machine de laboratoire.** Sur une machine virtuelle à vous (ou une machine dont le propriétaire vous a donné une autorisation écrite), listez les ports à l’écoute avec `ss -tulpn`, ou avec `nmap -sV 127.0.0.1` depuis la machine elle-même. Pour chaque service : utilité, nécessité, version, risque, décision (conserver, restreindre, désactiver). N’analysez jamais un réseau ou un système qui ne vous appartient pas sans autorisation.

**TP3 – Liste de contrôle de visite physique.** Concevez une liste de 20 points pour un local technique (accès, registre, vidéo, incendie, électricité, climatisation, câblage, supports, élimination). Testez-la en observant un local réel accessible avec l’accord du responsable ou, à défaut, en simulation sur plan.

## 4. Vocabulaire, synthèse et QCM

### 4.1 Vocabulaire bilingue

| Français | Anglais (CISA) |
| --- | --- |
| Défense en profondeur | Defense in depth |
| Zéro confiance | Zero trust |
| Zone démilitarisée | Demilitarized zone (DMZ) |
| Pare-feu à états | Stateful firewall |
| Système de détection / de prévention d’intrusion | Intrusion Detection / Prevention System (IDS / IPS) |
| Réseau privé virtuel | Virtual Private Network (VPN) |
| Durcissement | Hardening |
| Gestion des correctifs | Patch management |
| Détection et réponse sur les terminaux | Endpoint Detection and Response (EDR) |
| Responsabilité partagée | Shared responsibility |
| Courtier de sécurité d’accès au cloud | Cloud Access Security Broker (CASB) |
| Gestion de la posture de sécurité cloud | Cloud Security Posture Management (CSPM) |
| Chiffrement symétrique / asymétrique | Symmetric / asymmetric encryption |
| Fonction de hachage | Hash function |
| Signature numérique | Digital signature |
| Infrastructure à clés publiques | Public Key Infrastructure (PKI) |
| Module matériel de sécurité | Hardware Security Module (HSM) |
| Autorité de certification | Certificate Authority (CA) |
| Mouvement latéral | Lateral movement |
| Contrôles complémentaires de l’entité utilisatrice | Complementary user entity controls (CUEC) |

### 4.2 À retenir pour l’examen

- Le client cloud reste responsable de ses données, de ses identités et de la configuration de ses services, quel que soit le modèle.
- Chiffrer pour la confidentialité : clé publique du destinataire. Signer pour l’authenticité et la non-répudiation : clé privée de l’émetteur.
- Le hachage protège l’intégrité ; il n’est pas réversible.
- Un chiffrement n’est efficace que si les clés sont gérées et séparées des données.
- Un rapport SOC 2 ou ISAE 3402 n’est utile que si son périmètre, sa période et ses exceptions correspondent à l’usage de l’entité.
- La segmentation limite les mouvements latéraux ; la défense en profondeur superpose des contrôles indépendants.
- En présence d’une exposition active, l’auditeur escalade sans attendre le rapport final ; la correction relève de la direction.

### 4.3 Pièges fréquents

- Confondre clé publique et clé privée selon l’objectif (chiffrer ou signer).
- Croire que la certification d’un fournisseur décharge le client de sa responsabilité de configuration.
- Préférer la solution technologique à la gouvernance (acheter un outil avant d’avoir compris le risque).
- Prendre un IDS pour un dispositif qui bloque : seul l’IPS en ligne peut bloquer.
- Penser qu’un taux de correctifs « élevé » suffit sans regarder la criticité et l’exposition des systèmes restants.

### 4.4 QCM de 15 questions (une seule meilleure réponse)

**Q1.** Quelle mesure est la plus appropriée contre l’incendie dans une salle serveurs ?

- A. Des extincteurs à eau placés au-dessus des baies.
- B. Une détection précoce associée à une extinction par gaz propre, avec plan d’évacuation.
- C. Des gicleurs d’eau sans détection.
- D. L’interdiction de tout équipement électrique.

**Q2.** Pour envoyer un message confidentiel à une personne, quelle clé utilise-t-on pour le chiffrer avec un système asymétrique ?

- A. Votre propre clé privée.
- B. Votre propre clé publique.
- C. La clé privée du destinataire.
- D. La clé publique du destinataire.

**Q3.** Une signature numérique garantit principalement :

- A. La confidentialité du message uniquement.
- B. La disponibilité du service.
- C. L’intégrité, l’authenticité de l’émetteur et la non-répudiation.
- D. L’anonymat de l’émetteur.

**Q4.** Quel est l’avantage principal de la segmentation du réseau ?

- A. Limiter la propagation latérale d’une compromission.
- B. Augmenter la bande passante disponible.
- C. Supprimer le besoin de pare-feu.
- D. Éviter l’application des correctifs.

**Q5.** Dans un service SaaS, de quoi l’entreprise cliente reste-t-elle toujours responsable ?

- A. Des correctifs du système d’exploitation.
- B. De la gestion des identités, des accès et de ses données.
- C. De la sécurité physique des centres de données.
- D. De la couche de virtualisation.

**Q6.** L’auditeur constate que des serveurs sont déployés avec leurs paramètres par défaut. Quel contrôle fait défaut en premier lieu ?

- A. Un antivirus plus récent.
- B. Une sauvegarde plus fréquente.
- C. Une configuration de base sécurisée (durcissement) avec contrôle de conformité.
- D. Un pare-feu de plus grande capacité.

**Q7.** Quel est le principal risque lorsque la clé de chiffrement est stockée au même endroit que les données chiffrées ?

- A. Une baisse de performance.
- B. Un coût de stockage accru.
- C. Une incompatibilité avec les anciens systèmes.
- D. Un accès aux données donne aussi accès à la clé, ce qui annule la protection.

**Q8.** Quelle est la différence principale entre un IDS et un IPS ?

- A. L’IPS, placé en ligne, peut bloquer le trafic malveillant ; l’IDS détecte et alerte.
- B. L’IDS bloque le trafic ; l’IPS ne fait qu’alerter.
- C. Il n’y a aucune différence.
- D. L’IDS ne fonctionne que sur les postes de travail.

**Q9.** Pour obtenir une assurance sur un fournisseur cloud, quel élément est le plus pertinent ?

- A. Le site web commercial du fournisseur.
- B. Une promesse écrite du commercial.
- C. Un rapport SOC 2 Type II au périmètre pertinent, lu avec ses exceptions et les contrôles complémentaires à la charge du client.
- D. La taille de l’entreprise du fournisseur.

**Q10.** Quelle configuration est la meilleure pour un réseau Wi-Fi d’entreprise ?

- A. WEP avec un mot de passe long.
- B. WPA2 ou WPA3 en mode entreprise avec authentification 802.1X.
- C. Réseau avec nom masqué uniquement.
- D. Réseau ouvert avec page d’accueil.

**Q11.** Quelle affirmation décrit correctement une fonction de hachage ?

- A. Elle est réversible avec la bonne clé.
- B. Elle protège la confidentialité des données.
- C. Elle produit une empreinte dont la taille augmente avec celle du fichier.
- D. C’est une fonction à sens unique qui produit une empreinte de taille fixe, utile pour détecter une modification.

**Q12.** Quel principe caractérise l’approche zéro confiance ?

- A. Ne jamais accorder de confiance implicite et vérifier chaque accès selon l’identité, l’état de l’appareil et le contexte.
- B. Faire confiance à tout appareil situé dans le réseau interne.
- C. Se contenter d’un VPN pour tous les accès.
- D. Supprimer l’authentification multifacteur pour simplifier.

**Q13.** Un audit montre que 62 % des serveurs critiques respectent le délai de correctifs, contre 95 % exigés. Quelle est la meilleure démarche de l’auditeur ?

- A. Reporter la remarque, le taux s’améliorera.
- B. Exiger que tous les serveurs soient corrigés immédiatement sans test.
- C. Analyser les causes, prioriser selon la criticité et l’exposition, vérifier les exceptions approuvées et recommander un plan avec échéances.
- D. Conclure que les systèmes sont déjà compromis.

**Q14.** Que doit examiner l’auditeur pour évaluer l’accès physique à une salle serveurs ?

- A. Uniquement le nombre de caméras.
- B. La liste des personnes autorisées, sa revue périodique, les journaux d’accès et la gestion des visiteurs.
- C. La couleur des badges.
- D. La distance entre la salle et le bureau du directeur.

**Q15.** En quoi consiste la défense en profondeur ?

- A. Installer un seul pare-feu très performant.
- B. S’en remettre à un antivirus à jour.
- C. Garder l’architecture secrète.
- D. Superposer plusieurs contrôles indépendants (physique, réseau, système, application, données).

### 4.5 Grille de réponses (à consulter après avoir répondu)

| Question | Réponse | Question | Réponse | Question | Réponse |
| --- | --- | --- | --- | --- | --- |
| Q1 | B | Q6 | C | Q11 | D |
| Q2 | D | Q7 | D | Q12 | A |
| Q3 | C | Q8 | A | Q13 | C |
| Q4 | A | Q9 | C | Q14 | B |
| Q5 | B | Q10 | B | Q15 | D |

### 4.6 Corrigé justifié de chaque option

**Q1 – B.** A et C exposent les équipements à l’eau et C ne détecte rien ; D est irréaliste. B combine détection précoce, extinction adaptée et sécurité des personnes.

**Q2 – D.** Ce qui est chiffré avec la clé publique du destinataire ne se déchiffre qu’avec sa clé privée. A est utilisée pour signer ; B ne sert à rien pour ce destinataire ; C est secrète et inaccessible à l’émetteur.

**Q3 – C.** La signature atteste de l’origine et de l’absence de modification, et l’émetteur ne peut la nier. Elle ne chiffre pas (A), n’agit pas sur la disponibilité (B), et identifie l’émetteur (D).

**Q4 – A.** B, C et D sont sans rapport avec la segmentation ; elle ne remplace ni les pare-feu ni les correctifs.

**Q5 – B.** A concerne l’IaaS ; C et D relèvent du fournisseur. En SaaS, le client garde données, identités et paramétrage.

**Q6 – C.** Les paramètres par défaut sont une faiblesse de configuration : la mesure corrective est une baseline avec vérification de conformité. A, B et D ne traitent pas la cause.

**Q7 – D.** A, B et C sont des effets secondaires. La séparation clé et données est le principe de base de la gestion des clés.

**Q8 – A.** B inverse les rôles, C est faux, D est faux : l’IDS s’utilise aussi sur les réseaux.

**Q9 – C.** Un rapport indépendant au bon périmètre fournit une assurance ; A, B et D ne sont pas des preuves de contrôle. Les contrôles du client restent à vérifier.

**Q10 – B.** WEP est obsolète (A), masquer le nom n’est pas un contrôle sérieux (C), un réseau ouvert expose le trafic (D).

**Q11 – D.** A décrit le chiffrement ; B est faux ; C est faux : la taille de l’empreinte est fixe.

**Q12 – A.** B, C et D reposent sur une confiance implicite ou affaiblissent la vérification, ce qui contredit le zéro confiance.

**Q13 – C.** A est de la complaisance ; B peut provoquer des pannes et ne relève pas de l’auditeur ; D est une conclusion sans preuve. C suit une approche fondée sur le risque et la preuve.

**Q14 – B.** Ces éléments mesurent l’efficacité du contrôle d’accès. A, C et D ne permettent pas de conclure.

**Q15 – D.** A et B reposent sur un seul contrôle ; C est la « sécurité par l’obscurité », non une défense en profondeur.

## 5. Évaluation, livrable, organisation, suivi et sources

### 5.1 Évaluation de fin de module (sur 100)

Répondez par écrit et envoyez vos réponses dans la conversation ; le corrigé et la notation détaillée vous seront donnés après votre envoi. Durée conseillée : 90 minutes. Seuil pédagogique : 70/100 (seuil interne, distinct du seuil officiel ISACA).

**Partie A – 10 questions à choix multiples (40 points, 4 points chacune).** Choisissez 10 questions parmi Q1 à Q15 sans consulter la grille et indiquez vos réponses. Pour des questions inédites, demandez : « évaluation Module 19, partie A inédite ».

**Partie B – Questions courtes (30 points, 3 × 10).**

1. Comparez chiffrement symétrique et asymétrique et expliquez pourquoi TLS combine les deux (10 points).
2. Présentez le modèle de responsabilité partagée pour l’IaaS, le PaaS et le SaaS, puis trois contrôles que l’auditeur vérifie côté client (10 points).
3. Décrivez cinq points de contrôle d’une revue des règles de pare-feu et la preuve attendue pour chacun (10 points).

**Partie C – Mini-cas (30 points).** Banque Rivage (700 salariés) présente : (1) 1 050 serveurs, dont 819 à jour des correctifs critiques ; la politique exige 90 % ; (2) un VPN d’accès distant sans authentification multifacteur ; (3) des sauvegardes sur bandes envoyées chez un prestataire sans chiffrement ; (4) un centre de données dont la climatisation n’est pas redondée. Travail demandé : calculez le taux de conformité aux correctifs et le nombre de serveurs manquants pour atteindre l’objectif (6 points) ; classez les constats par risque en justifiant (10 points) ; rédigez deux recommandations structurées (critère, cause, effet, recommandation) (10 points) ; proposez deux tests complémentaires (4 points).

### 5.2 Livrable professionnel : liste de contrôle d’audit de l’infrastructure et fiche cloud

Produisez (a) une liste de contrôle d’au moins 25 points répartie en cinq couches (physique, réseau, systèmes, cloud, cryptographie), et (b) une fiche d’évaluation d’un fournisseur cloud d’une page.

| Couche | Question de contrôle | Preuve attendue | Conforme / Non conforme / Non applicable |
| --- | --- | --- | --- |
| Physique | Les badges des partants sont-ils désactivés sous 24 h ? | Liste RH des départs, liste des badges actifs | À compléter |
| Réseau | Les règles temporaires ont-elles une date d’expiration ? | Export des règles, tickets de changement | À compléter |
| Systèmes | Le taux de correctifs critiques respecte-t-il la politique ? | Rapport de gestion des correctifs | À compléter |
| Cloud | Les ressources de stockage publiques sont-elles interdites ou approuvées ? | Rapport de configuration, journaux | À compléter |
| Cryptographie | Les clés sont-elles séparées des données et leur rotation suivie ? | Procédure de gestion des clés, journaux du HSM | À compléter |

La fiche fournisseur indique : services utilisés, modèle (IaaS, PaaS, SaaS), données traitées et classification, rapports d’assurance obtenus (type, période, périmètre, exceptions), contrôles complémentaires du client, clauses contractuelles (audit, localisation, incident, sortie), risques résiduels.

### 5.3 Organisation de la semaine (10 heures)

| Bloc | Durée | Contenu |
| --- | --- | --- |
| Cours | 3 h | Sections 2.1 à 2.7 |
| Référentiels et vocabulaire | 2 h | Section 2.8 et tableau 4.1 |
| Cas pratiques | 2 h | Étude de cas LPO, TP1 à TP3 |
| QCM et exercices | 2 h | QCM de 15 questions, puis évaluation 5.1 |
| Synthèse | 1 h | Sections 4.2 et 4.3, livrable 5.2 |

### 5.4 Suivi de progression

| Élément | État |
| --- | --- |
| Compétences acquises | À établir après votre évaluation |
| Compétences à renforcer | À établir après votre évaluation |
| Score et analyse des erreurs | Aucune réponse reçue pour le moment |
| Livrable (liste de contrôle et fiche cloud) | Non réalisé |
| Notions à réviser | Gestion des clés, responsabilité partagée, lecture d’un rapport SOC 2 |
| Statut du module | **Non validé** (en attente d’évaluation ou de confirmation explicite) |
| Module suivant | Module 20 – Sécurité applicative, bases de données, API, vulnérabilités et développement sécurisé |

### 5.5 Bibliographie et sources officielles

- ISACA, *CISA Review Manual* (Domaine 5) et exigences de l’examen sur isaca.org.
- ISO/IEC 27001:2022, 27002:2022, 27017 et 27018.
- NIST CSF 2.0 ; NIST SP 800-53, 800-57 et 800-207.
- CIS Controls et CIS Benchmarks.
- Cloud Security Alliance, Cloud Controls Matrix.
- AICPA, rapports SOC 2 ; IAASB, ISAE 3402.

*Les références sont citées de mémoire, sans vérification en ligne pour ce module ; vérifiez les éditions en vigueur. Le poids du Domaine 5 (26 %) provient de la description officielle de l’examen consultée précédemment.*
