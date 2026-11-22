# Dette de traduction

Écarts aux règles de [`Conventions.md`](Conventions.md) dans les mods **déjà traduits** (`TranslationExtractTool\out\`), à reprendre plus tard. Les nouvelles traductions doivent suivre les règles directement : cette liste ne concerne que l'existant.

Premier relevé le 19/11/2026, sur les entrées traduites (hors `TODO` et hors commentaires), par recherche automatique. Rangé le 22/11/2026 : les points réglés sont dans « Déjà réappliqué », les vérifications faites dans « Historique des vérifications en jeu ». **Relecture globale du 22/11/2026** : toutes les détections relancées sur tout `out\` (mods traduits depuis le 19/11 compris), restes corrigés ; plus aucun écart ouvert. Les cas gardés volontairement sont dans [`Dette_gardes.csv`](Dette_gardes.csv), à ignorer lors du prochain relevé.

Plan :
1. À reprendre (écarts restants)
2. Décisions en attente
3. À vérifier en jeu
4. Travaux prévus sur l'outil et la synchro
5. Déjà réappliqué
6. Vérifié dans le code
7. Historique des vérifications en jeu
8. Cas gardés volontairement

## 1. À reprendre

**Aucun écart ouvert** au 22/11/2026 (relecture globale, voir « Déjà réappliqué »). Les détections à relancer après un lot de traduction ou un changement de règle sont décrites au point 8.

## 2. Décisions en attente

- **Remplacer le message officiel des navettes** (mis de côté le 22/11/2026, décision de l'utilisateur). Nos 10 navettes de mods disent depuis le 22/11 « {0} peut de nouveau décoller. » (tournure neutre, Conventions §6, voir « Déjà réappliqué »). L'officiel garde sa faute de genre sur sa propre navette (`PassengerShuttle`, Odyssey : « {0} est prêt à être lancé à nouveau. ») et sur le vaisseau gravitationnel (Keyed `GravshipReadyToLaunch`, nom choisi par le joueur). Remplacer l'officiel est possible : vérifié dans le code le 22/11/2026, pour une clé DefInjected comme pour une clé Keyed, le dernier fichier chargé l'emporte (`SetOrAdd`), et le pack est chargé après les DLC. Le jeu ajoute seulement une ligne « Duplicate … translation key » au rapport de traduction. Il faudrait un dossier du pack pour Odyssey (`ludeon.rimworld.odyssey`), qui n'existe pas encore dans `out\`.
- **Quêtes des mods « Ancient … »** : TKey `LetterLabelQuestFailed`… « does not exist » dans le rapport du 22/11/2026, à examiner.
- **Inclusive Skin Tones** : 25 clés Keyed signalées inutilisées par le rapport du 22/11/2026, à examiner (clés anciennes du mod ou erreur d'extraction).

## 3. À vérifier en jeu (utilisateur)

- **Accord au genre dans la grammaire** (`RulePackDef`, `{RECIPIENT_gender ? … }`) : confirmé par le code (`GrammarResolver.ResolveAllFunctions`), pas encore vu en jeu. Interactions de Romance on the Rim (« est resté·e un instant silencieux·se », « s'est endormi·e », « touché·e », « lui/elle aussi ») et éveil des Nés de la spirale (« rassuré·e »), à confirmer quand ils se présentent.
- **Côte à drogues d'EPOE** (« je me sens détendu·e ») : test du 22/11 faussé par Qux.traductions, actif et chargé après le pack, qui affiche son propre texte (« Côte (alcool) », sans accord). À refaire sans Qux.traductions.

## 4. Travaux prévus sur l'outil et la synchro

Relevé du 21/11/2026, `Inventaire\Traductions_tierces_modifications.csv`.

- **N° 1, images traduites** : traduire les 52 panneaux muraux (`DecalWord*`) de Vanilla Furniture Expanded - Props and Decor. Synchro prête depuis le 21/11/2026 : `out\<packageId>\Textures\` est copié au même chemin dans `T\<code>\Textures\` (dossier déjà chargé par `IfModActive`), `-Only <packageId>` pour un seul mod. **Fichiers d'essai en place** : les 52 images d'origine sont dans `out\vanillaexpanded.vfepropsanddecor\Textures\Things\Building\Decals\` (donc dans le pack), à remplacer par les images traduites. Autres images à texte des mods actifs : liste de candidats produite par `TextureTextScan\` (OCR, à relire). Revue de l'utilisateur du 21/11/2026 sur les 280 candidats : à traduire en plus, l'enseigne de bibliothèque d'Alpha Books (`sarg.alphabooks`, `Textures/Things/Building/ABooks_LibrarySign/`, `Graphic_Random` : 5 variantes sur 6 portent le mot, A « library », C, E, F « LIBRARY », D « Town Library » ; B n'a que des livres). Le reste est du bruit ou acceptable en anglais (logos, marquages, titres, captures d'aide).
- **N° 6, fichiers de mots** : **outil et synchro prêts le 21/11/2026** (README de l'outil, « Fichiers de mots »). Les `.txt` sont extraits dans `out\<packageId>\Languages\French\Strings\` (`TODO // EN: mot`), `rulesFiles` est extrait pré-rempli avec l'anglais, la synchro copie les `.txt` sans `TODO` au même chemin. Extraits pour l'instant : Vanilla Books Expanded (16 fichiers, 1 240 lignes) et Fer'Liebor (2 fichiers) ; les 16 autres mods concernés (VE Social Interactions, VFE Medieval 2, VFE Classical, VQE…, 243 fichiers au relevé, dont 169 noms de `hol.ultcolnames`) les recevront à leur prochaine extraction. Accord des titres de livres (VBE) : découper les listes (féminin, élision) comme l'officiel, à proposer à l'utilisateur avec les termes.
  - Mods déjà traduits concernés : seulement Spite the Sky: Fer'Liebor Xenotype (`sinner.xenotype.bun`). Ses prénoms `Names/FL_chosenNames` (41 mots : *scratch*, *ruin*, *plague*, *fang*…) et `Names/FL_niceNames` (19 : *crystal*, *rose*, *glow*…) restent en anglais alors que nos autres morceaux de noms sont en français (« griffe », « peste », « ardoise », « sang »). À traduire (Conventions §1, générateurs de noms), mots proposés à l'utilisateur avant. Spiralborn (`addie.spiralbornxenotype`) : noms inventés, rien à faire.
- **defName impossibles à écrire en clé DefInjected** (README de l'outil, « Limites connues ») :
  - **defName commençant par un chiffre** : la clé écrite comme balise (`<2S38_Tank_Turret.label>`) n'est pas du XML valide et le jeu rejette tout le fichier. Solution : la forme `<rep><path>…</path><trans>…</trans></rep>`, acceptée par le jeu, que l'outil n'écrit pas encore (ni `--fill-tm`). Aucun cas dans `out\` au 21/11/2026.
  - **defName contenant un point** (ajouté le 22/11/2026) : le jeu coupe la clé au premier point (`path.Split('.')[0]` dans `DefInjectionPackage`) et ne trouve pas la def. Aucune forme de clé ne contourne ce découpage, `<rep><path>` compris. Cas actuel : Some More Jobs (`yoann.somemorejobs`), menu de réglages `XmlExtensions.SettingsMenuDef` « Yoann.SomeMoreJobs » (1 055 clés extraites, 127 déjà traduites et refusées par le jeu). Solution pour les menus XML Extensions, vérifiée dans le code d'XmlExtensions le 22/11/2026 : chaque élément (`label`, `tooltip`, `text`, `message`) accepte une clé de traduction (`tKey`, `tKeyTip`, `tKeyMessage`) et affiche le texte Keyed de la langue active s'il existe, sinon l'anglais. L'outil écrirait donc un patch du pack qui ajoute ces `tKey` au menu, et nos traductions en Keyed français : rien ne change pour un joueur dans une autre langue. Pour les autres types de defs, seul un patch qui remplace le texte anglais est possible (il s'applique quelle que soit la langue). À relire avant : les 67 `defaultValue` et le `value` extraits sont des valeurs de réglage, peut-être pas du texte affiché.

## 5. Déjà réappliqué

**Le 19/11/2026, partout :**
- Ponctuation française : « », espace insécable avant `: ; ! ?`, apostrophe droite, `...`. Script `TranslationExtractTool\Fix-Typography.ps1`, à relancer après chaque lot.
- `JobDef.reportString` en minuscules (24 corrigés, même script).
- Noms de recherche en minuscules, onglets Better Architect, narrateurs de Progression.
- Termes changés le 19/11 : sarcophage de guerre, lanceur incendiaire, deepchem, mucus, glande à mucus.
- « pion » → « colon » (1 cas).
- Ancient Corps : noms de compagnies en minuscules (9), car ils sont insérés en milieu de phrase. USAC : noms de produits avec majuscule (16), car ils sont affichés tels quels. Voir Conventions §2, « Interfaces des mods ».
- Ordres de fabrication (`RecipeDef.jobString`) à la 3e personne comme l'officiel : 100 « Gestation d'un mécha. » → « Produit un mécanoïde. » (forme de Biotech), 7 « Fabrication de… » → « Fabrique des… ».
- « mécha » → « méca » partout (0 restant) ; « méca » → « mécanoïde » dans les textes longs (descriptions, lettres, règles, messages de plus de 40 caractères), 178 remplacements.
- Tiret long : les 2 cas réécrits (parenthèses, virgules). Tourelles de véhicules : les 177 majuscules relevées étaient des modes de tir (`fireModes.N.label` : « Rafale », « Auto », « Coup seul »), affichés tels quels par Vehicle Framework ; elles restent. Les noms de tourelles sont déjà en minuscules.
- Majuscules : 809 libellés passés en minuscules (objets, effets de santé, recettes, humeurs, gènes, capacités, statistiques, titres et permis, souhaits de Character Development, décorations d'Aquariums, groupes de Better Research Menu…). Noms propres, noms de modèles et types non vérifiés exclus. Reste à relire : point 1.
- Pluriels des PawnKind : 491 `labelPlural` et `labelFemalePlural` écrits (règles du pluriel, noms propres invariables, mots composés). Le pluriel féminin part du `labelFemale` quand il existe. Les autres formes (`labelFemale`, `labelMale`, stades de vie) suivent la casse du `label`.

**Le 20/11/2026 :**
- « méca » → « mécanoïde » dans 48 libellés et messages courts où la forme complète tient (limite de longueur respectée, ou pas de limite). Types non vérifiés contrôlés dans le code : onglets de recherche, colonne de tableau et catégories de Tweaks Galore passés en minuscules (sauf « Dead Man Switch » et « Spirale dorée », noms propres).

**Le 21/11/2026 :**
- Descriptions de recherche, comme l'officiel : 1 913 descriptions à l'infinitif reprises (46 mods, surtout Progression). « Apprendre à… » → « Vous apprend à… » (67), les autres → « Vous permet de… » (« Fabriquer des X » → « Vous permet de fabriquer des X ») ; 12 « Permet de » → « Vous permet de » ; 3 phrases suivantes à l'infinitif reprises à la main (« Vous permet aussi de… »).
- **« méca » dans la série Aoba et les extensions de DMS** (DMS, Fortified, USAC, Cinders, Exosuit…) : *mecha* / *mech* y désigne souvent des robots de type Gundam, pas les mécanoïdes de RimWorld. 106 remplacements du 20/11 rétablis, puis *mech* / *mecha* → « mécha » (207 entrées : 181 où l'anglais dit *mech*, 26 d'après le contexte : textes chinois de More Upgrades, antennes relais, armes géantes de Cinders) ; 13 textes mixtes gardent « mécanoïde » là où l'anglais dit *mechanoid*. Les remplacements hors Aoba restent valables (Progression Robotics, EPOE…).
- **Formes des PawnKind** (Conventions §6) : rien ne reste à faire.
  - Féminins (`labelFemale` identique au masculin), 449 relevés (lifeStages compris), race de chaque PawnKind lue dans les defs : 91 féminins écrits pour les humains et les animaux, avec leur pluriel, dans le style de l'officiel, qui féminise les grades et les rôles (« soldate », « cheffe », « grenadière impériale », « gardienne stellaire ») : chasseuse, milicienne, policière, tireuse, sergente, lieutenante, caporale, commandante, vétérane, agente, officière, maîtresse de cérémonie, lapine, chatonne… ; 250 mécanoïdes et drones sans genre ; 108 gardés : épicènes (mercenaire, capitaine, garde, escorte, esclave, sbire, janissaire, cataphractaire, sniper, responsable, médecin), noms de modèles (Zyklop…), collectifs (« troupes de choc », « unité de… »), races et animaux inventés (frystelk, tolvyr, caelys, scire), « colon » et « mechanitor » (pas de féminin dans l'officiel), « défenseur stellique » (l'officiel n'en donne pas).
  - Décisions : dragoons humains de DMS et de Mobile Dragoon Restored accordés (« dragoon urbaine », « dragoon exilée », « dragoon rebelle impériale », « dragoon de combat principale » ; pluriel masculin « dragoons de combat principaux ») ; « Fantassin Cyanith », « voyou », « docker », « séraphin de soufre », « ange déchu » restent au masculin.
  - Corrigé : « majeur » → « major » (VFE Pirates, grade *major*) ; Protocol Anomaly et Control Spine alignés sur l'officiel : « défenseur/gardien stellaire », « cataphracte » ; 251 `labelMalePlural` identiques au singulier mis au pluriel (`labelPlural` repris quand il existe) ; « boïdes Verling » (DMS) ramené à « oiseaux Verling », comme le libellé ; Progression : « casque prestige de chevalier stellaire » (Attire et sa version LESS), « sarcophage de guerre cataphracte » (Arsenal). Plus aucun « stellique » ni « cataphractaire » dans `out\`.
  - Les 94 « sûrs » du relevé sont des noms de modèles DMS entre guillemets (« BR-4 « Gorod » »), invariables.
- **_Deadlife_ traduit « vie-morte »** (Glossaire : « poussière de résurrection ») : 67 textes repris dans 17 fichiers (Lucy's Implants, ReSplice Core, Alpha Armoury, Progression: Bionics, ProgressionLESS: Bionics, dont « mort-vie »), sur le modèle déjà en place (« obus de résurrection ») : « de vie-morte » → « de résurrection » (« bombe de résurrection implantée », « griffe au venin de résurrection »), « poussière de résurrection », symbole et adjectif d'arme « résurrection ». Il ne reste aucun « vie-morte » dans `out\`.

**Le 22/11/2026 :**
- **Accord au genre du colon** (Conventions §6) : 640 textes candidats relus un par un (relevé à jour, dont 302 lignes de Romance on the Rim), environ 210 accords posés dans 14 mods (Cinders, DMS, USAC, Taktikmagier, Vengeance, Charmweavers, Romance on the Rim, EPOE, Worksites, More Phytokin, Spiralborn, Brimstone Angels, Auraeyl, Capture Expansion), synchronisés. Copie avant modification dans le scratchpad (`bak\genre_*.tgz`).
  - Accordé : participes et adjectifs (`venu{PAWN_gender ? : e}`), métiers et noms de personne (`{PAWN_gender ? ouvrier : ouvrière}`, « un/une enfant »), pronoms écrits en dur (`{PAWN_gender ? Il : Elle}`, « lui/elle »), élision devant le pronom (`{PAWN_gender ? S'il : Si elle}` au lieu de `S'[PAWN_pronoun]`), objets mal placés (`on [PAWN_objective] a formé` → `on l'a formé{PAWN_gender ? : e}`, `lui a appris`). Préfixe du texte anglais : `PAWN`, `RECIPIENT`, `INITIATOR`, `OTHERPAWN`, `initiator` (minuscule dans Romance on the Rim).
  - Laissé tel quel : accords au pluriel de deux colons (« [INITIATOR] et [RECIPIENT] sont assis », masculin par défaut, pas de syntaxe pour deux genres) ; personnes dont le genre n'est pas connu du texte (« mon maître », « mon asservi », demandeur de quête, tisseur de charme capturé) ; noms au genre fixe voulus par le mod (« ange déchu », « Fils sacré », « une servante » en rêve, « colon »).
  - Vérifié en jeu : humeurs et historiques. Grammaire : point 3.
- Description de l'implant de côte à drogues d'EPOE : « distributeurs de flocons » → « distributeurs de Flake » (nom officiel de la drogue).
- Adjectifs de trait des armes uniques (Cinders, Alpha Armoury) : adjectif ou tournure « à … », jamais un nom seul (Glossaire).
- Message de fin de recharge des navettes (`CompLaunchable.cooldownEndedMessage`, 10 navettes dans 6 mods : guilde, DMS, Orca, TTSS, SOA, transport Odyssey) : « {0} est de nouveau prêt à décoller. » → « {0} peut de nouveau décoller. », car `{0}` est souvent féminin (« Navette de la guilde »). Règle ajoutée à Conventions §6. Sunset Technology (encore à `TODO`) suivra la règle à sa traduction.
- **Majuscules en doute** (Conventions §2) : les 132 libellés en doute relus un par un. 79 passés en minuscules (109 remplacements avec les formes des PawnKind), 17 mods synchronisés : « pylône LUM », « missile Hellfire », « nœud génétique - VIPER », « génétique Fer'Liebor », « clé d'archonexus I », « station Trashpan », « combinaison NBC », « ration C », « composant T/R », recettes DMS (« fabriquer du polyester ×50 », « produire un automatroïde Molot »), « industriels de Nara » (culture et style en minuscules dans l'officiel), « roquette S8 80 mm », « augmentation Forteresse active », « châssis Eidolon », « disrupteur subsonique LRSD-30 », PawnKind « logisticien Cyanith »…, « ingestor » (nom de mécanoïde), « pack du chasseur IEM ». 53 gardés (point 8). Copie avant modification : scratchpad `bak\caps_doute_*.tgz`.

- **Relecture globale** (toutes les détections relancées sur tout `out\`, y compris les mods traduits après le relevé du 19/11) ; 33 mods synchronisés, 209 fichiers relus en XML valide. Copies avant modification : scratchpad `bak\audit2_pk_*.tgz`, `bak\caps2_*.tgz`.
  - Raccourci `§RP{…}` non développé dans 6 interactions de Romance on the Rim (« {RECIPIENT_gender ? : e}P{taquin|taquine} », signalé par l'utilisateur) : corrigé, et le script d'accord corrigé (ordre des remplacements). Aucun autre cas.
  - « méchanitor » → « mechanitor » (terme officiel, Glossaire) : 51 occurrences dans Lucy's Implants (`lts.i`) et EBSG Framework.
  - Formes des PawnKind remplies par la mémoire de traduction avec le masculin singulier (52) : « vétérans / vétérane », « généraux / générale » (VFE Pirates, VQE Deadlife), « agents / agente » (Protocol Anomaly), « adjoints / adjointe », « bandits » (VFE Settlers), « espadons » (VFE Medieval 2), « patients / patiente » (VQE Ancients), « trafiquante de reins » (Romance on the Rim), « mechanitors fous / mechanitor folle » (Warqueen Mech Wife).
  - Majuscules des mods traduits après le 19/11 : 109 libellés en minuscules, d'après l'officiel pour les types du jeu (objets, verbes « standard », raccourcis clavier, sujets d'idéologie, objets du monde, incidents, mèmes, couleurs, colonnes, effets de santé, recherches) et d'après le code pour les types des mods qui passent par `LabelCap` (Vehicle Framework : motifs, catégories d'amélioration, stats de véhicule ; Tweaks Galore ; Aquariums ; expertises de VSE ; capacités de VEF). 89 gardées (types affichés tels quels, noms propres : `Dette_gardes.csv`).
  - Tiret long de DMS (« enflammer — et enflammera — ») → parenthèses.
  - `mlie.removeallbodyparts` (Remove All Bodyparts) : 2 minuscules corrigées dans `out\`, sans effet sur le pack : le mod est exclu (français embarqué à jour, `Inventaire_mods.csv`) et n'appartient à aucune famille.

- **Relevé mis en script** : `Audit-Dette.ps1` (point 8). Son premier passage a trouvé 2 restes que la relecture globale avait manqués : 14 libellés d'armes DMS encore en majuscule (« Fusil d'assaut de mécha » : le passage du 19/11 ne visait que la valeur d'alors, changée ensuite par méca → mécha), passés en minuscules et synchronisés ; 12 « mécas » au pluriel dans les noms de recherche de ProgressionLESS: Robotics, gardés (limite de longueur).

## 6. Vérifié dans le code (décompilation)

- `JobDef.reportString` (19/11/2026) : le jeu met la majuscule (`Pawn.GetJobReport()` et la file d'attente appellent `CapitalizeFirst()`). Les minuscules sont correctes.
- Libellés des interfaces propres aux mods (19/11/2026) : résultats dans Conventions §2, « Interfaces des mods ». À vérifier de la même façon pour tout nouveau type de def propre à un mod, avant de changer sa casse.
- `{X_gender ? … }` (22/11/2026) : résolu dans les textes formatés et dans les textes de grammaire quand le mod fournit les constantes du colon (`GrammarResolver.ResolveAllFunctions`, `RulesForPawn`).
- Clé en double (22/11/2026) : DefInjected et Keyed, le dernier fichier chargé l'emporte (`SetOrAdd`), avec une ligne « Duplicate » dans le rapport ; pour une liste entière, le fichier est abandonné.
- defName à point (22/11/2026) : la clé DefInjected est coupée au premier point (voir point 4).
- defName commençant par un chiffre : clé écrite comme balise XML invalide, tout le fichier est rejeté (point 4 ; limites n° 9 et 18 du README de l'outil).

## 7. Historique des vérifications en jeu

**21/11/2026** (utilisateur, 20 packs déployés, rapport `mods_audit\TranslationReport.txt`) :
- Chargement des dossiers `T/<code>` par `LoadFolders.xml` : confirmé, le rapport cite les fichiers des dossiers `T/<code>` et les textes s'affichent.
- « » et espace insécable : rendu correct, pas de signe seul en début de ligne (tentes, muraille, recherches, « Zyklop »).
- Erreurs du rapport venant du pack :
  - corrigé : listes entières rejetées sur les champs sans `[TranslationCanChangeCount]` (106 entrées : `customEffectDescriptions`, `traitAdjectives`, `tips`, `namerLabels`…), converties en clés indexées ; handle `comps.ThingComp` au lieu de `comps.CompLaunchable` (19 clés de navettes). Outil corrigé (README de l'outil) ;
  - corrigé (décision du 21/11/2026) : MSE2 retire des defs EPOE et renomme leurs anciens noms vers les defs vanilla (`AdvancedPowerArm` → `BionicArm`…) ; nos textes EPOE se reportaient alors sur les implants vanilla. Les clés des defs retirées (`Inventaire\Defs_retirees.csv`, tiré des `Removals.xml` de MSE2) ne sont chargées que sans MSE2 (« vat.epoeforked sans mse2.core ») : 192 clés ;
  - attendu, sans effet en jeu : defs introuvables (≈ 2 200) et handles absents (≈ 300), contenu conditionnel traduit pour les joueurs qui ont la dépendance (CE, compatibilités `IfModActive`, defs EPOE retirées par MSE2) ; dossiers de types absents (CE, HAR, VBE…) ; quelques chemins indexés décalés par les patchs d'autres mods (`stats.parts.N`, `thinkRoot.subNodes…`) ; doublons `x` / `x-0` des deux passes d'extraction (31).

**22/11/2026** (utilisateur, captures dans `mods_audit\Analyses traductions\Controle lot 2` et `Controle Accord X_gender`, rapport `TranslationReports\TranslationReport_2026-11-22.txt`) :
- Listes indexées : effets des gènes (Starjack « légère sensibilité à l'oxygène », Spiralborn « peau kintsugi »), astuces des écrans de chargement (`Ferny_AchtungTips.tips.0`, `Nikolai_VPETips.tips.1`) en français. Le rapport n'a plus aucune liste refusée ni clé « NoTranslate ».
- Navettes (`CompLaunchable`) : message de fin de recharge en français (accord : point 2).
- MSE2 + EPOE : implants vanilla avec leurs noms officiels (« bras bionique ») ou ceux de MSE2. Les 18 « Def has been renamed » restants viennent de Qux.traductions (actif pendant ce test) et du français embarqué d'EPOE, plus du pack.
- Research Reinvented, catégorie `Clinical` : « Clinique » s'affiche.
- Room Quality Colors (`crtdgd.roomqualitycolors`) : aucune balise `<color>` visible, sur tous les niveaux (de « un peu sale (3/5) » à « merveilleuse (10/10) », « fastueuse (8/9) » avec 120009). Le gizmo coupe par la fin un nom de pièce long ou une grande valeur (« Cellule de confinement, spectaculaire (9/1… »), sans balise visible. Accepté tel quel : raccourcir rendrait les libellés artificiels. « assez riche (4/9) » avec une richesse à 5 chiffres ne peut pas se produire en jeu.
- Armes uniques Cinders : adjectifs de trait en français dans les noms générés (« Fantôme aigle », « Fumée à auto-visée »).
- Accord au genre : historiques Cinders et humeur d'humiliation (Worksites) accordés.
- Nouvelles erreurs du pack dans le rapport, venues des mods traduits depuis : Some More Jobs (point 4), quêtes « Ancient … » et Inclusive Skin Tones (point 2).

## 8. Cas gardés volontairement

**Relevé** : `Audit-Dette.ps1` (lecture seule de `out`, écrit `InventaireworkDette_releve.csv`, Claude peut le lancer). Il relève sur toutes les entrées traduites :
- syntaxe : raccourcis non développés (`§`, `}P{`), `{X_gender ? …}` sans `:`, accolades et crochets non appariés, `S'[X_pronoun]`, `[X_objective] a`, `TODO` dans un texte ;
- termes : « vie-morte », « stellique », « cataphractaire », « pion », « méca(s) », « méchanitor », « mécha » hors famille Aoba, message des navettes au masculin, tiret long ;
- majuscule initiale d'un `label` (hors types affichés tels quels, Conventions §2) ;
- descriptions de recherche à l'infinitif, `jobString` au nom ;
- accord au genre : participe après un symbole de colon sans `{X_gender ? …}` ;
- PawnKind : pluriel identique au singulier, féminin identique au masculin.

Usage : `-Only '<packageId>,<Famille>'` après un lot (Methode.md, étape 6), relevé complet après un changement de règle ; `-IncludeKept` montre aussi les cas gardés ; `-AddToKept -KeptReason '…'` ajoute le relevé aux cas gardés (après relecture complète) ; `-PruneKept` retire les cas gardés qui ne sont plus relevés.

**Cas gardés** : [`Dette_gardes.csv`](Dette_gardes.csv) (`;`, UTF-8 BOM : point, décision, packageId, type, clé, valeur), ignorés par le relevé. Il remplace `Dette_mods.csv` (comptes par mod du 19/11, tous repris). Au 22/11/2026, 582 entrées, et le relevé complet ne remonte **aucun écart** :

| Point | Entrées | Raison |
|---|---|---|
| Formes des PawnKind | 402 | mécanoïdes et drones sans genre (relus le 21/11 avec la race de chaque PawnKind), épicènes (« mercenaire », « espadon », « bandit »), collectifs et pluriels invariables (« troupes de choc », « bernard-l'ermite », « artillerie »), races et animaux inventés |
| Majuscules des libellés | 149 | noms propres et de modèles (unités DMS, « Exosuit Praetor », « Rim of War »…), types affichés tels quels vérifiés dans le code (munitions d'Ancient Corps, approche de grossesse de VEF), affichage non vérifié (`AmmoSetDef` de CE, `MVCF.ModDef`, catégories de VFE Props, gravships de départ de VGE, tables de Stats, libellés d'interactions de Romance on the Rim). Les types affichés tels quels connus sont ignorés d'office par le script. |
| Accord au genre du colon | 15 | genre inconnu du texte (« Mon asservi est parti »), participe accordé à un autre nom, ou accord juste (« s'est demandé ») |
| Termes | 12 | « mécas » dans les noms de recherche de ProgressionLESS: Robotics : « mécanoïdes » dépasserait la limite de 26 caractères (règle Conventions §1) |
| Tiret long | 3 | « — » de tableau (Infocard+), modèle anglais de Fortified |
| Descriptions de recherche | 1 | infinitif sujet de la phrase (« Installer des tourelles… offre ») |

Relecture globale du 22/11/2026 (avant le script) : 0 erreur de syntaxe (les « qu'[PAWN_pronoun] » sont corrects, seul « S'[pronoun] » est relevé), 0 terme écarté ; les 2 accords relevés sont justes (« s'est léché les lèvres », « s'est demandé »), la description de recherche à l'infinitif est un sujet (« Installer des tourelles… offre »).

### Détail des majuscules gardées avant le 22/11

- **53 en doute gardés le 22/11/2026** : noms de modèles DMS (Pioneer, Sniper, Kanonier, Jaeger, Grenadier, Arquebusier, Lady, Armiman, Maiden, Zabor, Gardien, Flameblaster, Zyklop Claymore, Stugna ATGM, Scorer MLS), « Exosuit Praetor » (nom de mod), recherches « Dead Man's Switch », « Rim of War », onglet « Dead Man Switch », chanson « Dayung Sampan », munitions d'Ancient Corps (« Balle Barrikada »… : `CompAmmoSwitch` affiche le libellé tel quel dans un menu, vérifié dans le code de Fortified), approche de grossesse de Charmweavers (affichée telle quelle par VEF, comme « Normal » dans le jeu), messages de bug de Better Architect (« Bug : prévenir Ferny. »), `AmmoSetDef` de CE et `MVCF.ModDef` (affichage non vérifié). Liste : `Dette_gardes.csv`.
- **103 gardés volontairement ou non vérifiés** (liste : `Dette_gardes.csv`) :
  - noms propres et noms de modèles : Krepost, Okhotnik, Gecko, Zyklop, Praetor, Ronin, Fer'Liebor, N.A.C.S., MechTechs, régions de VFE Classical (« République centrale »), boss « Papa rouge », Bestiagénie ;
  - types vérifiés le 20/11/2026 qui gardent leur libellé : fonds d'écran de VBE et emplacements de Sandy's RPG Inventory (affichés tels quels), faction louable de VEF (nom de faction), test de raid aérien de Fortified (débogage), et quelques types sans affichage trouvé (Adaptive Storage, MVCF, chant, culture) ;
  - noms de recherche gardés exprès (Yayo, Flake, noms de mods).

## Suivi

Quand un point est repris, le déplacer dans « Déjà réappliqué » avec la date ; une vérification en jeu faite va dans « Historique des vérifications en jeu ». Ajouter au point 1 tout nouvel écart découvert sur l'existant après un changement de règle.
