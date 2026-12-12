# Inventaire des mods à traduire

Liste de tous les mods actifs (et des mods inactifs d'une même série), avec leur volume de texte, l'état du français qu'ils embarquent, les traductions existantes à consulter et une **famille proposée**. Ce dossier sert à préparer `Families.json`. Il n'est pas déployé : `Deploy-Mod.ps1` ne copie que les dossiers `FrenchPack_*`.

## Fichiers

| Fichier | Contenu |
|---|---|
| `Inventaire_mods.csv` | Une ligne par mod : famille proposée et raison, actif, volume (`entrees`, `mesure`), `statut`, famille actuelle dans le pack, domaine de l'audit, traductions de référence (`referenceFr`), dossier workshop, description. Séparateur `;`, UTF-8 avec BOM, toutes les cellules entre guillemets. |
| `Synthese_familles.csv` | Par famille (triée par nom) : nombre de mods, inactifs, entrées, mods déjà extraits, mods avec une traduction de référence, cinq plus gros mods. |
| `Choix_familles.csv` | Choix manuels de famille (`packageId;famille;nom`), prioritaires sur toutes les règles. Issu de la relecture du 18/11/2026. Modifier ici, puis régénérer. 09/12/2026 : les quatre Alpha Vehicles passent dans `Vehicules`, comme Vanilla Vehicles Expanded (décision de l'utilisateur ; le reste d'Alpha reste groupé, Alpha Animals définissant aussi des voies psychiques). Un choix manuel garde aussi dans l'inventaire un mod que la détection prend pour un mod de traduction (22/11/2026 : Room Quality Colors, qui ne contient que des textes du jeu de base recolorés et un français tronqué ; décision de l'utilisateur : textes officiels avec les couleurs et le « (n/N) » du mod, 12 libellés trop larges remplacés par des mots courts, par exemple « superbe », « fastueuse », « remarquable »… « merveilleuse ». Le gizmo des stats de pièce coupe les textes par la fin et casse la balise de couleur ; vérifié en jeu le 22/11/2026, sans balise visible, voir `Dette.md` point 7). |
| `Exclusions.csv` | Mods exclus à la main (`packageId;nom;raison`) après relecture de leur français embarqué, quand le calcul automatique ne suffit pas ; statut `FR embarqué relu : exclu`. Un mod déjà dans `Families.json` doit aussi en être retiré, car l'export garde les mods listés. Décision du 23/11/2026 : Unique Melee Weapons et Unique Weapons Unbound ; 27/11/2026 : RimMarket (94,7 %, bonne qualité, juste sous le seuil). Une raison qui commence par « Retiré du pack » donne le statut `retiré du pack : exclu` (24/11/2026 : Persona Bond Forge et Mighty Persona Bond Forge Patch Mod) ; 30/11/2026 : Alpha Mythology, pas compatible 1.6, refonte en cours ; 02/12/2026 : Smarter Visitors (PR envoyée à l'auteur pour corriger le français dans le mod ; retiré aussi d'`Inclusions.csv`) ; retirer aussi la ligne de `Choix_familles.csv`, puis synchronisation complète. |
| `Inclusions.csv` | Inverse d'`Exclusions.csv` : mods dont le français embarqué « à jour » est remplacé par le nôtre (`packageId;nom;raison`), statut `FR embarqué remplacé (Inclusions.csv) : à traduire` ; le pack, chargé après le mod, l'emporte (dernier fichier chargé). Décision du 27/11/2026 : Smarter Visitors (DeepL, bouton coupé) ; 09/12/2026 : les 11 mods au français jugé mauvais (règle de qualité ci-dessous). |
| `Francais_embarque.csv` | Registre des mods qui embarquent leur propre français (créé le 09/12/2026), source de la future collection Steam « mods au français embarqué » (`Dette.md` §4). Tenu **à la main** : aucun script ne l'écrit (`New-Inventaire.ps1` n'y touche pas). Voir « Registre du français embarqué » ci-dessous. |
| `Export-Families.ps1` | Réécrit `Families.json` et les résumés de `Descriptions.fr.json` à partir de l'inventaire (`-WhatIf` pour un aperçu). Les mods déjà dans `Families.json` sont gardés, même s'ils ont quitté l'inventaire (désinstallés ou désactivés hors série) : ils restent dans leur famille actuelle, car le pack publié peut servir à d'autres joueurs. |
| `Traductions_tierces.csv` | Une ligne par mod de traduction tiers actif : `traduction;packageId;workshop;ciblesActives;ciblesManquantes;desactivable;manquantes;autresApports`. Une cible active est couverte si elle est traduite à 100 % dans `out\` (entrée vide en anglais comptée comme traduite), couverte par Qux (sauf pour Qux lui-même), ou sans besoin (français embarqué à jour, rien à traduire). `desactivable` = `oui` quand toutes le sont ; les cibles absentes ou inactives ne bloquent pas. `manquantes` : cibles non couvertes avec leur avancement. `autresApports` : lignes de `Traductions_tierces_modifications.csv` (images, contenu ajouté), à relire avant de désactiver. Relevé du 22/11/2026 : 76 désactivables sur 96 (les mods à cible unique restants sont de la série Alpha). |
| `New-Inventaire.ps1` | Régénère les CSV ci-dessus (scan, mesure, classement, traductions tierces). |
| `Defs_retirees.csv` | Defs d'un mod retirées par un autre (`packageId;type;defName;retire_par;source`), lu par `Sync-Translations.ps1` : leurs clés vont dans « O sans P » (`IfModNotActive`). Créé le 21/11/2026 pour EPOE Forked et EPOE Royalty retirés par MSE2 (tiré des `Removals.xml` de `ModSpecific\EPOE-F*` ; MSE2 renomme les anciens noms vers les defs vanilla, nos textes s'y reportaient). À régénérer si MSE2 change ses retraits. |
| `Mods_couverts_hors_pack.csv` | Mods visés par une traduction tierce (hors Qux, Vanilla Mega Pack et Alpha) qui ne sont pas dans le pack : `traduction;workshopTraduction;packageId;nom;dossierDansTraduction;etat;couvertParQux;volumeEstime`. État : absent (non installé), installé inactif, français embarqué, rien à traduire. À reprendre pour élargir le pack (relevé du 21/11/2026, 153 lignes, dont 133 mods non installés : on n'en connaît que le packageId et le dossier dans la traduction). |
| `Textes_gardes.csv` | Textes laissés en anglais à dessein : fichiers de mots de noms propres (prénoms, noms de famille, villes, noms inventés) et entrées XML gardées (Ultimate Colonist Name Generator). `packageId;fichier;cle;raison;source` : `fichier` = chemin sous `Languages\French` (`Strings\Names\*.txt`, `DefInjected\RulePackDef\X.xml`, `*` pour tout le mod), `cle` = clé XML (jokers permis, vide = toutes). Lu par `Priorite-Traductions.ps1`, qui ne les compte pas, et par `Status-Translations.ps1`, qui ne les compte pas non plus, sauf les lignes dont le fichier est « * » seul (mod entier : ses entrées restent dans l'avancement). Créé le 06/12/2026 à partir des décisions déjà prises (`Dette.md`, comptes rendus de `Dette_historique.md`) ; y ajouter chaque nouvelle liste gardée. |
| `Update-FamilleFrEmbarque.ps1` | Remplit la colonne `famille` de `Francais_embarque.csv` (seule colonne touchée) et affiche par famille le nombre de mods exclus, inclus ou dans le pack. Lit `Families.json` et `Inventaire_mods.csv`. Créé le 12/12/2026. |
| `Find-FrEmbarque.ps1` | Relevé des mods du workshop absents de l'inventaire et du registre qui embarquent un français (lecture seule ; `-Out work\FrEmbarque_hors_inventaire.csv`) : auteur, maintenance (Mlie, reprise), dépôt d'`About.xml`, dernière mise à jour Steam, mod de traduction probable. À relancer périodiquement. Créé le 09/12/2026. |
| `Find-PRCandidats.ps1` | Mods du pack au français embarqué (inclus pour leur qualité ou incomplets) avec dépôt, maintenance, dernière mise à jour et état de PR (lecture seule ; `-Out work\PR_candidats_FR_embarque.csv`). Créé le 09/12/2026 (`Dette.md` §4). |
| `Depots_mods.csv` | Dépôts trouvés à la main pour les mods dont l'`About.xml` ne donne pas de dépôt (`packageId;depot;source;remarque`, dépôt vide = cherché sans succès). Lu par `Find-PRCandidats.ps1`, prioritaire sur l'`url` d'`About.xml`. Créé le 09/12/2026 : 30 mods, 19 dépôts trouvés (page Workshop, puis recherche web), tous vérifiés par `git ls-remote`. **Steam limite les lectures** : erreur 429 après 18 pages lues à 6 s d'intervalle ; la suite est passée après 10 min de pause, à 20 s d'intervalle. |
| `Scan\` | Scanner C# (lecture seule) appelé par le script. |
| `work\` | Fichiers intermédiaires et mesures de l'extracteur (ignoré par git). |

Régénérer (≈ 3 min ; 10 à 15 min de plus si de nouveaux mods doivent être mesurés) :
```
powershell -NoProfile -ExecutionPolicy Bypass -File .\Inventaire\New-Inventaire.ps1
```
`-SkipScan` réutilise le dernier scan ; `-SkipMeasure` ne relance pas l'extracteur. Le script lit ModsConfig.xml, le workshop, le dossier Mods du jeu, `mods_audit\mods_inventaire.csv` et `Families.json`. Il n'écrit que dans ce dossier. L'extracteur y est lancé avec `--out work\mesures\…`, jamais vers `TranslationExtractTool\out\` ni vers un mod. Depuis le 08/12/2026, un mod avec français embarqué mais sans mesure de l'extracteur (inactif d'une série, gardé par `Choix_familles.csv`) est mesuré d'après le `report.txt` de son extraction dans `out` (section « Traduction déjà fournie »), au lieu de rester « couverture à mesurer » : un mod à jour (≥ 95 %) est alors exclu, sauf s'il est dans `Inclusions.csv`.

## Règles

- **Statut**
  - `à traduire` : le mod a du texte et n'embarque pas de français.
  - `rien à traduire` : aucun texte détecté (mod purement code, textures, patch de compatibilité…).
  - `FR embarqué à jour : exclu` : le français du mod couvre au moins 95 % des textes extraits et a peu de clés obsolètes.
  - `FR embarqué incomplet : tout traduire` : le français du mod est en dessous de ce seuil. On traduit alors **tout le mod** pour garder une traduction cohérente.
  - Qualité (règle du 09/12/2026, étendue le même jour aux passables) : un français embarqué jugé mauvais ou passable à la relecture est remplacé par le nôtre (`Inclusions.csv`), même s'il couvre plus de 95 % des textes. Le mod est inclus au pack tout de suite ; s'il a un dépôt connu, notre traduction est proposée en parallèle à l'auteur par PR, et le mod est retiré du pack (ligne supprimée d'`Inclusions.csv`) une fois la PR acceptée et publiée sur le Workshop. Il rejoint alors la collection Steam des mods au français embarqué de qualité. Cas d'origine : `Dibolic_FrenchModsPack\Constats\Constats_FR_embarque_2026-12-02.md`.
  - `inactif (série)` : mod non actif, gardé parce qu'il appartient à une série couverte.
- **Volume** (`mesure`)
  - `out\ (extrait)` : nombre exact, le mod est déjà dans `TranslationExtractTool\out`.
  - `extracteur` : mesuré par l'extracteur. C'est le cas des mods qui embarquent du français et des 30 plus gros mods non extraits.
  - `estimation` : comptage rapide des champs texte, environ 0,8 fois le nombre réel. Il reste des écarts ponctuels.
- **Famille** : d'abord les choix manuels de `Choix_familles.csv`. Sinon, la première règle qui s'applique :
  1. série, reconnue par le packageId ou l'auteur (tableau `$series` du script) ;
  2. add-on : dépendance déclarée à un mod d'une famille. Les frameworks trop généraux (Harmony, VEF, HugsLib, XML Extensions…) ne comptent pas. Exemples : Gerrymon's Misc Props → VanillaExpanded, VVE – Secondary Weapons → Vehicules, add-ons Warcasket → VanillaExpanded, More Phytokin Xenotypes → VanillaExpanded, Psychic Implants → Psycasts ;
  3. add-on Vanilla Expanded qui ne cite le mod VE qu'en `loadAfter`, si son nom évoque la série et que tous ses `loadAfter` VE mènent à une même famille. Exemples : Vanilla Outposts Expanded: Additional Outposts, QOL, Delivery Logistics → VanillaExpanded ;
  4. auteur ferny → `Progression` (ses outils et correctifs ; ses mods inactifs sont aussi listés) ;
  5. thème reconnu au nom du mod : prison, Hospitality et Gastronomy → `Factions` ; biosculpteur (biosculpt, bioform, bioregen) → `Medecine` ; enfants (child, kids, growth moment, parenting, crib, floor drawing, daycare, orphanage) → `Biotech` ; abattage (slaughter, butcher) → `Production` ; animaux (abattage, dressage, apprivoisement, onglet…) → `Biomes`, sauf les constructions (lits, enclos…) ; puis thème DLC `Odyssey` ou `Anomaly` ;
  6. famille existante de `Families.json`, choisie à la main, sauf `Other` et `VanillaExpanded`, qui sont redécoupées. `Fortifications`, `DeadManSwitch`, `Exosuit` et `Cinders` deviennent `Aoba`. Une série ou une dépendance l'emporte sur lui, mais lui l'emporte sur le thème de l'audit, moins fiable ;
  7. thème, d'après le domaine attribué pendant l'audit (`mods_audit`) : 04 → Equipement, 06 et 08 → Biotech, 07 → Ideologie, 11 → Production, 12 → Medecine, 13 et 19 → Construction… (tableau `$themes`, ajusté sur la relecture) ;
  8. sinon `Other`.

  Les choix manuels sont posés juste après les séries : les add-ons d'un mod déplacé à la main le suivent. `Choix_familles.csv` ne contient donc que les mods que les règles, après cette propagation, ne classent pas comme voulu ; un add-on qui doit rester ailleurs que son parent y a sa ligne (« garde X au lieu de suivre son mod parent »). La colonne `raison` indique la règle appliquée (« choix manuel (règle : X, …) » rappelle ce que les règles auraient donné) ; « (était dans X) » signale un changement par rapport à `Families.json`.
- **Mods inactifs** : gardés seulement s'ils sont de la même série ou du même auteur que le mod central. Exemples : les VE non activés, Alpha Mythology, les Progression de ferny. Les add-ons inactifs d'autres auteurs sont écartés : Save Our Ship 2, Trains of the Rim…
- **Traductions existantes** : elles ne sont jamais traduites ni utilisées comme source. La colonne `referenceFr` les indique pour comparer la couverture ou affiner les termes **après** notre propre traduction. Ce sont :
  - ≈ 140 mods `[Fr]` de Joedox, dont Vanilla Mega Pack [Fr] ;
  - le gros pack de Qux « Traductions française de mods » (`qux.traductions`, workshop 2789325791), qui sert de référence pour 90 des mods à traduire ;
  - Noxpor et Baboun666.
  
  Le `LoadFolders.xml` du pack Qux ne déclare que `<v1.7>`, si bien que ses traductions ne se chargent plus en 1.6. C'est constaté en jeu, et l'auteur a été prévenu le 17/11/2026. Il reste quand même une référence : ses cibles sont lues dans tous les `LoadFolders*.xml`, quelle que soit la version.

  Certaines de ces traductions apportent autre chose que du texte : images traduites, contenu ajouté, patchs d'équilibrage. Relevé du 21/11/2026 et action retenue pour chaque point : `Traductions_tierces_modifications.csv` (`;`, UTF-8 BOM). **Décision du 21/11/2026** : seuls les 52 panneaux muraux de Vanilla Furniture Expanded - Props and Decor (mots peints, `DecalWord*`) sont à traduire par nous, en images ; il faudra pour cela un dossier `Textures` conditionnel dans la famille Vanilla Expanded (la synchro ne copie aujourd'hui que `Languages`). Rien d'autre n'est à reprendre de ces mods pour la traduction ; le contenu ajouté se discute point par point.

## Registre du français embarqué (`Francais_embarque.csv`)

Une ligne par mod qui embarque son propre français, qu'il soit hors du pack ou remplacé par le nôtre. `;`, UTF-8 avec BOM, cellules entre guillemets, dates au format jj/mm/aaaa. Créé le 09/12/2026 et pré-rempli à partir de l'inventaire (statuts `FR embarqué à jour` et `remplacé`), d'`Exclusions.csv` (raisons qui parlent du français), d'`Inclusions.csv`, des verdicts du constat du 02/12/2026 (`mods_audit\Analyses traductions\FR_embarque_2026-12-02\verdicts.csv` et `synthese.csv`) et des PR préparées (`D:\Jeux\Rimworld\PR\_PR_descriptions\_index.csv`).

| Colonne | Contenu |
|---|---|
| `packageId`, `nom` | identifiant (minuscules) et titre du mod |
| `workshop` | ID Workshop (inventaire, sinon `WorkshopIds.json`) ; la collection choisira la publication selon la version, comme `New-Collections.ps1` |
| `actif` | colonne `actif` de l'inventaire ; « absent de l'inventaire » si le mod n'y est plus |
| `couverture`, `textes` | part des textes du mod traduits par son français : % de l'inventaire, sinon `trouvees/entrees` de la synthèse du 02/12 |
| `qualite` | `bonne`, `passable`, `mauvaise` ou `non relue` (définitions ci-dessous) |
| `source`, `dateRelecture` | d'où vient le verdict (constat, relecture notée dans `Exclusions.csv` / `Inclusions.csv`, constat en jeu, PR acceptée) et sa date |
| `pack` | place dans le pack : `exclu (≥ 95 %)`, `exclu (Exclusions.csv)`, `inclus (Inclusions.csv)`, `retiré du pack (Exclusions.csv)`, ou `dans le pack (FR embarqué tombé à N %)` quand une mise à jour du mod a fait baisser sa couverture |
| `famille` | famille du pack qui contient le mod (`Families.json`), sinon famille proposée par l'inventaire (mods exclus pour leur bon français), sinon `hors inventaire` ; remplie par `Update-FamilleFrEmbarque.ps1` (12/12/2026), à relancer après un changement de famille. Sert à repérer les familles qui dépendent peu du français embarqué des mods, à publier en premier
| `depot` | dépôt du mod (constat du 02/12, ou dépôt de la PR) ; « original seulement : … » quand seul le dépôt du mod d'origine est connu |
| `pr` | état de notre PR : vide, `préparée <date> (PR\<dépôt>)`, `envoyée <date>`, `acceptée <date>`, `refusée <date>` |
| `remarque` | remarque de relecture (verdict du constat, raison d'`Exclusions.csv` / `Inclusions.csv`) |

- **Qualité** (critères du constat du 02/12/2026) : `bonne` = se lit comme du français écrit pour le jeu, écarts de termes isolés ; `passable` = traduction littérale ou automatique, compréhensible, contresens ponctuels, termes non officiels ; `mauvaise` = fautes d'orthographe, contresens qui changent le sens, textes non traduits ; `non relue` = jamais relu (défaut d'une nouvelle ligne).
- **Tenue** : ajouter une ligne (qualité `non relue`) pour chaque mod nouvellement exclu pour son français ; mettre à jour `qualite`, `source` et `dateRelecture` après chaque relecture ; quand une PR est acceptée et publiée, passer `pr` à `acceptée <date>`, `qualite` à `bonne` (source « PR acceptée ») et `pack` à `retiré du pack`, en même temps que la ligne est retirée d'`Inclusions.csv`.
- **Collection** (décidé le 09/12/2026) : la collection Steam « mods au français embarqué » ne prend que les lignes `bonne` hors du pack (`pack` qui commence par « exclu », « retiré » ou « hors inventaire ») : seulement les mods dont la qualité est sûre. Les passables et les mauvais sont inclus au pack (`Inclusions.csv`) avec une PR en parallèle ; les non relus attendent leur relecture. Générée par `..\New-Collections.ps1 -Registry` (`Collections\collection_FrEmbarque.js`, même fonctionnement que les collections de famille : README du pack, « Collections Steam ») ; le script signale les lignes `bonne` encore dans le pack.
- **Relecture** (décidé le 09/12/2026, méthode du constat du 02/12) : `--check`, textes identiques à l'anglais, mots anglais, écarts à `Officiel.csv` ; puis lecture des 6 textes les plus longs et de 4 courts, de tous les textes sous 30, et de 30 textes tirés au hasard en plus au-delà de 500. Relire de nouveau un mod `bonne` quand sa couverture baisse ou qu'il a beaucoup changé.
- **Mods du workshop hors inventaire** (demande du 09/12/2026) : un mod téléchargé mais inactif, absent de l'inventaire, entre dans le registre (`pack` = `hors inventaire`) quand son français est relu `bonne` par la même méthode. Automatisable en partie : (1) relevé en lecture seule des mods téléchargés hors inventaire qui ont un dossier `Languages\French` (`Find-FrEmbarque.ps1`, à relancer périodiquement pour suivre les mises à jour ; relevé du 09/12/2026 : `work\FrEmbarque_hors_inventaire.csv`, 270 mods dont 151 mods de traduction probables et 119 mods à contenu, 60 de Mlie) ; (2) mesure de la couverture par l'extracteur avec `--out work\mesures_hors\<id>` (jamais `out\`), comme `New-Inventaire.ps1` ; (3) indicateurs automatiques et échantillon de paires anglais / français par les scripts du constat (`mods_audit\Analyses traductions\FR_embarque_2026-12-02\scripts\`) ; (4) verdict par relecture, proposé puis validé. Seule l'étape 4 reste manuelle ; les étapes 2 et 3 sont à écrire et lancer au GO de l'utilisateur (quand aucune session ne travaille dans `out\`). Un mod au français passable ou mauvais qui a un dépôt peut recevoir une PR sans entrer dans le pack (piste du 09/12/2026, mods de Mlie en priorité : `Dette.md` §4).
- État au 09/12/2026, après la décision sur les passables : 91 mods ; 34 bons (33 hors du pack), 42 passables (41 dans le pack, dont 39 ajoutés à `Inclusions.csv` le 09/12), 14 mauvais (tous inclus ; Smarter Visitors réinclus, sa PR du 02/12 étant encore ouverte), 1 non relu (Huge/Small Mech Charger).

## État au 18/11/2026 (après relecture)

1 361 mods listés :
- **948 à traduire** (≈ 165 800 entrées), dont 69 inactifs de série et 36 mods au français embarqué incomplet ;
- 78 mods exclus, parce que leur français embarqué est à jour ;
- 335 mods sans rien à traduire.

Les règles et la propagation aux add-ons classent 1 039 des 1 361 mods ; les 322 autres sont dans `Choix_familles.csv`. Pour comparaison, le pack contient aujourd'hui ≈ 60 000 entrées extraites, dont 14 200 traduites.

| Famille proposée | Mods | Entrées |
|---|---|---|
| VanillaExpanded | 162 | 40 446 |
| Alpha | 24 | 21 466 |
| Construction | 71 | 16 848 |
| Aoba | 49 | 13 645 |
| Medecine | 35 | 9 763 |
| Factions | 59 | 8 040 |
| Progression | 64 | 7 496 |
| CeleTech | 6 | 6 123 |
| Interface | 86 | 5 819 |
| Odyssey | 46 | 5 604 |
| Other | 30 | 4 603 |
| Psycasts | 40 | 4 269 |
| Vehicules | 20 | 4 214 |
| Biotech | 55 | 3 340 |
| Equipement | 36 | 3 146 |
| Colons | 39 | 2 856 |
| Biomes | 26 | 2 743 |
| Ideologie | 45 | 2 457 |
| Anomaly | 29 | 1 821 |
| Production | 26 | 1 104 |

Mods et entrées : à traduire seulement. Les cinq plus gros mods de chaque famille sont dans `Synthese_familles.csv`.

## Décisions prises

17/11/2026 :
- **Vanilla Expanded** :
  - une seule famille `VanillaExpanded` (dossier `FrenchPack_VanillaExpanded` existant) : le framework VEF ne peut être que dans une famille, et des mods comme Achievements, Christmas ou Anomaly Insanity n'entrent dans aucun thème (décision du 18/11/2026, qui remplace le découpage en six familles `VE_*` du 17/11) ;
  - Vanilla Psycasts Expanded va dans `Psycasts`, Vanilla Gravship Expanded dans `Odyssey`, Vanilla Vehicles Expanded dans `Vehicules` (gardés dans leur thème le 18/11). Vanilla Landmarks Expanded va aussi dans `Odyssey` (les sites remarquables viennent de ce DLC). Shavius's Vanilla Expanded Patches est dans `VanillaExpanded`.

  Les add-ons d'autres auteurs (Outposts, Warcaskets, Gerrymon's Props, VVE…) suivent la famille de leur mod central.
- **Ancienne famille `Other` répartie par thème**.
- **`Aoba`** remplace `Fortifications`, `DeadManSwitch`, `Exosuit` et `Cinders`, et reprend la série « Ancient … » de MO. Les mods principaux sont d'AobaKuma/AOBA et de (Bread) MO ; leurs add-ons d'autres auteurs (Control Spine, Praetor, armures CNEIO…) suivent. Exception : Engine Industries et RimThunder – Mobile Infantry vont dans `Vehicules`. Cinders, DMS et Exosuit sont aujourd'hui déployés comme mods séparés : il faudra activer `Aoba` à leur place.
- **`Odyssey`** et **`Anomaly`** sont des familles par thème DLC, reconnues au **nom** du mod. Une série ou un add-on l'emporte (chemins VPE, VQE Deadlife, VWE Bioferrite, CeleTech Shuttle Extension restent dans leur famille).

18/11/2026, relecture de toutes les lignes :
- `Armement` devient **`Equipement`** ; **`Cuisine`** est supprimée (ses mods sont répartis dans Colons, Production, Interface…).
- `Psycasts` ne garde que les psycasts : les mods d'animaux et d'Anima vont dans Biomes, Construction, Equipement ou Medecine, les rituels dans `Ideologie`.
- `Odyssey` : navettes, vaisseaux, vide spatial, quêtes spatiales ; les marchands « Orbital » vont dans `Factions` (ils existent sans le DLC).
- `Anomaly` : aussi le cube, les creepjoiners, les shamblers, le fleshmass, la viande tordue, Grimoires, Thaumaphagy.
- Hospitality, ses add-ons, Gastronomy et Hospital vont dans `Factions` (sauf Mechanoid Waiter → `Mecanoides`). RimForge et ses add-ons vont dans `Construction` (dépendance à Power Poles). More Useful Materials VFEFactory Patch → `Production`.
- Pas de famille Dubs Bad Hygiene (5 mods, ≈ 770 entrées) : DBH et ses add-ons sont dans `Colons` (Sewage Tanks compris), sauf Hospitality: Spa (`Factions`), Gravship Water Systems (`Odyssey`) et les correctifs de ferny (`Progression`).
- `Implants` devient « implants et médecine », puis est renommée `Medecine` (« médecine et implants », 29/11/2026, dossier `FrenchPack_Medecine`, packageId `dibolic.FrenchModsPack.Medecine`) : soins, maladies, vaccins, survie, fertilité et grossesse (Medical Expansion – Vaccines, Choose Your Medicine, Therapy, Death Rattle, Life Support…), plus More Useful Injection et les outils d'affichage médicaux (Disease Immunity Progress Tracker, Better Health Tab Forked, More Medical Information, Letter Permanent Injury, Mod Medicine Patch, Healer Mech Serum Choice). Restent ailleurs : Hospital (`Factions`), les mods d'enfants (`Biotech`). Shard Psylink Neuroformer va dans `Anomaly`. Les mods du biosculpteur (Faster Biosculpter Pod, BioSculptingPlus, Biosculpter Detox, Selective Bioregeneration, Bioform Matrix, Biosculpter Pod and Neural Supercharger Variations…) vont aussi dans `Implants` : ses cycles servent surtout au soin. Forien's Naturalize Genome (gènes) reste dans `Biotech`.
- `Colons` garde la romance, l'hygiène (DBH), les enfants, l'apparence, le combat des colons et les compétences ; All Production Gives XP et Auto Analyze vont dans `Production`, Smarter Capture Them dans `Factions`.
- `Mecanoides` : Repair Hubs et Reverse Engineered Region Adjusters vont dans `Construction` ; Civilian Mechlord Apparel rejoint `Mecanoides` ; Tinkering Bench and Biohacking Station reste dans `Equipement` (biocodage et qualité, pas les mécas).
- **`Biotech`** remplace `Genes` et `Mecanoides` (gènes, xénotypes, mécanitors) et reprend les mods sur les enfants : Childhood Backstories, Growth Moment Reroll, Helicopter Parenting, More Immersive Children, Childrens Drawings, Floordrawings, Tribal Crib, Orphanage and Daycare… Birth Quality Lifespan Fix et Pregnancy Attitude restent dans `Implants` avec la grossesse. Le dossier `FrenchPack_Genes` sera renommé (rien n'est encore publié).
- **Flooring Floors** (10 469 entrées) et **Flooring floor patches** (1 833) restent dans `Construction` et seront traduits **avec un outil**. 95 % du volume vient des patchs de matériaux (ExtraStone, Glitterstone, Gemstones, Expanded/Extended Woodworking, Alpha Biomes…) ; les descriptions se répètent (184 distinctes sur 6 221) et les libellés combinent matériau et motif (« sapphire crosshatch M tile »). Prévu : mémoire de traduction dans l'extracteur (même anglais → même français), générateur de libellés à partir d'une table des motifs et d'une table des matériaux (gabarit « … de <matériau> » pour éviter les accords), noms de matériaux repris de nos traductions des mods sources, à traduire avant. Qux (620 entrées, cœur seulement) sert de référence.
- **`Alpha`** n'est pas découpée (24 mods, ≈ 21 500 entrées) : c'est une série cohérente, et la taille d'un mod de traduction ne pose pas de problème (fichiers XML texte, chargement conditionnel par `IfModActive`).
- Les mods inactifs de série sont gardés (69 mods : les 37 de ferny, Ascension Megacorp, les VE non activés…) : le pack est publié et un joueur peut les activer. Un mod inactif listé dans `Choix_familles.csv` est gardé aussi (27/11/2026 : Mushroom Beer, téléchargé pour la cohérence avec Talias Brewery). Un mod tout juste téléchargé demande un scan complet (sans `-SkipScan`).
- Tous les mods de ferny vont dans `Progression`, y compris ses mods inactifs (16 de plus, ≈ 1 200 entrées).
- Ce qui traite exclusivement de la prison va dans `Factions` (Arrest Here!, Prison Commons, Prisoners Should Fear Turrets…).
- L'abattage (slaughter) va dans `Production`. Ce qui concerne les animaux va dans `Biomes` (dressage, apprivoisement, Animal Tab…), sauf les constructions (lits pour animaux → `Construction`). Restent à part par choix : EPOE surgeries for animals (`Implants`), Livestock Traders et Mechs and Animals for NPC Factions (`Factions`), Style Revised – Animalist (`Ideologie`), Prisoner Jumpsuits (`Equipement`).

19/11/2026 :
- **Requalifier un mod isolé pendant la traduction** : un mod qui n'appartient à aucune série (même série de mods ou même auteur, add-on d'un mod central) peut changer de famille si ses textes relèvent surtout d'une autre famille. Exemple : un mod classé `Other` d'après son nom, dont presque tous les textes portent sur des implants, passe dans `Implants`. Les mods d'une série et leurs add-ons ne bougent pas. Pour requalifier :
  1. **proposer le déplacement à l'utilisateur et attendre sa confirmation**, avant tout autre changement : on évite un travail qui pourrait être annulé. Donner le mod, la famille actuelle, la famille proposée, et pourquoi (ce que disent ses textes) ;
  2. une fois confirmé, ajouter une ligne dans `Choix_familles.csv` ;
  3. lancer `New-Inventaire.ps1 -SkipScan -SkipMeasure`, puis `Export-Families.ps1` ;
  4. relancer `Sync-Translations.ps1`.

## Décisions à prendre

Aucune pour l'instant. Le découpage est reporté dans `Families.json` (18/11/2026) par `Export-Families.ps1`.

## Limites

- Hors Vanilla Expanded, Alpha et DMS, les volumes non mesurés sont des estimations.
- Les textes des patchs C# et ceux générés par le code du jeu ne sont pas comptés (voir `TranslationExtractTool\README.md`).
- Un mod de traduction est reconnu à son nom (`[Fr]`, French, traduction…) ou à l'absence de contenu propre. Ses cibles viennent de ses `LoadFolders*.xml` (`IfModActive`) et de ses dépendances.

## Mods populaires à ajouter (`New-Popularite.ps1`, 10/12/2026)

Classe les mods les plus suivis du Workshop qui déclarent la version du jeu et que le pack ne couvre pas, et fait le bilan des séries et auteurs suivis. À relancer quand on veut élargir le pack (une fois par mois suffit) :

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\Inventaire\New-Popularite.ps1
```

