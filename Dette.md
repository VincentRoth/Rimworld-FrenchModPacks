# Dette de traduction

Écarts aux règles de [`Conventions.md`](Conventions.md) dans les mods **déjà traduits** (`TranslationExtractTool\out\`), à reprendre plus tard. Les nouvelles traductions doivent suivre les règles directement : cette liste ne concerne que l'existant.

Relevé du 19/11/2026, sur les entrées traduites (hors `TODO` et hors commentaires). Les chiffres viennent d'une recherche automatique : à remesurer avant de reprendre un point. La liste complète des mods concernés, sûrs ou en doute, est plus bas (« Mods concernés ») et dans [`Dette_mods.csv`](Dette_mods.csv) (`;`, UTF-8 BOM : point, certitude, famille, packageId, mod, nombre, exemples).

## Déjà réappliqué partout (19/11/2026)

- Ponctuation française : « », espace insécable avant `: ; ! ?`, apostrophe droite, `...`. Script `TranslationExtractTool\Fix-Typography.ps1`, à relancer après chaque lot.
- `JobDef.reportString` en minuscules (24 corrigés, même script).
- Noms de recherche en minuscules, onglets Better Architect, narrateurs de Progression.
- Termes changés le 19/11 : sarcophage de guerre, lanceur incendiaire, deepchem, mucus, glande à mucus.
- « pion » → « colon » (1 cas).
- Ancient Corps : noms de compagnies en minuscules (9), car ils sont insérés en milieu de phrase. USAC : noms de produits avec majuscule (16), car ils sont affichés tels quels. Voir Conventions §2, « Interfaces des mods ».
- Ordres de fabrication (`RecipeDef.jobString`) à la 3e personne comme l'officiel : 100 « Gestation d'un mécha. » → « Produit un mécanoïde. » (forme de Biotech), 7 « Fabrication de… » → « Fabrique des… ».
- « mécha » → « méca » partout (0 restant) ; « méca » → « mécanoïde » dans les textes longs (descriptions, lettres, règles, messages de plus de 40 caractères), 178 remplacements.
- Descriptions de recherche (21/11/2026), comme l'officiel : 1 913 descriptions à l'infinitif reprises (46 mods, surtout Progression). « Apprendre à… » → « Vous apprend à… » (67), les autres → « Vous permet de… » (« Fabriquer des X » → « Vous permet de fabriquer des X ») ; 12 « Permet de » → « Vous permet de » ; 3 phrases suivantes à l'infinitif reprises à la main (« Vous permet aussi de… »).
- Tiret long : Les 2 cas réécrits (parenthèses, virgules). Tourelles de véhicules : les 177 majuscules relevées étaient des modes de tir (`fireModes.N.label` : « Rafale », « Auto », « Coup seul »), affichés tels quels par Vehicle Framework ; elles restent. Les noms de tourelles sont déjà en minuscules.
- Majuscules : 809 libellés passés en minuscules (objets, effets de santé, recettes, humeurs, gènes, capacités, statistiques, titres et permis, souhaits de Character Development, décorations d'Aquariums, groupes de Better Research Menu…). Noms propres, noms de modèles et types non vérifiés exclus.
- Pluriels des PawnKind : 491 `labelPlural` et `labelFemalePlural` écrits (règles du pluriel, noms propres invariables, mots composés). Le pluriel féminin part du `labelFemale` quand il existe. Les autres formes (`labelFemale`, `labelMale`, stades de vie) suivent la casse du `label`.
- « méca » → « mécanoïde » dans 48 libellés et messages courts où la forme complète tient (limite de longueur respectée, ou pas de limite). Types non vérifiés contrôlés dans le code : onglets de recherche, colonne de tableau et catégories de Tweaks Galore passés en minuscules (sauf « Dead Man Switch » et « Spirale dorée », noms propres). **Le 21/11, 106 remplacements rétablis dans la série Aoba et les extensions de DMS** (DMS, Fortified, USAC, Cinders, Exosuit…) : *mecha* / *mech* y désigne souvent des robots de type Gundam, pas les mécanoïdes de RimWorld. Restent valables les remplacements hors Aoba (Progression Robotics, EPOE…).

## À reprendre

### 1. Majuscules des libellés (Conventions §2), avec relecture

809 libellés passés en minuscules le 19/11/2026 (voir « Déjà réappliqué »). Il reste :

- **Environ 130 en doute** : un autre mot porte une majuscule (souvent un nom propre : « … Cyanith », « Missile Hellfire »), à relire un par un. Le 21/11, 22 mots français isolés que le test prenait pour de l'anglais sont passés en minuscules ; les noms d'unités DMS (Pioneer, Sniper, Kanonier…) gardent leur nom, ce sont des noms de modèles (Conventions §2).
- **103 gardés volontairement ou non vérifiés** (comptés « sûrs » dans la liste plus bas, mais à ne pas corriger en bloc) :
  - noms propres et noms de modèles : Krepost, Okhotnik, Gecko, Zyklop, Praetor, Ronin, Fer'Liebor, N.A.C.S., MechTechs, régions de VFE Classical (« République centrale »), boss « Papa rouge », Bestiagénie ;
  - types vérifiés le 20/11/2026 qui gardent leur libellé : fonds d'écran de VBE et emplacements de Sandy's RPG Inventory (affichés tels quels), faction louable de VEF (nom de faction), test de raid aérien de Fortified (débogage), et quelques types sans affichage trouvé (Adaptive Storage, MVCF, chant, culture) ;
  - noms de recherche gardés exprès (Yayo, Flake, noms de mods).

### 2. Formes des PawnKind (Conventions §6)

491 pluriels écrits le 19/11/2026 (voir « Déjà réappliqué »). Il reste :

- **94 « sûrs » qui n'en sont pas** : noms de modèles DMS entre guillemets (« BR-4 « Gorod » »), invariables. Rien à faire.
- **Féminins (`labelFemale` identique au masculin), repris le 21/11/2026** : 449 relevés (lifeStages compris), race de chaque PawnKind lue dans les defs.
  - 91 féminins écrits pour les humains et les animaux, avec leur pluriel (`labelFemalePlural`), dans le style de l'officiel, qui féminise les grades et les rôles (« soldate », « cheffe », « grenadière impériale », « gardienne stellaire ») : chasseuse, milicienne, policière, tireuse, sergente, lieutenante, caporale, commandante, vétérane, agente, officière, maîtresse de cérémonie, lapine, chatonne…
  - 250 mécanoïdes et drones : sans genre, rien à faire.
  - 108 gardés : épicènes (mercenaire, capitaine, garde, escorte, esclave, sbire, janissaire, cataphractaire, sniper, responsable, médecin), noms de modèles (Zyklop…), collectifs (« troupes de choc », « unité de… »), races et animaux inventés (frystelk, tolvyr, caelys, scire), « colon » et « mechanitor » (pas de féminin dans l'officiel), « défenseur stellique » (l'officiel n'en donne pas).
- **Décisions du 21/11/2026** : dragoons humains de DMS et de Mobile Dragoon Restored accordés (« dragoon urbaine », « dragoon exilée », « dragoon rebelle impériale », « dragoon de combat principale » ; pluriel masculin « dragoons de combat principaux ») ; « Fantassin Cyanith », « voyou », « docker », « séraphin de soufre », « ange déchu » restent au masculin.
- **Corrigé le 21/11/2026** : « majeur » → « major » (VFE Pirates, grade *major*) ; Protocol Anomaly et Control Spine alignés sur l'officiel : « défenseur/gardien stellaire », « cataphracte ».
- **Corrigé le 21/11/2026, suite** :
  - 251 `labelMalePlural` identiques au singulier (oubliés par la passe des pluriels du 19/11) mis au pluriel : `labelPlural` repris quand il existe, sinon mêmes règles du pluriel ; « boïdes Verling » (DMS) ramené à « oiseaux Verling », comme le libellé ;
  - Progression : « casque prestige de chevalier stellaire » (Attire et sa version LESS), « sarcophage de guerre cataphracte » (Arsenal). Plus aucun « stellique » ni « cataphractaire » dans `out\`.

### 3. Accord au genre du colon (Conventions §6)

- 295 textes traduits visent un colon (symboles `PAWN_`, `INITIATOR_`…, ou humeur à la 1re personne). Aucun n'utilise `{PAWN_gender ? … }`.
- Sûrs : 74 textes avec un participe ou un adjectif au masculin seul (Cinders 25, DMS 14, USAC 9, Vengeance 8…). En doute : 221 textes qui visent un colon sans accord, à relire.
- **Méthode** : relecture au cas par cas, famille par famille, en commençant par Aoba.



### 4. « méca » dans les libellés (Conventions §1)

**Série Aoba et extensions de DMS : réglé le 21/11/2026.** *mech* / *mecha* → « mécha » (207 entrées : 181 où l'anglais dit *mech*, 26 d'après le contexte : textes chinois de More Upgrades, antennes relais, armes géantes de Cinders) ; 13 textes mixtes gardent « mécanoïde » là où l'anglais dit *mechanoid*.

Hors Aoba : Règle du 19/11/2026 : « mécanoïde » partout où il tient, « méca » seulement si la place manque vraiment. Le 20/11, 48 sont passés en forme complète. Il reste 30 « méca » : 28 libellés qui dépasseraient leur limite (noms d'armes montées de DMS surtout, boutons) et le titre court USAC « technicien méca », affiché à côté du nom du colon. À garder sauf si la limite est revue.

### 5. *Deadlife* traduit « vie-morte » (Glossaire) : repris le 21/11/2026

**Repris** : 67 textes dans 17 fichiers (Lucy's Implants, ReSplice Core, Alpha Armoury, Progression: Bionics, ProgressionLESS: Bionics, dont « mort-vie »), sur le modèle déjà en place (« obus de résurrection », « module cracheur de résurrection ») : « de vie-morte » → « de résurrection » (« bombe de résurrection implantée », « griffe au venin de résurrection »), « poussière de résurrection », symbole et adjectif d'arme « résurrection ». Il ne reste aucun « vie-morte » dans `out\`.


Relevé du 21/11/2026 : 63 entrées traduites disent « vie-morte » (« bombe de vie-morte implantée », « griffe au venin de vie-morte »), alors que le glossaire (validé, officiel) dit « poussière de résurrection ». Mods : Lucy's Implants (`lts.i`, 13 fichiers), Progression: Bionics, ReSplice Core. Corrigé dans Utility Columns. **Méthode** : remplacer selon le sens (« poussière de résurrection », ou « de résurrection » en complément : « bombe de résurrection implantée »), en vérifiant les longueurs, puis synchroniser ces trois mods.

## Vérifications et décisions en attente

Règles appliquées ou prévues dont l'effet n'est pas encore confirmé.

**Vérifié en jeu le 21/11/2026 (utilisateur, 20 packs déployés, rapport de traduction)**
- Chargement des dossiers `T/<code>` par `LoadFolders.xml` : confirmé, le rapport cite les fichiers des dossiers `T/<code>` et les textes s'affichent.
- « » et espace insécable : rendu correct, pas de signe seul en début de ligne (tentes, muraille, recherches, « Zyklop »).
- Rapport de traduction du jeu (`mods_audit\TranslationReport.txt`), erreurs venant du pack :
  - corrigé : listes entières rejetées sur les champs sans `[TranslationCanChangeCount]` (106 entrées : `customEffectDescriptions`, `traitAdjectives`, `tips`, `namerLabels`…), converties en clés indexées ; handle `comps.ThingComp` au lieu de `comps.CompLaunchable` (19 clés de navettes). Outil corrigé (README de l'outil).
  - attendu, sans effet en jeu : defs introuvables (≈ 2 200) et handles absents (≈ 300), contenu conditionnel traduit pour les joueurs qui ont la dépendance (CE, compatibilités `IfModActive`, defs EPOE retirées par MSE2) ; dossiers de types absents (CE, HAR, VBE…) ; quelques chemins indexés décalés par les patchs d'autres mods (`stats.parts.N`, `thinkRoot.subNodes…`) ; doublons `x` / `x-0` des deux passes d'extraction (31).
  - corrigé (décision du 21/11/2026) : MSE2 retire des defs EPOE et renomme leurs anciens noms vers les defs vanilla (`AdvancedPowerArm` → `BionicArm`…) ; nos textes EPOE se reportaient alors sur les implants vanilla. Les clés des defs retirées (`Inventaire\Defs_retirees.csv`, tiré des `Removals.xml` de MSE2) ne sont chargées que sans MSE2 (« vat.epoeforked sans mse2.core ») : 192 clés.

**À vérifier en jeu (utilisateur)**
- Accords `{PAWN_gender ? … }` dans les textes des mods : ils ne marchent que si le mod fait passer le texte par la grammaire du jeu. C'est le cas des humeurs ; c'est à vérifier pour les lettres et les champs propres à un mod (souhaits de Character Development, textes C#).
- Research Reinvented, catégorie `Clinical` (2 clés encore en `TODO`) : une fois traduite, vérifier qu'elle s'affiche en français. Le code dit que oui (le mod ne renomme que l'ancien defName `Medical`), alors que le traducteur de Research Reinvented [Fr] passait par un patch (`Inventaire\Traductions_tierces_modifications.csv`, n° 17).
- Room Quality Colors (`crtdgd.roomqualitycolors`), libellés raccourcis du 22/11/2026 : sélectionner un lit dans des pièces de niveaux élevés et vérifier dans l'encadré « stats de la pièce » (`Gizmo_RoomStats`) qu'aucune balise `<color=…>` ne s'affiche en clair. Ce gizmo coupe les textes trop larges par la fin (`GenText.Truncate`), ce qui retire le `</color>`. Les largeurs ont été estimées en Arial par rapport aux libellés anglais du mod : 1ʳᵉ ligne environ 280 px, police Small (pièce + impressionnant + score) ; stats environ 140 px, police Tiny (libellé + score). Libellés les plus longs, à la limite :
  - « impressionnante (7/10) », 1ʳᵉ ligne avec un nom de pièce long (« Salle de réunion ») ;
  - « taille moyenne (3/7) » et « très spacieuse (6/7) » avec un grand score d'espace ;
  - « merveilleuse (10/10) », « assez riche (4/9) », « spectaculaire (9/10) », « très luxueuse (7/9) » avec une richesse à 5 chiffres.
  
  Si l'un d'eux déborde, le raccourcir (copie avant modification : textes officiels complets).

**Travaux prévus sur l'outil et la synchro (relevé du 21/11/2026, `Inventaire\Traductions_tierces_modifications.csv`)**
- N° 1, images traduites : traduire les 52 panneaux muraux (`DecalWord*`) de Vanilla Furniture Expanded - Props and Decor. Synchro prête depuis le 21/11/2026 : `out\<packageId>\Textures\` est copié au même chemin dans `T\<code>\Textures\` (dossier déjà chargé par `IfModActive`), `-Only <packageId>` pour un seul mod. **Fichiers d'essai en place** : les 52 images d'origine sont dans `out\vanillaexpanded.vfepropsanddecor\Textures\Things\Building\Decals\` (donc dans le pack), à remplacer par les images traduites. Autres images à texte des mods actifs : liste de candidats produite par `TextureTextScan\` (OCR, à relire). Revue de l'utilisateur du 21/11/2026 sur les 280 candidats : à traduire en plus, l'enseigne de bibliothèque d'Alpha Books (`sarg.alphabooks`, `Textures/Things/Building/ABooks_LibrarySign/`, `Graphic_Random` : 5 variantes sur 6 portent le mot, A « library », C, E, F « LIBRARY », D « Town Library » ; B n'a que des livres). Le reste est du bruit ou acceptable en anglais (logos, marquages, titres, captures d'aide).
- N° 6, fichiers de mots : **outil et synchro prêts le 21/11/2026** (README de l'outil, « Fichiers de mots »). Les `.txt` sont extraits dans `out\<packageId>\Languages\French\Strings\` (`TODO // EN: mot`), `rulesFiles` est extrait pré-rempli avec l'anglais, la synchro copie les `.txt` sans `TODO` au même chemin. Extraits pour l'instant : Vanilla Books Expanded (16 fichiers, 1 240 lignes) et Fer'Liebor (2 fichiers) ; les 16 autres mods concernés (VE Social Interactions, VFE Medieval 2, VFE Classical, VQE…, 243 fichiers au relevé, dont 169 noms de `hol.ultcolnames`) les recevront à leur prochaine extraction. Accord des titres de livres (VBE) : découper les listes (féminin, élision) comme l'officiel, à proposer à l'utilisateur avec les termes.
  - Mods déjà traduits concernés (relevé du 21/11/2026) : seulement Spite the Sky: Fer'Liebor Xenotype (`sinner.xenotype.bun`). Ses prénoms `Names/FL_chosenNames` (41 mots : *scratch*, *ruin*, *plague*, *fang*…) et `Names/FL_niceNames` (19 : *crystal*, *rose*, *glow*…) restent en anglais alors que nos autres morceaux de noms sont en français (« griffe », « peste », « ardoise », « sang »). À traduire (Conventions §1, générateurs de noms), mots proposés à l'utilisateur avant. Spiralborn (`addie.spiralbornxenotype`) : noms inventés, rien à faire.
- defName commençant par un chiffre : clé écrite comme balise XML invalide (tout le fichier rejeté) ; aucun cas dans `out\`, limite notée dans le README de l'outil (n° 9 et 18).

**Vérifié dans le code le 19/11/2026 (décompilation)**
- `JobDef.reportString` : le jeu met la majuscule (`Pawn.GetJobReport()` et la file d'attente appellent `CapitalizeFirst()`). Les minuscules sont correctes.
- Libellés des interfaces propres aux mods : résultats dans Conventions §2, « Interfaces des mods ». À vérifier de la même façon pour tout nouveau type de def propre à un mod, avant de changer sa casse.

**Décisions de l'utilisateur**

## Mods concernés

Par point, puis par famille ; entre parenthèses, le nombre d'entrées. « Sûrs » : écart certain. « En doute » : à relire, une partie peut être juste. Exemples par mod dans `Dette_mods.csv`.

### Majuscules des libellés

**Sûrs** : 103 entrées, 37 mods.

- Aoba : The Dead Man's Switch (27), The Dead Man's Switch - AncientCorps (14), The Dead Man's Switch - Expedition (5), The Dead Man's Switch - MobileDragoon (4), Cinders of the Embergarden (4), Praetor Exosuit (1), The Dead Man's Switch - Control Spine (1), Ancient amorphous threat (1)
- Biotech : The Gilded Spiral - Spiralborn Xenotype (2), Archotech Genetics (1), Spite the Sky: Fer'Liebor Xenotype (1)
- Construction : Adaptive Storage Framework (1)
- Implants : Crypto Bionics [Forked] (1), Expanded Prosthetics and Organ Engineering - Forked (1), More Archotech Garbage (Continued) (1)
- Interface : RPG Style Inventory Revamped (1)
- Other : Tweaks Galore (7)
- Progression : Node Research (4), Progression: Kitchen (3), Progression: Robotics (3), ProgressionLESS: Furniture (2), Progression: Furniture (2), Progression: Genetics (2), ProgressionLESS: Arsenal (1), ProgressionLESS: Bionics (1), ProgressionLESS: Education (1), ProgressionLESS: Hospitality (1), ProgressionLESS: Vehicles (1), Generally More Research (1), Progression: Arsenal (1), Progression: Drugs (1), Progression: Education (1), Progression: Hospitality (1), Progression: Vehicles (1)
- VanillaExpanded : More Phytokin Xenotypes (1), Vanilla Backgrounds Expanded (1), Vanilla Quests Expanded - Drone Factory (1)

**En doute (à relire)** : 154 entrées, 25 mods.

- Aoba : The Dead Man's Switch (51), The Dead Man's Switch - Additional Upgrades (12), The Dead Man's Switch - AncientCorps (9), The Dead Man's Switch - Synthetic (7), Cinders of the Embergarden (7), The Dead Man's Switch - Expedition (6), The Dead Man's Switch - MobileDragoon (6), Gestatable Mechs for DMS Ancient Corps (6), Praetor Exosuit (3), Pesky's Archotech Exosuit - Balanced Edition (3), Dead Man Switch - Craftables (1)
- Biotech : The Gilded Spiral - Spiralborn Xenotype (6), Gene Nodes - Genes for Sale (6), Gene Extractor Tiers (1), ReSplice: Charmweavers (1), Spite the Sky: Fer'Liebor Xenotype (1)
- CeleTech : CeleTech Faction (6), CeleTech Subsonic Disruptor (1)
- Implants : Expanded Prosthetics and Organ Engineering - Forked (8), More Archotech Garbage (Continued) (3)
- Progression : Better Architect Menu (4), Node Research (2), Progression: Robotics (2), ProgressionLESS: Robotics (1), Progression: Furniture (1)

### Formes des PawnKind

**Sûrs** : 94 entrées, 3 mods.

- Aoba : The Dead Man's Switch - AncientCorps (84), The Dead Man's Switch (6), Cinders of the Embergarden (4)

**En doute (à relire)** : 421 entrées, 39 mods.

- Alpha : Alpha Mechs (5), Forsaken Faction For Alpha Genes (1)
- Anomaly : Protocol Anomaly: Syndicate (12)
- Aoba : The Dead Man's Switch (135), The Dead Man's Switch - AncientCorps (54), Cinders of the Embergarden (40), The Dead Man's Switch - Control Spine (34), The Dead Man's Switch - MobileDragoon (12), The Dead Man's Switch - Synthetic (9), The Dead Man's Switch - Expedition (5), Ancient amorphous threat (5), Enemy Mobile Dragoon Restored (4), Independent Trash bin (2), P–5000 Powered Work Loader (1), Fortified Features Framework (1), Ascension Megacorp (1), Ancient urban ruins (1)
- Biomes : Fabled Cervidae (12), ReGrowth 2 (3)
- Biotech : Erin's Auraeyl (17), The Gilded Spiral - Brimstone Angels (14), Spite the Sky: Fer'Liebor Xenotype (6), Mechanitor Encounters (1)
- CeleTech : CeleTech Faction (6)
- Factions : Uncompromising Tribal Faction (1)
- Ideologie : Worksites Expanded (7)
- Implants : Integrated Implants (3)
- Odyssey : Vanilla Gravship Expanded - Chapter 1 (3)
- Other : EBSG Framework (1)
- Progression : ProgressionLESS: Robotics (2), Progression: Robotics (2)
- Psycasts : Auraeyl Psycasts (1), Vanilla Psycasts Expanded (1)
- VanillaExpanded : Vanilla Factions Expanded - Pirates (6), Vanilla Factions Expanded - Medieval 2 (5), Vanilla Factions Expanded - Classical (3), Vanilla Events Expanded (2), Vanilla Races Expanded - Saurid (2), Vanilla Factions Expanded - Insectoids 2 (1)

### Accord au genre du colon

**Sûrs** : 74 entrées, 13 mods.

- Aoba : Cinders of the Embergarden (25), The Dead Man's Switch (14), Ascension Megacorp (9), The Dead Man's Switch - Taktikmagier (2)
- Biotech : ReSplice: Charmweavers (4), The Gilded Spiral - Brimstone Angels (1), The Gilded Spiral - Spiralborn Xenotype (1), Erin's Auraeyl (1)
- Ideologie : Worksites Expanded (1)
- Implants : Expanded Prosthetics and Organ Engineering - Forked (5)
- Progression : Back For Vengeance (8), Capture Expansion (2), Progression: Therapy (1)

**En doute (à relire)** : 221 entrées, 27 mods.

- Anomaly : [DG]Obelisk Control (1), Dlc collaboration - Void universe (1), Better Distress Call (1)
- Aoba : Cinders of the Embergarden (40), The Dead Man's Switch (19), Ascension Megacorp (18), The Dead Man's Switch - Taktikmagier (6), Camping Tent (5), Fortified Features Framework (3), Ancient amorphous threat (2), The Dead Man's Switch - AncientCorps (1), Igloo (1)
- Biotech : ReSplice: Charmweavers (29), The Gilded Spiral - Spiralborn Xenotype (9), ReSplice: Core (6), The Gilded Spiral - Brimstone Angels (3), Erin's Auraeyl (1), Spite the Sky: Fer'Liebor Xenotype (1)
- CeleTech : CeleTech Faction (3)
- Ideologie : Worksites Expanded (15)
- Implants : Expanded Prosthetics and Organ Engineering - Forked (14), Integrated Implants (7)
- Progression : Back For Vengeance (12), Character Development (8)
- Psycasts : Psychic ♛ Implants (1)
- VanillaExpanded : More Phytokin Xenotypes (13), Vanilla Races Expanded - Starjack (1)

## Suivi

Quand un point est repris, le déplacer dans « Déjà réappliqué » avec la date. Ajouter ici tout nouvel écart découvert sur l'existant après un changement de règle.