- **Sources** : pages du Workshop « plus d'abonnés » (30 pages de 30 mods), statistiques de l'API publique de Steam (sans clé ni compte), traductions françaises publiées, `work\inventory.csv` (relancer `New-Inventaire.ps1` avant si des mods ont été téléchargés).
- **Note sur 100** : abonnés actuels (60), abonnés des traductions françaises du mod (20), auteurs distincts du pack qui le citent en dépendance (compte double) ou en `loadAfter` (15), fidélité (5). Les rangs sont des centiles parmi les candidats.
- **Écartés** : mods du pack, français embarqué relu bon, sans texte, traductions, refus.
- **Sorties** : `Popularite.csv` (50 premiers, `-Top`, `-All`), `Popularite_series.csv` (tous les mods des séries suivies), `Popularite_synthese_series.csv` (une ligne par série : candidats, déjà dans le pack, abonnés, meilleur rang). Les colonnes `rangPrecedent` et `evolution` comparent au dernier lancement d'un jour précédent (`work\popularite\historique\`).
- **Tenus à la main** : `Series_suivies.csv` (auteur Steam et/ou recherche, filtre sur le titre), `Popularite_refus.csv` (mods à ne plus proposer ; `avecDependants` = `oui` écarte aussi tout mod qui l'exige, directement ou non : Humanoid Alien Races, choix de l'utilisateur du 10/12/2026), `Popularite_identifiants.csv` (packageId des mods non téléchargés ; le script liste ceux qui manquent).
- **Cadence** : Steam refuse les demandes trop rapprochées (erreur 429). Le script laisse 3 s entre deux pages, attend puis renonce si Steam insiste ; les dépendances restantes sont marquées `non lu` dans la colonne `exige` et un avertissement donne leur nombre. Relancer plus tard : les pages déjà lues restent en cache 30 jours (`-CacheDays` règle le cache des listes et statistiques).
- **Limites** : `textes` vaut `?` tant que le mod n'est pas téléchargé (le volume et l'absence de texte ne sont connus qu'ensuite) ; la demande francophone ne compte que les traductions rattachées à un mod (environ la moitié), hors gros packs ; un mod sans étiquette de version à jour n'apparaît pas, même si une reprise existe.
- Un candidat retenu passe ensuite par le circuit habituel : abonnement et téléchargement par l'utilisateur, `New-Inventaire.ps1`, famille validée, `Export-Families.ps1`. Un mod téléchargé mais inactif n'entre dans l'inventaire que si sa série est couverte.
